# Permitted-Source Research Playbook

- **Status:** Draft for review (v0.1)
- **Linear:** [AIO-93](https://linear.app/aion-empire/issue/AIO-93)
- **Date:** 2026-12-27
- **Spec:** [execution spec](../aion-data-sovereignty-licensing-execution-spec.md) §4 (scope) and §5, Boundary A
- **Next step after research:** [qualification scoring rubric](qualification-scoring-rubric.md)

How to research prospect companies for the Sovereign Data Opportunity Audit
using sources whose terms allow it.

**Public signals are proxies.** They suggest a company may hold useful records.
They never prove it holds a dataset, owns the rights to it, or could license it.
Do not write or say otherwise in notes, scores or outreach.

This is an operating guide, not legal advice. Points marked **[Lawyer]** need
one. Legal screening rules are decided in AIO-91, not here.

## 1. Rules

1. Use only sources on the allowlist (§2), and only in the way listed.
2. Anything not on the allowlist is not approved. "Publicly visible" is not permission.
3. Record a link and the date you looked for every fact.
4. Collect company facts. The only personal data is one decision-maker's
   business name, role and evidence link.
5. No client documents, no login details and no secrets in the prospect list.
6. Do not give the list, or a provider's data, to a buyer, a referral programme
   or anyone outside AION.
7. Before first use, and again at least every 90 days, open the source's terms
   and re-check them. If they changed or you cannot open them, stop using the
   source and move it to "needs review".

## 2. Allowlist

### Approved kinds of source

A named source still needs its own row below before you use it.

| Kind | Use it for | Condition |
|---|---|---|
| Government open-data downloads | Name, location, industry code, employee count, licence dates | Use the official download or API, within its limits |
| State contractor licence registers | Licence status, first issue date, classification | Each state has its own terms: add a row per state |
| The company's own public website | Locations, services, founding year, leadership, jobs | Read by hand; respect the site's terms; no login or form-gated pages |
| Licensed data providers | Company size, technology signals, contact verification | Paid or accepted licence that covers our use; keep the agreement on file |

### Named sources: approved

The terms were read on the dates shown. These are readings of the terms by a
researcher, not a legal opinion.

| Source | Use | What the terms say | Limits for us |
|---|---|---|---|
| [OSHA Injury Tracking Application data](https://www.osha.gov/Establishment-Specific-Injury-and-Illness-Data) | Establishment name, address, industry code and `annual_average_employees` ([data dictionary](https://www.osha.gov/sites/default/files/ITA_Data_Dictionary.pdf)) | The Labor Department treats federal material as [generally public domain](https://www.dol.gov/general/aboutdol/copyright); third-party items and logos are excepted. The data page lists no reuse limits. Checked 2026-12-27 (copyright page: copy dated 2026-10-27) | Summary (300A) file only, not the Case Detail file. OSHA does not validate employee counts, and not every establishment must report. Never use injury figures in scoring or outreach. Do not imply endorsement |
| [California contractor licence files (CSLB)](https://www.cslb.ca.gov/OnlineServices/DataPortal/ContractorList) | Licence status, issue date, classification, address | Free official download. The state's [conditions of use](https://ca.gov/use/) make its material generally public domain unless marked. Checked 2026-12-27 (CSLB page: copy dated 2026-12-23) | California only. Use the License Master file. Do not collect bond, policy or personnel records |
| [SEC EDGAR](https://www.sec.gov/os/accessing-edgar-data) | Locations, headcount and history of companies that file with the SEC | Free to access and download; 10 requests a second at most, with a declared user agent. Checked 2026-12-27 (copy dated 2026-12-26) | Few pilot-size companies file. Useful mainly for a listed parent |

### Named sources: terms fit, but not switched on

These need a paid or accepted agreement. Choosing a vendor is an open decision
for AION, so do not use them until someone with authority says so.

| Source | Use | What the terms say | Limits for us |
|---|---|---|---|
| [Apollo](https://www.apollo.io/terms) | Company size, decision-maker verification | Updated 2026-08-10. Licence is for our own internal business purposes, including B2B sales. No resale or passing contact data to third parties, no use on another party's behalf, no scraping (§2–3). Checked 2026-12-27 | Do not put Apollo data in a client report or send it to a buyer. Also follow its [acceptable use policy](https://www.apollo.io/acceptable-use-policy) |
| [Wappalyzer](https://wappalyzer.com/terms/) | Technology signals from public websites | Updated 2026-12-14. Data is licensed, not sold; no resale, publishing or sharing without written permission; use only the documented access methods. Checked 2026-12-27 | Internal notes only |

### Needs review: do not use yet

| Source | Why it is not approved |
|---|---|
| [SAM.gov](https://sam.gov/about/terms-of-use) entity data | Terms bar automated gathering outside the official API, and bar commercial or marketing use of Dun & Bradstreet data. Records last updated before 2022-04-04 can carry that data. Checked 2026-12-27. **[Lawyer]** Is sales research on newer records allowed? |
| [USAspending](https://www.usaspending.gov/) | Its Dun & Bradstreet page could not be read. The related [FPDS notice](https://www.fpds.gov/help/DnB.htm) bars use of that data for prospect analysis, apart from limited open fields. Checked 2026-12-27 |
| OSHA enforcement and inspection search | Page and FAQ could not be opened on 2026-12-27 |
| LinkedIn, viewed by hand | Current terms could not be opened. The [version effective 2024-11-20](https://oag.ca.gov/sites/default/files/LinkedIn%20California%20Terms%20of%20Service%20Report%20--%20H2%202024.pdf/LinkedIn%20California%20Terms%20of%20Service%20Report%20--%20H2%202024.pdf) also limits copying information. Automated use is blocked (§3). **[Lawyer]** |
| Yelp | Current terms could not be confirmed on 2026-12-27 |
| Better Business Bureau website | Only the API terms were read (see §3) |
| State licence registers outside California; Secretary of State registers | Terms differ by state; none checked yet |
| Local trade-association directories | Each chapter sets its own terms; none checked yet |
| Any other provider, list seller or job board | Not checked |

To approve one: read its current terms, add a row with the link, date, allowed
use and limits, and get the change reviewed in a pull request.

## 3. Blocklist

| Blocked | Reason |
|---|---|
| **Google Maps bulk extraction**, by any tool, script, API or reseller | Out of scope in the spec (§4). Google's [Places policy](https://developers.google.com/maps/documentation/places/web-service/policies) (updated 2026-10-23, copy read 2026-10-27) also forbids pre-fetching, caching or storing Places content beyond narrow exceptions such as the place ID |
| **Any scraper, bot or browser extension that breaks a site's terms**, including third-party "scraper" products and lists built with them | Spec §5, Boundary A. Buying the output does not cure how it was collected |
| LinkedIn scraping, crawlers and automation | Banned by the User Agreement version linked in §2; spec §5 also applies |
| [AGC of America website](https://www.agc.org/terms-use) as a lead source | Terms (modified 2023-07-17) allow personal, non-commercial use only and bar robots. Checked 2026-12-27 |
| [BBB API](https://developer.bbb.org/terms-of-use) as a lead source | Terms bar sales and marketing use. Copy dated 2026-10-24 |
| Harvested or guessed email addresses | The [FTC guide](https://www.ftc.gov/business-guidance/resources/can-spam-act-compliance-guide-business) treats harvesting and dictionary attacks as criminal violations. Checked 2026-12-27 (copy dated 2026-12-26) |
| Getting past a login, paywall, CAPTCHA, rate limit or robots rule | Never. If a site blocks you, stop |
| Leaked, hacked or "anonymous" data; anything a contact was not free to share | Never |
| Patient, legal case, consumer or employee records | Out of scope in the spec (§4) |

A single person looking up one company's address on a map to visit it is not
research intake. Do not copy the result into the prospect list.

## 4. Fields to collect

Leave a field blank rather than guess. Each needs a source link and date.

| Field | What to record | It suggests | It does not show |
|---|---|---|---|
| Company | Legal or trading name, website, industry code, state | Pilot fit | Who controls its records |
| Locations | Number of offices, yards or branches, and where | Repeated processes across sites | That sites share systems |
| Longevity | Founding year or first licence date | Years of possible records | That old records were kept |
| Employee proxies | Reported count or range, source, year | Meets the 30-employee floor | Exact headcount |
| Tech stack signals | Named tools seen on its site or job posts (dispatch, project, support, document systems) | Records may be in structured systems | What is in them, or who may export them |
| Hiring signals | Current operations, support, training or documentation roles | Active processes | Quality of documentation |
| Decision-maker | Name, role, evidence link, date verified | Who to ask | Authority to approve a licence |
| Exclusions | Any reason to stop (see below) | | |

### Verify a decision-maker

1. Find the role on the company's own site or another allowed source.
2. Confirm it in a second allowed source, or by asking the company's main line.
3. Mark `verified`, `single source` or `not found`. Never guess an email address.
4. If the person asks not to be contacted, record that and stop.

### Stop and exclude

Exclude the company if it is outside the US, clearly under 30 employees, not
construction or technical services, mainly holds patient, legal or consumer
records, or has asked not to be contacted.

## 5. Steps for one company

1. Check it against the exclusions and the suppression list.
2. Fill the fields in §4 from allowed sources, with links and dates.
3. Note anything that conflicts. Do not pick the more flattering value.
4. Score it with the [rubric](qualification-scoring-rubric.md).
5. Pass it to a human reviewer. **No contact before that review.**

Outreach has its own rules: see the [email templates](outreach-email-templates.md)
and [suppression process](suppression-process.md) (AIO-96).

### Record template

```text
Company:                      Website:
State / industry code:
Locations:                    [source link | date]
Founding or licence year:     [source link | date]
Employee proxy:               [source link | date]
Tech stack signals:           [source link | date]
Hiring signals:               [source link | date]
Decision-maker / role:        [verified | single source | not found]  [link | date]
Conflicts or gaps:
Excluded? (reason):
Researcher / date:
```

## 6. Training sign-off

Digital Empire training is still to be done. Each person signs before
researching.

| Name | Read the playbook | Did one supervised company | Trainer | Date |
|---|---|---|---|---|
| | [ ] | [ ] | | |
