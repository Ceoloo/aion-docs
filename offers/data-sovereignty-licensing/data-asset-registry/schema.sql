-- Data Asset Registry prototype (AIO-97). PostgreSQL 16.
--
-- Metadata only: never store client records, samples, personal data or secrets.
-- Runs in a client-controlled, self-hosted database. Read README.md first.
-- Run once as a database administrator:
--   psql -v ON_ERROR_STOP=1 -d <database> -f schema.sql

BEGIN;

-- Group roles. People get their own login and are granted one or more of these.
DO $$
DECLARE r text;
BEGIN
  FOREACH r IN ARRAY ARRAY['registry_owner', 'registry_reader', 'registry_editor',
                           'registry_reviewer', 'registry_releaser'] LOOP
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = r) THEN
      EXECUTE format('CREATE ROLE %I NOLOGIN', r);
    END IF;
  END LOOP;
END $$;

GRANT registry_reader TO registry_editor, registry_reviewer, registry_releaser;

CREATE SCHEMA data_registry AUTHORIZATION registry_owner;
SET LOCAL ROLE registry_owner;
SET LOCAL search_path = data_registry, pg_temp;

-- ---------------------------------------------------------------- clients
CREATE TABLE clients (
  id         text PRIMARY KEY CHECK (id ~ '^[a-z0-9][a-z0-9-]{1,40}$'),  -- a code, not a name
  created_at timestamptz NOT NULL DEFAULT now()
);

-- Which login may see which client. Only an administrator writes here.
CREATE TABLE client_members (
  login_name name NOT NULL,
  client_id  text NOT NULL REFERENCES clients (id),
  PRIMARY KEY (login_name, client_id)
);

-- session_user is the login itself. Unlike a session setting, the person
-- connected cannot change it.
CREATE FUNCTION is_member(p_client_id text) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = data_registry, pg_temp
AS $$
  SELECT EXISTS (SELECT FROM client_members m
                 WHERE m.login_name = session_user AND m.client_id = p_client_id)
$$;

-- ------------------------------------------------------------ data_assets
CREATE TABLE data_assets (
  id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  client_id     text NOT NULL REFERENCES clients (id),
  class         text NOT NULL CHECK (char_length(btrim(class)) BETWEEN 1 AND 120),
  system        text NOT NULL CHECK (char_length(btrim(system)) BETWEEN 1 AND 120),
  volume_proxy  text NOT NULL CHECK (char_length(volume_proxy) <= 200),  -- "about 400 PDFs"
  owner         text NOT NULL CHECK (char_length(btrim(owner)) BETWEEN 1 AND 120),
  sensitivity   text NOT NULL
                CHECK (sensitivity IN ('public', 'internal', 'confidential', 'restricted')),
  status        text NOT NULL DEFAULT 'active'
                CHECK (status IN ('active', 'on_hold', 'retired')),
  created_by    name NOT NULL DEFAULT session_user,
  created_at    timestamptz NOT NULL DEFAULT now(),
  -- Moves whenever a fact that a rights review relied on changes.
  classified_at timestamptz NOT NULL DEFAULT clock_timestamp(),
  UNIQUE (client_id, id)
);

-- ---------------------------------------------------------- rights_reviews
CREATE TABLE rights_reviews (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  client_id  text NOT NULL,
  asset_id   bigint NOT NULL,
  findings   text NOT NULL CHECK (char_length(btrim(findings)) BETWEEN 1 AND 4000),
  decision   text NOT NULL DEFAULT 'pending'
             CHECK (decision IN ('pending', 'approved', 'remediate', 'rejected')),
  decided_by name,
  decided_at timestamptz,
  created_by name NOT NULL DEFAULT session_user,
  created_at timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (client_id, asset_id) REFERENCES data_assets (client_id, id),
  UNIQUE (client_id, asset_id, id),
  CONSTRAINT decision_needs_decider CHECK (
    (decision = 'pending'  AND decided_by IS NULL     AND decided_at IS NULL) OR
    (decision <> 'pending' AND decided_by IS NOT NULL AND decided_at IS NOT NULL))
);

-- --------------------------------------------------- license_opportunities
CREATE TABLE license_opportunities (
  id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  client_id     text NOT NULL,
  asset_id      bigint NOT NULL,
  buyer         text NOT NULL CHECK (char_length(btrim(buyer)) BETWEEN 1 AND 200),
  terms_summary text CHECK (char_length(terms_summary) <= 4000),
  status        text NOT NULL DEFAULT 'identified'
                CHECK (status IN ('identified', 'terms_review', 'declined', 'agreed', 'closed')),
  created_by    name NOT NULL DEFAULT session_user,
  created_at    timestamptz NOT NULL DEFAULT now(),
  FOREIGN KEY (client_id, asset_id) REFERENCES data_assets (client_id, id),
  UNIQUE (client_id, asset_id, id)
);

-- ------------------------------------------------ release_approvals (stub)
-- One row is one person's approval of one release. It moves no data.
CREATE TABLE release_approvals (
  id               bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  client_id        text NOT NULL,
  asset_id         bigint NOT NULL,
  rights_review_id bigint NOT NULL,
  opportunity_id   bigint NOT NULL,
  recipient        text NOT NULL CHECK (char_length(btrim(recipient)) BETWEEN 1 AND 200),
  contract_ref     text NOT NULL CHECK (char_length(btrim(contract_ref)) BETWEEN 1 AND 200),
  scope            text NOT NULL CHECK (char_length(btrim(scope)) BETWEEN 1 AND 2000),
  approved_by      name NOT NULL,
  approved_at      timestamptz NOT NULL,
  FOREIGN KEY (client_id, asset_id, rights_review_id)
    REFERENCES rights_reviews (client_id, asset_id, id),
  FOREIGN KEY (client_id, asset_id, opportunity_id)
    REFERENCES license_opportunities (client_id, asset_id, id),
  UNIQUE (client_id, id)
);

-- ------------------------------------------------ transfer_receipts (stub)
-- Written by hand after a manual transfer. One receipt per approval.
CREATE TABLE transfer_receipts (
  id                  bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  client_id           text NOT NULL,
  release_approval_id bigint NOT NULL UNIQUE,
  recipient           text NOT NULL,
  method              text NOT NULL CHECK (char_length(btrim(method)) BETWEEN 1 AND 200),
  manifest_sha256     text NOT NULL CHECK (manifest_sha256 ~ '^[0-9a-f]{64}$'),
  sent_by             name NOT NULL,
  sent_at             timestamptz NOT NULL,
  recorded_at         timestamptz NOT NULL DEFAULT clock_timestamp(),
  FOREIGN KEY (client_id, release_approval_id) REFERENCES release_approvals (client_id, id)
);

-- ----------------------------------------------------------------- guards
CREATE FUNCTION touch_classification() RETURNS trigger
LANGUAGE plpgsql SET search_path = data_registry, pg_temp
AS $$
BEGIN
  IF (NEW.class, NEW.system, NEW.owner, NEW.sensitivity, NEW.volume_proxy)
     IS DISTINCT FROM (OLD.class, OLD.system, OLD.owner, OLD.sensitivity, OLD.volume_proxy) THEN
    NEW.classified_at := clock_timestamp();
  END IF;
  RETURN NEW;
END $$;

CREATE TRIGGER touch_classification BEFORE UPDATE ON data_assets
  FOR EACH ROW EXECUTE FUNCTION touch_classification();

-- A decision is made once, by the person logged in, at the time it is recorded.
CREATE FUNCTION guard_review() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = data_registry, pg_temp
AS $$
BEGIN
  IF TG_OP = 'UPDATE' AND OLD.decision <> 'pending' THEN
    RAISE EXCEPTION 'review % is already decided; open a new review', OLD.id
      USING ERRCODE = 'check_violation';
  END IF;
  -- Same lock as a release, so the two cannot pass each other.
  PERFORM FROM data_assets
    WHERE client_id = NEW.client_id AND id = NEW.asset_id FOR UPDATE;
  IF NEW.decision <> 'pending' THEN
    IF NEW.decided_by IS NOT NULL AND NEW.decided_by <> session_user THEN
      RAISE EXCEPTION 'decided_by must be the person logged in'
        USING ERRCODE = 'check_violation';
    END IF;
    NEW.decided_at := clock_timestamp();
  END IF;
  RETURN NEW;  -- a missing decided_by is refused by decision_needs_decider
END $$;

CREATE TRIGGER guard_review BEFORE INSERT OR UPDATE ON rights_reviews
  FOR EACH ROW EXECUTE FUNCTION guard_review();

-- Release rule: the asset is active and not restricted, and its newest review
-- is this one, approved, and not older than the asset's current description.
CREATE FUNCTION assert_releasable(p_client text, p_asset bigint, p_review bigint)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path = data_registry, pg_temp
AS $$
DECLARE a data_assets; r rights_reviews;
BEGIN
  SELECT * INTO a FROM data_assets
    WHERE client_id = p_client AND id = p_asset FOR UPDATE;
  SELECT * INTO r FROM rights_reviews
    WHERE client_id = p_client AND asset_id = p_asset ORDER BY id DESC LIMIT 1;
  IF a.id IS NULL OR r.id IS NULL OR r.id <> p_review OR r.decision <> 'approved' THEN
    RAISE EXCEPTION 'no current approved rights review for asset %', p_asset
      USING ERRCODE = 'check_violation';
  END IF;
  IF a.classified_at > r.decided_at THEN
    RAISE EXCEPTION 'asset % changed after its rights review', p_asset
      USING ERRCODE = 'check_violation';
  END IF;
  IF a.status <> 'active' OR a.sensitivity = 'restricted' THEN
    RAISE EXCEPTION 'asset % is not active, or is restricted', p_asset
      USING ERRCODE = 'check_violation';
  END IF;
END $$;

CREATE FUNCTION guard_release() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = data_registry, pg_temp
AS $$
BEGIN
  IF NEW.approved_by IS DISTINCT FROM session_user THEN
    RAISE EXCEPTION 'approved_by must be the person logged in'
      USING ERRCODE = 'check_violation';
  END IF;
  PERFORM assert_releasable(NEW.client_id, NEW.asset_id, NEW.rights_review_id);
  NEW.approved_at := clock_timestamp();
  RETURN NEW;
END $$;

CREATE TRIGGER guard_release BEFORE INSERT ON release_approvals
  FOR EACH ROW EXECUTE FUNCTION guard_release();

CREATE FUNCTION guard_receipt() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = data_registry, pg_temp
AS $$
DECLARE ra release_approvals;
BEGIN
  IF NEW.sent_by IS DISTINCT FROM session_user THEN
    RAISE EXCEPTION 'sent_by must be the person logged in'
      USING ERRCODE = 'check_violation';
  END IF;
  SELECT * INTO ra FROM release_approvals
    WHERE client_id = NEW.client_id AND id = NEW.release_approval_id;
  IF ra.id IS NULL OR NEW.recipient IS DISTINCT FROM ra.recipient THEN
    RAISE EXCEPTION 'receipt does not match a release approval'
      USING ERRCODE = 'check_violation';
  END IF;
  PERFORM assert_releasable(ra.client_id, ra.asset_id, ra.rights_review_id);
  IF NEW.sent_at IS NULL OR NEW.sent_at < ra.approved_at OR NEW.sent_at > clock_timestamp() THEN
    RAISE EXCEPTION 'sent_at must fall between the approval and now'
      USING ERRCODE = 'check_violation';
  END IF;
  RETURN NEW;
END $$;

CREATE TRIGGER guard_receipt BEFORE INSERT ON transfer_receipts
  FOR EACH ROW EXECUTE FUNCTION guard_receipt();

-- ------------------------------------------------------ row-level security
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['data_assets', 'rights_reviews', 'license_opportunities',
                           'release_approvals', 'transfer_receipts'] LOOP
    EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY', t);
    EXECUTE format('ALTER TABLE %I FORCE ROW LEVEL SECURITY', t);
    EXECUTE format('CREATE POLICY own_client ON %I USING (is_member(client_id))
                    WITH CHECK (is_member(client_id))', t);
  END LOOP;
END $$;

-- ----------------------------------------------------------------- grants
-- Nobody gets DELETE or TRUNCATE. No one but an administrator can reach
-- clients or client_members.
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA data_registry FROM PUBLIC;
GRANT USAGE ON SCHEMA data_registry TO registry_reader;
GRANT EXECUTE ON FUNCTION is_member(text) TO registry_reader;
GRANT SELECT ON data_assets, rights_reviews, license_opportunities,
                release_approvals, transfer_receipts TO registry_reader;

GRANT INSERT (client_id, class, system, volume_proxy, owner, sensitivity, status),
      UPDATE (class, system, volume_proxy, owner, sensitivity, status)
  ON data_assets TO registry_editor;
GRANT INSERT (client_id, asset_id, findings) ON rights_reviews
  TO registry_editor, registry_reviewer;
GRANT INSERT (client_id, asset_id, buyer, terms_summary, status),
      UPDATE (buyer, terms_summary, status)
  ON license_opportunities TO registry_editor;

GRANT UPDATE (findings, decision, decided_by) ON rights_reviews TO registry_reviewer;

GRANT INSERT (client_id, asset_id, rights_review_id, opportunity_id, recipient,
              contract_ref, scope, approved_by) ON release_approvals TO registry_releaser;
GRANT INSERT (client_id, release_approval_id, recipient, method, manifest_sha256,
              sent_by, sent_at) ON transfer_receipts TO registry_releaser;

COMMIT;
