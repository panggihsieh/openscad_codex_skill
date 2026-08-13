# Physical measurement checklist

Use this checklist only for dimensions relevant to the current object. Ask for the smallest set that resolves the next modeling decision.

## Measurement semantics

- Confirm whether a diameter is an inside diameter, outside diameter, shaft diameter, hole diameter, pitch-circle diameter, or center-path diameter.
- Confirm whether spacing is center-to-center, edge-to-edge, adjacent, opposite, diagonal, or projected onto a plane.
- Confirm whether an angle is measured from horizontal, vertical, a mating surface, or the part centerline.
- Record units once and keep the OpenSCAD project in millimeters unless the user specifies otherwise.

## Core geometry

- Overall length, width, and height.
- Repeated-part count and symmetry axis.
- Wall, floor, rib, and flange thickness.
- Inside and outside radii.
- Corner and fillet radii when functionally important.

## Interfaces

- Hole diameter and center locations.
- Screw size, head shape, nut dimensions, and insertion direction.
- Shaft, bearing, motor, battery, board, and connector envelope.
- Slot width, insertion depth, clip deflection, and mating overlap.
- Required assembly and tool-access clearance.

## Motion and safety clearance

- Propeller or rotating-part swept diameter.
- Wire bend radius and exit direction.
- Moving-part travel and hard-stop locations.
- Ground clearance and impact zones.

## Manufacturing

- Material and process: FDM, resin, machining, molding, or other.
- Printer nozzle and layer height when applicable.
- Preferred fit: loose, sliding, press, or fastened.
- Minimum supported wall and rib thickness.
- Orientation-sensitive overhangs and bridging.

## Useful formulas

```text
Regular n-gon circumradius:
R = side / (2 × sin(180° / n))

Nominal clearance hole:
hole diameter = part diameter + fit clearance

Vertical drop from incline:
drop = horizontal run × tan(angle)
```

Treat formulas as derived dimensions and retain their measured inputs in `config.scad`.

