# Route Optimisation – Task 3 Activity 3

## Project Overview
This project analyses last-mile delivery route exceptions and proposes
improvements to incident monitoring, dispatch decisions and routing safeguards.

The analysis uses 55,000 delivery exception records covering
1 January 2023 to 19 June 2025.

## Deliverables

1. Delivery Exception Analysis.csv
   - Cleaned and enriched exception dataset.
   - Includes delivery-window flags, severity flags and coordinate validation.

2. QGIS Routing Analysis Project.qgz
   - QGIS project containing delivery exception point data.
   - Uses a heatmap renderer to visualise incident concentration.

3. Delivery Exception Heatmap.png
   - Heatmap showing the spatial density of exceptions recorded
     between 08:00 and 18:00.

4. Proposed Routing Configuration.yaml
   - Proposed incident-aware dispatch and monitoring settings.
   - Retains existing border, ferry and compliance constraints.

5. Routing Logic Diagram.drawio
   - Proposed workflow for incident validation, severity assessment,
     routing safeguards, escalation and delivery monitoring.

6. Route Optimisation README.md
   - Project documentation and limitations.

## Key Findings

- Total delivery exceptions: 55,000.
- Exceptions between 08:00 and 18:00: 22,863.
- High and Critical exceptions within that window: 9,722.
- All 55,000 records have coordinates within the analysed
  geographic bounds.

Frequent delivery-window exception categories include:
- Traffic Congestion
- Regulatory Hold
- Packaging Damage
- Severe Weather
- Manifest Error
- Temperature Excursion

Wexford Coast, Dublin North and Dublin South were among the
dispatch zones with the highest delivery-window exception counts.

## Recommendations

- Prioritise High and Critical incidents for operational review.
- Monitor recurring exception categories during 08:00–18:00.
- Review traffic, fuel, driver availability, vehicle and weather issues.
- Check restricted zones and vehicle weight limits before dispatch.
- Verify customs, Incoterms, border and ferry requirements.
- Use current road and weather information before approving
  alternative routes.
- Review unresolved exceptions and fuel anomalies daily.

## Methodology and Limitations

The analysis uses incident records, timestamps, severity classifications,
dispatch zones and recorded coordinates.

The heatmap represents the density of recorded exception points.
It does not represent actual road traffic or road-route geometry.

Route segment identifiers are used for exception-frequency analysis.
They have not been verified as physical road corridors.

No actual road-network route optimisation or calculated alternative
journeys were performed. Road-network data, verified origin and
destination points, and operational validation are required before
automated rerouting can be implemented.

The proposed configuration is a recommendation and must be
validated by logistics operations before production use.

## Software

- Python and Pandas
- Jupyter Notebook
- QGIS
- Draw.io
- YAML
- OpenStreetMap (for future road-network validation)

## Conclusion

The analysis identifies delivery exception patterns and provides
a proposed framework for more responsive incident monitoring,
safer dispatch decisions and improved routing review.
