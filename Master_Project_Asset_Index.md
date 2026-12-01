# Master Project Asset Index – Dublin Logistics Coordination Project

## Activity 5 deliverables
| Asset | Folder | Purpose / evidence |
|---|---|---|
| `Carrier_Communication_Template.txt` | `Phase1_Task3_Activity5/` | Draft-only carrier status enquiry / escalation; requires verified AWB and approval before sending. |
| `Carrier_Tracking_Review.csv` | `Phase1_Task3_Activity5/` | Reference-by-reference comparison of Consignment 0492, customs log identifiers and workbook identifiers. |
| `Weekly_Carrier_Performance_Summary.pdf` | `Phase1_Task3_Activity5/` | Operational snapshot and portfolio customs indicators; explicitly notes carrier-level weekly KPIs cannot be calculated from supplied evidence. |
| `Comprehensive_Inventory_and_Customs_Audit.pdf` | `Phase1_Task3_Activity6/` | Consolidated findings, risk register, action plan and evidence limitations. |
| `Master_Project_Asset_Index.md` | `Phase1_Task3_Activity6/` | This index. |

## Source evidence reviewed
| Source file | Evidence used | Key limitation |
|---|---|---|
| `Air_Freight_Master_Waybill_Consignment_0492.pdf` | Consignment 0492; high-precision electronic components; Dublin International Airport origin; 72-hour lead-time limit; 99.5% accuracy target; 0.5% mass discrepancy trigger; 4-hour escalation limit. | The PDF is a workflow/instruction document, not a completed carrier-issued AWB. No AWB number, carrier name, flight, dates, pieces or gross weight are present in the extracted content. |
| `cross_border_customs_clearance_node_dispatch.log` | 14 timestamped events; carrier Celtic Sea Freight and vehicle IR-4492-AX; customs reference C-99201-IE; manifest M-4421; batch 8829-B; SD exception and amended T1; Holyhead entry; temperature alert for Cargo P-1102. | No direct evidence maps these log references to Consignment 0492. |
| `Warehouse_Inventory_Safety_Stock_Threshold_Alert.pdf` | DUB-01 Active-Immediate; 99.5% inventory accuracy; 0.00% stock delta; database latency <15m; 72-hour lead-time screen; 08:00–18:00 service window; 30-minute routing buffer; 4-hour emergency escalation. | The referenced inventory CSV and PostgreSQL extracts were not supplied; no SKU-level quantities can be verified. |
| `cross_border_post_brexit_customs_compliance_audit.xlsx` | Detail: 15,000 rows; Summary: 30 rows; Exceptions: 600 rows. Portfolio-level outcome, origin, classification, priority and delay analysis used in reports. | No exact link to Consignment 0492 or C-99201-IE established. |

## Key reference reconciliation
- `0492`: waybill document consignment identifier.
- `C-99201-IE`: dispatch-log customs consignment identifier; linkage to 0492 unverified.
- `M-4421`: dispatch-log manifest ID; linkage unverified.
- `8829-B`: dispatch-log batch ID; linkage unverified.
- `IR-4492-AX` / `Celtic Sea Freight`: vehicle and carrier named in the dispatch log; not confirmed as carrier/vehicle for 0492.
- Workbook identifiers use `entry_reference_number` (`ERN-*`), `commercial_invoice_key` (`TEI-*`) and `manifest_link_id` (`SI-*`); no direct mapping to 0492 established.

## Outstanding evidence required for full audit closure
1. Original carrier-issued master AWB / tracking printout for Consignment 0492.
2. Carrier name, AWB number, flight, dates, origin/destination, pieces and gross weight.
3. `Warehouse_Inventory_Safety_Stock_Threshold_Alert.csv`, physical stock count and PostgreSQL verification output.
4. Activities 1–4 outputs, including earlier reconciliation results and lifecycle diagram.
5. Carrier tracking milestones and proof of delivery, once shipment identity is confirmed.
6. Freight contract / Incoterms verification schema and applicable insurance evidence.

## Audit status
**Partially verified.** Do not treat the customs log's Celtic Sea Freight / C-99201-IE movement as Consignment 0492 until documentary cross-reference evidence is obtained. Carrier email is a draft only and has not been sent.
