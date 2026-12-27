# SIAF v0.1 standards crosswalk

- **Status:** Proposed · **Issue:** AIO-103 · **Sources read on:** 2026-12-27
- **Framework:** [framework-v0.1.md](framework-v0.1.md)

This is AION's own mapping, in AION's own words. A mapped row means the two
subjects overlap. It does not mean the control meets the reference. No external
text is reproduced.

## 1. Register of references

**Legal review has not started for any row.** Where a source was read through a
stored copy, the copy was dated between October and December 2026.

| Reference | Edition found at the official source | Kind | Applicability | Not verified |
|---|---|---|---|---|
| [NIST AI RMF](https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.100-1.pdf) | 1.0, NIST AI 100-1, January 2023. See the note on the 2.0 draft | Voluntary | Applicable by choice | Whether 1.0 stays current once 2.0 is final |
| [NIST Generative AI Profile](https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.600-1.pdf) | NIST AI 600-1, July 2024 | Voluntary | Applicable by choice | MANAGE actions were not read |
| [NIST CSF](https://csrc.nist.gov/pubs/cswp/29/the-nist-cybersecurity-framework-csf-20/final) | 2.0, CSWP 29, 26 February 2024 | Voluntary | Applicable by choice | Mapped at category level only |
| [NIST Zero Trust](https://csrc.nist.gov/pubs/sp/800/207/final) | SP 800-207, final, August 2020 | Voluntary | Applicable by choice | |
| [ISO/IEC 42001](https://www.iso.org/standard/42001) | Edition 1, December 2023, published, no amendment listed | Certifiable standard | Undetermined | **All clauses and Annex A.** No licensed copy was available, so no clause mapping is made |
| [OWASP Top 10 for Agentic Applications](https://genai.owasp.org/top-10-for-agentic-applications-2026/) | 2026 edition, dated December 2025. Page updated 16 November 2026 | Community guidance | Applicable by choice | What the November update changed |
| [MITRE ATLAS](https://github.com/mitre-atlas/atlas-data/releases) | v2026.11, 27 November 2026 | Threat knowledge base | Applicable by choice | The current name of T0057, marked † below |
| [OECD AI Principles](https://legalinstruments.oecd.org/public/doc/648/648.en.pdf) | OECD/LEGAL/0449, adopted May 2019, revised November 2023 and 3 May 2024 | Non-binding | Applicable by choice | |
| [Singapore Model AI Governance Framework for Agentic AI](https://www.imda.gov.sg/-/media/imda/files/about/emerging-tech-and-research/artificial-intelligence/mgf-for-agentic-ai.pdf) | 1.5, 20 May 2026, updated 5 June 2026 | Governance guidance | Undetermined | Its legal status is not stated in the text read. Singapore law was not reviewed |
| [EU AI Act](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A02024R1689-20260727) | Regulation (EU) 2024/1689, consolidated 27 July 2026 after [Regulation (EU) 2026/1744](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=OJ%3AL_202601744) | Law | **Undetermined, needs counsel** | AION's role, any EU nexus, and any high-risk use |
| [GDPR](https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng) | Regulation (EU) 2016/679, 27 April 2016 | Law | **Undetermined, needs counsel** | Article text was not read, so no article mapping is made |
| [EU Cloud Sovereignty Framework](https://commission.europa.eu/document/download/09579818-64a6-4dd5-9577-446ab6219113_en) | 1.2.1, October 2025 | Procurement tool, not law | Reference only | Whether a later version exists |

### Changes since the October design

- **NIST has a 2.0 draft.** [SP 2400-101](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.2400-101.ipd.pdf),
  the "Super Intelligence Risk Management Framework 2.0", came out on 9 December
  2026. [Comments close on 8 February 2027](https://www.nist.gov/news-events/news/2026/12/nist-drafts-updated-super-intelligence-risk-management-framework-seeks).
  NIST says it keeps the four functions and is meant to be backward compatible.
  This crosswalk uses 1.0 and should be rechecked when 2.0 is final.
- **EU high-risk dates moved.** [Annex III systems now start on 2 December 2027 and Annex I systems on 2 August 2028](https://ai-act-service-desk.ec.europa.eu/en/ai-act/article-113).
  The Act's general date was 2 August 2026, and prohibited practices have applied
  since 2 February 2025, with two additions from 2 December 2026.
- **ATLAS changes often.** Release 2026.10 renamed the supply-chain technique
  T0010 and moved parts of T0024 and T0057 to new ids. Pin the release in any test
  that cites an id.

**Name clash.** The EU framework numbers its objectives SOV-1 to SOV-8, and AION
missions use SOV-001 to SOV-003. SIAF's SOV-01 and SOV-02 are unrelated to both.

## 2. NIST and OWASP

AI RMF and CSF entries are category level unless a subcategory was read. "ZT" is
a tenet number from SP 800-207 section 2.1.

| Control | AI RMF 1.0 | GenAI Profile risk area | CSF 2.0 | ZT | OWASP agentic 2026 |
|---|---|---|---|---|---|
| GOV-01 | GOVERN 1.6, 2.1 | Value Chain and Component Integration | GV.RR, ID.AM | 1 | none direct |
| GOV-02 | GOVERN 1, MAP 1, MAP 5 | none direct | GV.OC, GV.RM, ID.RA | none | none direct |
| SOV-01 | GOVERN 6, MAP 4 | Data Privacy; Intellectual Property | ID.AM, PR.DS, GV.SC | 1, 2 | ASI04 |
| SOV-02 | GOVERN 6, MANAGE 3 | Data Privacy; Intellectual Property | PR.DS, GV.SC | 4 | ASI02 |
| IDN-01 | GOVERN 2, MEASURE 2.7 | Information Security | PR.AA | 3, 6 | ASI03, ASI10 |
| ACT-01 | MAP 3, MANAGE 1 | Human-AI Configuration | PR.AA, GV.PO | 3, 4 | ASI02, ASI09 |
| DAT-01 | MEASURE 2.7 | Data Privacy; Information Security | PR.DS, PR.AA | 1, 3 | ASI03 |
| MOD-01 | GOVERN 1.6, MEASURE 2, MANAGE 3 | Value Chain and Component Integration | GV.SC, PR.PS, ID.RA | 5 | ASI04 |
| SEC-01 | MEASURE 2.7 | Information Security | PR.PS, DE.CM | 4 | ASI01, ASI02, ASI06 |
| EGR-01 | GOVERN 6, MANAGE 3 | Data Privacy; Information Security | PR.DS, PR.IR, DE.CM | 2, 4 | ASI02 |
| RES-01 | MEASURE 2.6, MANAGE 4 | none direct | PR.IR, RC.RP | none | ASI08 |
| ASS-01 | MEASURE 3, MANAGE 4 | none direct | DE.CM, ID.IM, GV.OV | 5, 7 | ASI10 |

ASI05 (unexpected code execution) and ASI07 (communication between agents) have no
SIAF control in v0.1. That is a known coverage gap.

## 3. ATLAS, OECD, Singapore and the EU

ATLAS ids use release 2026.11. **†** means the entry was not found in the part of
that release that was read. EU AI Act articles are subject pointers for counsel.
They do not say the article applies to AION.

| Control | MITRE ATLAS | OECD | Singapore dimension | EU AI Act | EU cloud objective |
|---|---|---|---|---|---|
| GOV-01 | none direct | 1.5 | Humans accountable | 17, 26 | SOV-1 |
| GOV-02 | none direct | 1.2, 1.5 | Assess and bound risks | 6, 9, 25 | SOV-2 |
| SOV-01 | AML.T0055 | 1.2, 1.4 | Technical controls | 10, 15 | SOV-2, SOV-3 |
| SOV-02 | AML.T0024, T0057† | 1.2, 1.4 | Technical controls | 15 | SOV-3, SOV-6 |
| IDN-01 | AML.T0012 | 1.4, 1.5 | Assess and bound risks | 15 | SOV-4, SOV-7 |
| ACT-01 | AML.T0053 | 1.2, 1.5 | Humans accountable | 14, 26 | SOV-4 |
| DAT-01 | T0057† | 1.2, 1.4 | Technical controls | 10, 15 | SOV-3, SOV-7 |
| MOD-01 | AML.T0010 | 1.3, 1.4 | Technical controls | 11, 15 | SOV-5, SOV-6 |
| SEC-01 | AML.T0051.001, T0053, T0080 | 1.4 | Technical controls | 15 | SOV-7 |
| EGR-01 | AML.T0024, T0086 | 1.2, 1.4 | Technical controls | 15 | SOV-3, SOV-7 |
| RES-01 | none direct | 1.4 | Technical controls | 15 | SOV-4 |
| ASS-01 | none direct | 1.3, 1.5 | Humans accountable; technical controls | 12, 18, 19, 26 | SOV-7 |

The fourth Singapore dimension, end-user responsibility, has no SIAF control in
v0.1.

## 4. ISO/IEC 42001

Every control is **undetermined** for ISO/IEC 42001. A person with a licensed copy
should record clause numbers only, with their name and the date. Do not paste
requirement text into this repository.

## 5. Keeping it current

- Recheck editions each quarter, and when NIST 2.0 is final or the EU Act changes.
- Change an applicability value only with a named reviewer, a date and a reason.
- Law stays "undetermined" until counsel records a view per tenant and
  jurisdiction.
