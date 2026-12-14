# Fujara · G2 · Trial 01

The printed study and these files share one split-body prototype. Page 8 enumerates the hole references. Test the reach and a sacrificial body before transferring any marks. No cut settings, controller program or verified tuning are supplied.

## Routing

- Except for the laser files and OpenSCAD exports, coordinates are inches. X runs head to foot. Y zero is the long centerline. For each bore half, set the joint face up at Z zero. Depth in the operations table is positive into the part. Re-zero after changing faces.
- Prepared pair per half, L × W × T, is 71 × 2.25 × 1.125 in. The straight flute blank remains square, 1.875 in per side. Target radius 0.625 in. The finished outside includes extra material at corners compared with a turned tube.
- Mark the final head and nominal foot at X = 0 and X = 69.12500. Leave 0.750 in extra at the foot until pitch tests. Simulate with the actual stock, cutter, clamping and machine limits. There is no programmed undercut. Finish the edge by hand on the open upper half.
- Set spread to zero in the SCAD to inspect nominal alignment. The model omits clamp hardware, the external hose, shims, seals, fitting clearance, tuning allowance and voicing bevel. Part options export individual solids with their assembly transforms. Do not infer tool paths from the mesh.

## Laser or paper

Use the SVG for a full drawing. The DXF contains a closed rectangular perimeter made of four CUT_OUTLINE lines and ENGRAVE marks. Import at 1:1 in millimeters. The short vertical witness near the left corner identifies the foot. Check 609.60 × 38.10 mm between perimeter centerlines before assigning operations. Engrave first and cut the perimeter last. Work on a shop-approved flat template material with extraction, never on the instrument. Verify kerf on a separate coupon. Crosses are engraved, with no drill contours.

On a short bed use the three paper strips in the PDF. The head SVG has a 165 × 120 mm canvas. Engrave it only. Measure both 100 mm reference lines. Templates mark nominal positions only. Anchor the 24 in strip at the nominal foot line, even with overlength stock.

## Evidence

The G2 SolidWorks export and the 67-inch chamber in Fujaras.xlsx agree on three distances from the splitting edge. The other G2 positions in H44, H48 and H52 are different even after reversing the numbering. Their origin remains unresolved. The simplified A2 OpenSCAD file and family row describe another case. Neither the PVC prototype nor an A2 table sets G2 dimensions. Winne Clement’s [making sequence](https://www.fujaraflutes.com/making) informed the review.
