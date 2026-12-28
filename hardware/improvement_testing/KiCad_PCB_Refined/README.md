# Refined PCB - exploratory layout

Open ELEC490.kicad_pro in KiCad, then open the PCB Editor. This is a separate project copy based on KiCad_PCB_Compact; the source project and prior variants are unchanged.

## Placement

- Board outline: 176 x 124 mm (unchanged from compact variant).
- Four mounting holes: 5.5 mm center offset from each adjacent board edge; rectangular 165 x 113 mm mounting pattern.
- J1 and J2: diagonally balanced connector body positions.
- Aligned upper input capacitor and boost inductor courtyards.
- Matched heatsink positions and centered, evenly spaced capacitor bank.
- Common output filter axis; aligned bottom control connectors.
- Updated silkscreen and routing for the relocated components.

## Verification and limitations

- Schematic / project settings unchanged from the compact variant.
- ERC: no active errors or warnings (the pre-existing driver output exclusion remains documented in ERC_Exclusions.txt).
- DRC: eight existing heatsink/device courtyard or pin-overlap findings; zero warnings, unconnected pads or footprint parity errors. See DRC_Report.txt.
- Mechanical fit, connector and tool access, thermal performance, conductor sizing and switching-loop/EMI performance require review before manufacture.
- No changes were made to component values or electrical connectivity.
- Refined_PCB.pdf includes the component layout and both copper layers.

## Visual refinement (second pass)

- All visible board and reference text is horizontal; duplicate fabrication text is hidden.
- PV sensing row: R7, R8, R9, C5, R5 and R6 regularly spaced, with U2 centered below.
- Gate driver row: R2, R1, U1, C4, C3, R16 and J3 aligned, with references above.
- Output sensor voltage-divider row above U3, R11/R12/R10 row below, C6 kept near the sensor supply pin.
- Bottom-right R4/R3 aligned above J5; HS1 and L1 body left edges match.
- Displaced small-signal routing and power pours updated; dimensions and component connectivity unchanged.
- Latest checks: 0 active ERC, 8 previous heatsink-related DRC errors, 0 disconnected items and 0 parity issues.

## Visual refinement (third pass)

- Gate-driver row shifted right 7 mm; C1/L1 physical top edges aligned.
- H2 and H4 references above holes; H3 reference below hole.
- R4/R3/J5 group moved upward and rightward, J5 center aligned with resistor midpoint.
- Output sensing arranged symmetrically about x=139 mm; rows at y=92 and 124 mm, U3 at (139,108), C6 at (139,99).
- Rerouted local signals and adjusted adjacent power pours to fit the new placement; no schematic changes.
- Latest check: 0 active ERC errors/warnings, eight existing heatsink courtyard/PTH errors, 0 DRC warnings, 0 unconnected, 0 parity errors.

## Power-routing refinement

- Input sensing row compressed and centered above relocated U2, entirely beside the widened PV_PLUS corridor.
- Output sensing arranged into two symmetric rows above U3; C6 remains on the centerline near its supply pin. Power fanout leaves below U3 without crossing low-current traces.
- Rotated all four capacitor footprints consistently, preserving body centers; positive pads face BOOST_RAW, return pads face the back ground plane.
- Routed the BOOST_RAW corridor around the right HS2 mounting hole; adjusted adjacent D1 pour boundary.
- Front power-pour geometry audit: no sampled foreign track centerline, pad center, or via center inside the power-pour polygons. See Copper_Audit.txt. The PV_PLUS width at y=180 mm changed from two strips totaling about 3 mm to one continuous strip about 14 mm wide.
- 0 active ERC errors or warnings; 8 previous heatsink-related mechanical DRC errors; no new DRC warnings, unconnected items, or parity issues. Copper thickness, ampacity, temperature, EMI and clearances still require validation.

## Copper-pour clearance refinement

- Output connector J2, inductor L2 and shunt R17 shifted right 3 mm, retaining their common centerline; associated pours reshaped.
- All front power pours configured for 1.0 mm clearance. Added ELEC490.kicad_dru, a preliminary 1.0 mm rear ground-plane-to-high-power-net clearance rule; ordinary low-voltage rear signal clearance remains 0.5 mm.
- Calculated minimum distance between filled distinct front pours increased from 0.5 to 1.0 mm. Example BOOST_RAW/PV_PLUS gap increased from 0.5 to 2.5 mm. PV_PLUS remains approximately 14 mm wide at the former sensing-row bottleneck. See Copper_Clearance_Audit.txt.
- No change to original board envelope or schematic. Fixed component pad spacings (e.g. U2/U3 0.67 mm nominal gap) are not changed by pour settings. This is not a safety certification; peak voltage, applicable creepage and clearance requirements, thermal and EMI performance must be verified before manufacture.
- 0 active ERC; 8 pre-existing mechanical DRC findings; no new DRC warnings, unconnected items or parity issues.

## Electrical-priority refinement (27 December 2026)

This is the current layout; the previous sections record earlier revisions rather than current placements.

- Rotated HS1/Q1 and HS2/D1 into a facing arrangement while retaining their device-to-heatsink relative geometry and original mounting pattern. The Q1 drain to each D1 anode pad-center distance is now 28.29 mm (previously 38.55 mm and 49.45 mm). This is a geometry metric, not a measured loop inductance.
- Reshaped the switch-node copper into narrower, forked paths and widened the common drain neck; calculated filled front zone area is 504.90 mm² rather than 775.74 mm² (about 34.9% smaller). The output bank is now a symmetric 2-by-2 arrangement with positive pads facing the shared BOOST_RAW trunk.
- R1-to-Q1 gate pad distance is 13.16 mm (previously 13.81 mm); U1 supply pin to C4 supply pad distance is 4.45 mm (previously 5.77 mm). Gate loop is still limited by the selected large heatsink/device geometry. Direct front copper connects both U1 ground pins to C4 and C3 ground pads, supplementing the local ground vias and rear PGND plane. R2 remains a gate pull-down.
- Shifted long I2C/power-sensor backbones to the bottom/right perimeters, leaving rear ground copper more continuous beneath the switching region. Added a local front ground connection between R15/R10 to reconnect their sensor ground.
- Board size, stackup assumptions (1.6 mm FR4, 2 oz copper/front and rear), and mounting hole centers are unchanged. The original 44 footprints, reference designators, values, footprint IDs, and pad-to-net assignments are unchanged. The boost schematic is restored byte-for-byte to its original pre-electrical-refinement version; no components are added or removed.
- Filled distinct front power zones have a measured minimum gap of 1.0 mm. SW to BOOST_RAW is 1.10 mm minimum. No sampled foreign front pad/track/via centers are within power zone outlines (see audits). The measurement applies to poured zone polygons, not every individual pad or safety creepage path.
- ERC: zero active errors/warnings; existing driver exclusion retained. DRC with refilled zones and schematic parity: eight existing heatsink/device mechanical courtyard/PTH findings, zero DRC warnings, zero unconnected pads and zero parity issues. Do not waive the mechanical findings until actual fitted heatsink, electrical isolation, pin bending, standoff and assembly clearances have been reviewed.
- Before fabrication: verify worst-case MOSFET/diode/inductor/capacitor losses, transient voltage overshoot and voltage insulation requirements; calculate the temperature rise of the narrow copper/pad necks and check actual fabricator stackup, thermal model and current rating; inspect gate/source waveforms and switching-node ringing on a current-limited bench setup under supervisor review. The 1 mm target is not a safety certification. Electrical geometry and DRC/ERC have been checked; no electrical or thermal simulation or hardware testing was performed in this revision. Thermal analysis is the next design review. Before actual energization, the physical assembly and basic safe operation must still be verified under supervisor review.

## Focused A–D electrical review (current revision)

Scope: A switching loop, B switch-node copper area, C gate driver placement and D current capacity only. The 44 original footprints (references, values, footprint IDs, and pad net mappings) are unchanged; no schematic edits.

- **A:** the existing face-to-face heatsink arrangement retains the improved Q1-drain to D1 anode distance of 28.29 mm compared with the original 38.55 mm. The four original electrolytic capacitors remain on the output bus. No additional HF capacitor was introduced; these bulk capacitors do not provide the same high-frequency performance as a dedicated ceramic. The large heatsink packages limit additional loop compaction.
- **B:** the existing compact switch node remains 504.90 mm² rather than 775.74 mm² (34.9% reduction). Common drain pour cross-section is approximately 5.8 mm; the vertical SW trunk is 6.0 mm at the checked cross-section. The BOOST_RAW throat at the diode cathode was widened from 4.4 mm to 4.7 mm nominal. These are representative geometry measurements, not a loop-inductance prediction.
- **C:** R1, U1 and existing C4 moved closer; U1 rotated so C4 has a direct top-layer VDD connection to U1 and a short local ground return. Q1-gate to R1 routed path decreased from 14.45 to 11.82 mm relative to the immediately preceding revision; U1-VDD to C4 routed path from 6.20 to 2.65 mm. The driver is still constrained by the heatsink envelope. R2 remains a high-resistance static pull-down. Texas Instruments UCC27511A datasheet, section 9: https://www.ti.com/lit/ds/symlink/ucc27511a.pdf
- **D:** all eight primary pins of each ACS37800 have full-pad-width 0.60 mm front copper fan-outs, with the nearest opposing-net pins diverging away from one another. Four outside-pad vias (0.8 mm diameter, 0.4 mm drill) per pin bank connect to a same-net rear copper heat spreader; four spreaders total, 16 vias. This preserves the isolation between the distinct primary nets and avoids solder-wicking risks from standard open via-in-pad. Rear PGND remains continuous beneath the principal switching region. The Allegro datasheet recommends attention to PCB heat spreading (p. 44): https://www.allegromicro.com/-/media/files/datasheets/acs37800-datasheet.pdf
- The measured minimum filled front and rear pour spacing is 1.0 mm. Fixed device pad pitch is unchanged. No foreign pad/track/via centers lie inside front power-pour polygons. Reports: Copper_Audit.txt and Copper_Clearance_Audit.txt.
- Current screening: nominal 70 µm (2 oz) finished copper, 10 A illustrative DC scenario. Reviewed representative cross sections of 4.7–14.0 mm outside component pad banks; 4 x 0.60 mm = 2.4 mm combined primary lead-pad width per bank if currents share equally. This local unavoidable package neck is a priority in the thermal analysis. Copper-only resistance per length estimated at 20 C with rho = 1.724e-8 ohm*m; actual temperature, RMS current, finished copper thickness, solder and package thermal behavior affect performance. A published third-party IPC-2152 fit suggests about 4.56 mm for 10 A and 20 C rise with 2 oz external copper (https://nordicpcb.com/tools/pcb-trace-width-calculator); it is not an IPC certification or a direct analysis of the short pad neck. IPC guidance emphasizes copper planes, copper weight and board material: https://www.ipc.org/system/files/technical_resource/E7%26S22_03.pdf. Confirm thermal results using actual operating RMS current and fabricator thickness.
- ERC 0 active errors/warnings, DRC 8 previously known heatsink/device mechanical issues, no electrical DRC violations, no warnings, no unconnected or parity items. No new schematic components. Thermal analysis is the next design review; safe physical assembly verification remains necessary.

## Heatsink mechanical DRC review (latest revision)

Prior report: two courtyard overlaps and six PTH-inside-courtyard errors. The heatsink library footprint used a full rectangular courtyard across the empty central recess of the Boyd extrusion.

- The manufacturer's drawing for 529701B02500G specifies a 41.91 x 25.40 mm cross-section, a 17.02 mm central span, a 1.57 mm thick central web, 25.4 mm solder-pin pitch, 2.67 mm recommended PCB plated-hole diameter and 3.18 mm raised bottom recess. The two existing PCB holes per heatsink are plated, 2.70 mm drill, 25.40 mm pitch, 4.50 mm copper diameter. No hole dimensions/locations were changed. Manufacturer drawing/catalog: https://www.mouser.lt/datasheet/2/2/BODC_S_A0012449686_1-2900824.pdf (5290 series); https://static.chipdip.ru/lib/430/DOC012430143.pdf.
- Replaced the rectangular F.Fab and F.CrtYd outlines of the custom heatsink in the project library and both board instances with conservative I-shaped fin-envelope/central-web outlines. Physical wing rectangle: +/-20.955 mm length, +/-12.7 mm depth, inward edge +/-8.51 mm; web +/-0.785 mm. Courtyard keeps outer half-extents 21.5 x 13.25 mm, inner edge +/-8.26 mm and web +/-1.035 mm. This is an envelope, not an exact fin-by-fin 3D model. All six PTH-inside-courtyard errors disappear without exceptions.
- The mounting-hole pitch and location are nominally compatible with the TO-247 devices (manufacturer specifies this heatsink for TO-218/TO-247). Nominal body-width comparison: Q1 IRFP4568PbF max 15.87 mm plus up to 0.127 mm mold flash on each side (16.124 mm); D1 STPS80150CW max 15.75 mm; central span nominal 17.02 mm. The nominal residual width is approximately 0.90 mm and 1.27 mm total, respectively, before heatsink tolerances. Both devices have mounting holes compatible with the nominal 3.66 mm heatsink hole diameter. The rear package surface is nominally positioned against the heatsink web (3.12 mm pad-row offset, 2.33 mm footprint rear-body offset, 0.785 mm web half-thickness). Mechanical hole height, fastener, spacing with the specified thermal interface, available lead insertion and isolation still need physical or 3D assembly verification. Sources: https://www.infineon.com/assets/row/public/documents/24/49/infineon-irfp4568-datasheet-en.pdf (p. 8), https://www.st.com/resource/en/datasheet/stps80150c.pdf (pp. 6–7).
- Two remaining DRC errors are Q1/HS1 and D1/HS2 courtyard overlaps across the intended semiconductor-to-web attachment interface. They are candidates for individual exclusion AFTER the actual mounting arrangement has been confirmed. No exclusion, global rule suppression, or change to the devices' footprints was applied. A 2D check cannot verify hardware fit, insulation, or stress on leads.
- Both heatsinks' two plated solder-pin pads now have a 1.0 mm local clearance; custom rule 'Heatsink solder-pin copper clearance' applies on both layers to future pours/tracks. Measured minimum distance from each of the four pad copper boundaries to the rear PGND zone is 1.00 mm (previously 0.50 mm). Front power zones and rear power-zone spacing remain at least 1.00 mm. The tabs can be electrically active (Q1 drain, D1 common cathode); if electrically isolated heatsinks are intended, verify insulating thermal interface and isolated fastener arrangement; otherwise treat heatsinks and pins as live conductive parts and verify appropriate separation/guarding. The 1 mm spacing is a project design target, not a safety certification.
- Latest ERC: 0 active errors/warnings. DRC: 2 courtyard-overlap errors, 0 electrical violations, 0 warnings, 0 unconnected items, 0 schematic parity errors. All 44 footprint references, positions, parts, pad dimensions and pad net assignments are unchanged. SW zone area still 504.90 mm²; track and via counts 462 and 54, unchanged. No schematic changes.
