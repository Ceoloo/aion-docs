-- Checks for schema.sql. Synthetic data only. Run through test.sh, which
-- builds a throwaway cluster. Never run this against a real registry.
\set ON_ERROR_STOP on
\set QUIET on
SET client_min_messages = notice;

CREATE ROLE ann_editor    LOGIN IN ROLE registry_editor;
CREATE ROLE rae_reviewer  LOGIN IN ROLE registry_reviewer;
CREATE ROLE lee_releaser  LOGIN IN ROLE registry_releaser;
CREATE ROLE bob_other     LOGIN IN ROLE registry_editor, registry_reviewer, registry_releaser;
CREATE ROLE nia_nonmember LOGIN IN ROLE registry_reader;
CREATE ROLE zed_nobody    LOGIN;

INSERT INTO data_registry.clients (id) VALUES ('client-a'), ('client-b');
INSERT INTO data_registry.client_members VALUES
  ('ann_editor', 'client-a'), ('rae_reviewer', 'client-a'), ('lee_releaser', 'client-a'),
  ('bob_other', 'client-b');

CREATE SCHEMA t;
GRANT USAGE ON SCHEMA t TO PUBLIC;
CREATE FUNCTION t.refused(label text, stmt text, want text, msg text DEFAULT '') RETURNS void
LANGUAGE plpgsql AS $$
DECLARE done boolean := false;
BEGIN
  BEGIN
    EXECUTE stmt;
    done := true;
  EXCEPTION WHEN OTHERS THEN
    IF SQLSTATE <> want OR position(msg in SQLERRM) = 0 THEN
      RAISE EXCEPTION 'FAIL %: wrong refusal % %', label, SQLSTATE, SQLERRM;
    END IF;
  END;
  IF done THEN RAISE EXCEPTION 'FAIL %: was allowed', label; END IF;
  RAISE NOTICE 'ok refused: %', label;
END $$;
CREATE FUNCTION t.equals(label text, got bigint, want bigint) RETURNS void
LANGUAGE plpgsql AS $$
BEGIN
  IF got IS DISTINCT FROM want THEN RAISE EXCEPTION 'FAIL %: got %, want %', label, got, want; END IF;
  RAISE NOTICE 'ok: %', label;
END $$;
\pset tuples_only on
\o /dev/null

-- Editor for client A: two assets, an opportunity, a pending review.
SET SESSION AUTHORIZATION ann_editor;
INSERT INTO data_registry.data_assets (client_id, class, system, volume_proxy, owner, sensitivity) VALUES
  ('client-a', 'Internal procedures', 'Document system', 'about 400 files', 'Operations', 'internal'),
  ('client-a', 'Job notes', 'Dispatch system', 'about 9 years', 'Service', 'confidential');
INSERT INTO data_registry.license_opportunities (client_id, asset_id, buyer)
  VALUES ('client-a', 1, 'Example Buyer');
INSERT INTO data_registry.rights_reviews (client_id, asset_id, findings)
  VALUES ('client-a', 1, 'Synthetic: written in house');
SELECT t.refused('editor deciding a review',
  $$UPDATE data_registry.rights_reviews SET decision='approved', decided_by='ann_editor'$$, '42501');
SELECT t.refused('editor writing for another client',
  $$INSERT INTO data_registry.data_assets (client_id,class,system,volume_proxy,owner,sensitivity)
    VALUES ('client-b','x','x','x','x','internal')$$, '42501', 'row-level security');
SELECT t.refused('deleting an asset', $$DELETE FROM data_registry.data_assets$$, '42501');
SELECT t.refused('reading the member list', $$SELECT * FROM data_registry.client_members$$, '42501');
SELECT t.refused('adding yourself to a client',
  $$INSERT INTO data_registry.client_members VALUES ('ann_editor','client-b')$$, '42501');
SELECT t.refused('becoming the owner role', $$SET ROLE registry_owner$$, '42501');
SELECT t.refused('unknown sensitivity',
  $$UPDATE data_registry.data_assets SET sensitivity='secretish' WHERE id=2$$, '23514');
SELECT t.refused('pasting content into volume_proxy',
  $$UPDATE data_registry.data_assets SET volume_proxy=repeat('x',201) WHERE id=2$$, '23514');
RESET SESSION AUTHORIZATION;

-- Client B sees and touches nothing of client A, even naming the ids.
SET SESSION AUTHORIZATION bob_other;
INSERT INTO data_registry.data_assets (client_id, class, system, volume_proxy, owner, sensitivity)
  VALUES ('client-b', 'Manuals', 'File share', 'about 50 files', 'Office', 'internal');
SELECT t.equals('client B sees only its own asset',
  (SELECT count(*) FROM data_registry.data_assets), 1);
SELECT t.equals('cross-client read by client_id returns nothing',
  (SELECT count(*) FROM data_registry.data_assets WHERE client_id='client-a'), 0);
SELECT t.equals('cross-client read of reviews returns nothing',
  (SELECT count(*) FROM data_registry.rights_reviews), 0);
SELECT t.equals('cross-client read of opportunities returns nothing',
  (SELECT count(*) FROM data_registry.license_opportunities), 0);
WITH u AS (UPDATE data_registry.data_assets SET owner='Mallory' WHERE id=1 RETURNING 1)
  SELECT t.equals('cross-client update changes nothing', (SELECT count(*) FROM u), 0);
SELECT t.refused('review linked to another client''s asset',
  $$INSERT INTO data_registry.rights_reviews (client_id,asset_id,findings) VALUES ('client-b',1,'x')$$, '23503');
RESET SESSION AUTHORIZATION;

SET SESSION AUTHORIZATION nia_nonmember;
SELECT t.equals('reader with no client sees nothing',
  (SELECT count(*) FROM data_registry.data_assets), 0);
RESET SESSION AUTHORIZATION;
SET SESSION AUTHORIZATION zed_nobody;
SELECT t.refused('login with no registry role', $$SELECT 1 FROM data_registry.data_assets$$, '42501');
RESET SESSION AUTHORIZATION;

-- Release before the review is approved.
SET SESSION AUTHORIZATION lee_releaser;
SELECT t.refused('release on a pending review',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',1,1,1,'Example Buyer','C-1','all','lee_releaser')$$, '23514', 'no current approved');
SELECT t.refused('release with no review at all',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',2,99,1,'Example Buyer','C-1','all','lee_releaser')$$, '23514', 'no current approved');
SELECT t.refused('releaser deciding a review',
  $$UPDATE data_registry.rights_reviews SET decision='approved', decided_by='lee_releaser'$$, '42501');
RESET SESSION AUTHORIZATION;

SET SESSION AUTHORIZATION rae_reviewer;
SELECT t.refused('decision without a decider',
  $$UPDATE data_registry.rights_reviews SET decision='approved' WHERE id=1$$, '23514', 'decision_needs_decider');
SELECT t.refused('decision in someone else''s name',
  $$UPDATE data_registry.rights_reviews SET decision='approved', decided_by='ann_editor' WHERE id=1$$,
  '23514', 'person logged in');
SELECT t.refused('setting decided_at by hand',
  $$UPDATE data_registry.rights_reviews SET decided_at='2020-01-01' WHERE id=1$$, '42501');
UPDATE data_registry.rights_reviews SET decision='approved', decided_by='rae_reviewer' WHERE id=1;
SELECT t.equals('approved review has a decider and a time',
  (SELECT count(*) FROM data_registry.rights_reviews
   WHERE id=1 AND decided_by='rae_reviewer' AND decided_at IS NOT NULL), 1);
SELECT t.refused('changing a decided review',
  $$UPDATE data_registry.rights_reviews SET findings='edited' WHERE id=1$$, '23514', 'already decided');
SELECT t.refused('reviewer approving a release',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',1,1,1,'Example Buyer','C-1','all','rae_reviewer')$$, '42501');
RESET SESSION AUTHORIZATION;

SET SESSION AUTHORIZATION lee_releaser;
SELECT t.refused('release in someone else''s name',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',1,1,1,'Example Buyer','C-1','all','rae_reviewer')$$, '23514', 'person logged in');
SELECT t.refused('release with nobody named',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope)
    VALUES ('client-a',1,1,1,'Example Buyer','C-1','all')$$, '23514', 'person logged in');
INSERT INTO data_registry.release_approvals
  (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
  VALUES ('client-a',1,1,1,'Example Buyer','C-1','400 procedures','lee_releaser'),
         ('client-a',1,1,1,'Example Buyer','C-1','second release','lee_releaser');
SELECT t.equals('release allowed after an approved review',
  (SELECT count(*) FROM data_registry.release_approvals), 2);
SELECT t.refused('receipt naming a different recipient',
  $$INSERT INTO data_registry.transfer_receipts
    (client_id,release_approval_id,recipient,method,manifest_sha256,sent_by,sent_at)
    VALUES ('client-a',(SELECT min(id) FROM data_registry.release_approvals),'Someone Else','encrypted drive',repeat('a',64),'lee_releaser',clock_timestamp())$$,
  '23514', 'does not match');
SELECT t.refused('receipt dated before the approval',
  $$INSERT INTO data_registry.transfer_receipts
    (client_id,release_approval_id,recipient,method,manifest_sha256,sent_by,sent_at)
    VALUES ('client-a',(SELECT min(id) FROM data_registry.release_approvals),'Example Buyer','encrypted drive',repeat('a',64),'lee_releaser','2020-01-01')$$,
  '23514', 'sent_at');
INSERT INTO data_registry.transfer_receipts
  (client_id,release_approval_id,recipient,method,manifest_sha256,sent_by,sent_at)
  VALUES ('client-a',(SELECT min(id) FROM data_registry.release_approvals),'Example Buyer','encrypted drive',repeat('a',64),'lee_releaser',clock_timestamp());
SELECT t.refused('second receipt on one approval',
  $$INSERT INTO data_registry.transfer_receipts
    (client_id,release_approval_id,recipient,method,manifest_sha256,sent_by,sent_at)
    VALUES ('client-a',(SELECT min(id) FROM data_registry.release_approvals),'Example Buyer','encrypted drive',repeat('a',64),'lee_releaser',clock_timestamp())$$,
  '23505');
SELECT t.refused('editing a release approval',
  $$UPDATE data_registry.release_approvals SET scope='everything'$$, '42501');
RESET SESSION AUTHORIZATION;

SET SESSION AUTHORIZATION bob_other;
SELECT t.equals('cross-client read of approvals and receipts returns nothing',
  (SELECT count(*) FROM data_registry.release_approvals)
  + (SELECT count(*) FROM data_registry.transfer_receipts), 0);
RESET SESSION AUTHORIZATION;

-- An approval goes stale when the asset changes.
SET SESSION AUTHORIZATION ann_editor;
UPDATE data_registry.data_assets SET sensitivity='confidential' WHERE id=1;
RESET SESSION AUTHORIZATION;
SET SESSION AUTHORIZATION lee_releaser;
SELECT t.refused('release after the asset changed',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',1,1,1,'Example Buyer','C-1','all','lee_releaser')$$, '23514', 'changed after');
RESET SESSION AUTHORIZATION;

-- A newer review replaces the old one, and also stops an unused approval.
SET SESSION AUTHORIZATION rae_reviewer;
INSERT INTO data_registry.rights_reviews (client_id, asset_id, findings)
  VALUES ('client-a', 1, 'Synthetic: customer names found');
UPDATE data_registry.rights_reviews SET decision='rejected', decided_by='rae_reviewer' WHERE id=(
  SELECT max(id) FROM data_registry.rights_reviews);
RESET SESSION AUTHORIZATION;
SET SESSION AUTHORIZATION lee_releaser;
SELECT t.refused('release on a review that was replaced',
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',1,1,1,'Example Buyer','C-1','all','lee_releaser')$$, '23514', 'no current approved');
SELECT t.refused('receipt after the review was rejected',
  $$INSERT INTO data_registry.transfer_receipts
    (client_id,release_approval_id,recipient,method,manifest_sha256,sent_by,sent_at)
    VALUES ('client-a',(SELECT max(id) FROM data_registry.release_approvals),'Example Buyer','encrypted drive',repeat('a',64),'lee_releaser',clock_timestamp())$$,
  '23514', 'no current approved');
RESET SESSION AUTHORIZATION;

-- Restricted and on-hold assets cannot be released, even with an approved review.
SET SESSION AUTHORIZATION ann_editor;
UPDATE data_registry.data_assets SET sensitivity='restricted' WHERE id=1;
RESET SESSION AUTHORIZATION;
SET SESSION AUTHORIZATION rae_reviewer;
INSERT INTO data_registry.rights_reviews (client_id, asset_id, findings) VALUES ('client-a', 1, 'Synthetic: third');
UPDATE data_registry.rights_reviews SET decision='approved', decided_by='rae_reviewer' WHERE decision='pending';
RESET SESSION AUTHORIZATION;
SET SESSION AUTHORIZATION lee_releaser;
SELECT t.refused('release of a restricted asset', format(
  $$INSERT INTO data_registry.release_approvals
    (client_id,asset_id,rights_review_id,opportunity_id,recipient,contract_ref,scope,approved_by)
    VALUES ('client-a',1,%s,1,'Example Buyer','C-1','all','lee_releaser')$$,
  (SELECT max(id) FROM data_registry.rights_reviews)), '23514', 'restricted');
RESET SESSION AUTHORIZATION;

\echo ALL CHECKS PASSED
