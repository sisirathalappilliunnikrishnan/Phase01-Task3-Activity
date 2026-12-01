# SOP Version History

Repository: Phase1_Task3_Activity4
Document: Revised Customs Clearance SOP
Source baseline: Standard_Operating_Procedure_Cross_Border_Customs_Clearance.docx
Operational evidence: cross_border_customs_clearance_node_dispatch.log

## Version 1.0 – Source baseline
- Existing SOP reviewed as the baseline procedure.
- Existing controls retained as requirements: 72-hour maximum shipment lead time; per-shipment duty reconciliation; daily audit logging; 15-minute database update frequency; 4-hour critical-shipment escalation threshold; 2-hour minor-discrepancy response; immediate customs-seizure escalation.

## Version 1.1 – Proposed working revision
- Added a mandatory document-completeness validation gate, including supplementary declaration checks where required for excise goods.
- Added a DOCUMENTATION HOLD status and explicit correction / revalidation steps.
- Clarified EORI, commodity-code, freight-weight, origin / destination, tariff and duty checks.
- Added a duty-variance instruction that refers to the currently approved internal tolerance; no numeric tolerance was invented because the source SOP does not specify one.
- Added decision gates for document validity, data agreement, duty reconciliation, node communications and positive customs release evidence.
- Added node timeout, redundant-channel, message-buffer and post-recovery reconciliation steps.
- Added cargo-condition alert recording and escalation steps based on the refrigerated cargo event in the dispatch log.
- Added mandatory incident-record fields and management audit evidence requirements.
- Retained existing timing thresholds and response priorities without alteration.

## Evidence mapping
- EX-001: C-99201-IE missing supplementary declaration for excise goods; amended T1 received and hash verified before Dublin Port clearance.
- EX-002: 14 ms cross-channel synchronisation latency.
- EX-003: HLY-04 communication timeout and recovery; outbound message buffer cleared.
- EX-004: Cargo P-1102 temperature deviation of 2.4°C; driver contacted; temperature stabilised to the logged 2–4°C range.
- EX-005: Holyhead entry gate transit-document confirmation and final manifest audit.

## Approval status
Version 1.1 is proposed and is not effective until reviewed and approved by the Compliance Manager and checked against current customs authority requirements and internal document-control policy.

## Git record
Git repository initialised and deliverables committed.
81754fc (HEAD -> master) Create proposed customs SOP review deliverables
