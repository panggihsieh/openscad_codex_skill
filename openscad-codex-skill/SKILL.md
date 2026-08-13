---
name: openscad-codex-skill
description: Convert multi-angle object photos, sketches, and measured dimensions into modular parametric OpenSCAD projects. Use when Codex must inspect physical structure, separate functional modules, distinguish measured/derived/estimated dimensions, plan a model, generate SCAD files, and iteratively render, visually inspect, refine, and export the model through an OpenSCAD MCP server or local OpenSCAD CLI.
---

# OpenSCAD Photo-to-Model Workflow

Turn physical references into a modular, measurable, visually verified OpenSCAD project.

## Follow the workflow

### 1. Inspect the references

- Inspect every supplied image at the highest useful resolution.
- Identify each view: top, bottom, front, side, rear, oblique, or detail.
- Reconcile occlusion and perspective across images before deciding topology.
- Identify bodies, mounts, guards, structural ribs, fasteners, joints, clearances, and repeated parts.
- Never equate hole count, support count, motor count, or module count without evidence.
- State competing interpretations when the photographs remain ambiguous.

### 2. Decompose the object

List each module with its function, count, geometry, joint type, load path, known dimensions, unknown dimensions, and provisional assumptions. Preserve separable source modules even when the manufactured object is one piece; also provide an assembly entry point.

Read [measurement-checklist.md](references/measurement-checklist.md) before requesting dimensions or interpreting diameter, spacing, angle, and clearance measurements.

### 3. Classify dimensions

Classify every important value as:

- `measured`: supplied or physically measured; do not alter silently.
- `derived`: computed from measured geometry; record the formula.
- `estimated`: inferred from photographs; label it explicitly and centralize it for later correction.

Ask for clarification before coding only when uncertainty changes topology, module count, symmetry, joint method, assembly direction, or primary load structure. Otherwise continue with named estimated parameters.

### 4. Write the plan before geometry

Present a concise plan containing:

1. Structural interpretation.
2. Proposed modules and build order.
3. Measured dimensions.
4. Derived dimensions and formulas.
5. Unknown or estimated dimensions.
6. Preview and validation views.

Pause for the user only when a decision would materially change the model. Treat later measured values as authoritative over photo-derived estimates.

### 5. Create a modular project

Create every new model in a new directory. Do not overwrite an existing project unless explicitly requested.

Use this structure:

```text
project-name/
├── config.scad
├── lib.scad
├── 01_<module>.scad
├── 02_<module>.scad
├── project-name.scad
└── renders/
```

- Put shared dimensions, tolerances, quality settings, and assumptions in `config.scad`.
- Put genuinely reused geometry helpers in `lib.scad`.
- Make each numbered module independently previewable and exportable.
- Make the assembly entry point support `part = "assembly"` and `exploded = false`.
- Use descriptive physical names; do not preserve a wrong historical name merely to avoid renaming a new file.

### 6. Generate simple parametric OpenSCAD

- Prefer `module`, `difference`, `union`, `hull`, extrusion, transforms, loops, and arrays.
- Generate repeated symmetric structures from a count and angular formula.
- Avoid duplicated hard-coded dimensions, zero-thickness faces, coincident-only joints, and unexplained magic numbers.
- Add explicit fit clearance to holes, slots, and sockets.
- Add Traditional Chinese comments beside estimated dimensions and non-obvious construction choices when working in a Chinese-language project.
- Make the smallest change required in each refinement cycle.

### 7. Render through OpenSCAD MCP

Prefer the configured OpenSCAD MCP tool:

1. Render an isometric PNG.
2. Render top, front, and side PNGs.
3. Add bottom or rear views when hidden structure matters.
4. Inspect the returned images before editing again.
5. Export STL only after the visual structure is coherent.

If the MCP accepts SCAD source but cannot resolve project `include` or `use` statements, create a temporary flattened preview source without destroying the modular files.

If MCP tools are absent, fail to start, or cannot render required OpenSCAD features, use [render_views.ps1](scripts/render_views.ps1) with the local OpenSCAD CLI and disclose the fallback. Do not claim MCP validation when only CLI validation occurred.

### 8. Critique every iteration

Check all of the following:

- correct module and repeated-part counts;
- symmetry, orientation, and proportions;
- actual solid intersection at intended joints;
- no unintended collisions or penetrations;
- correct vertical layering, angles, and ground clearance;
- motor, propeller, wire, fastener, and tool-access clearance;
- printable wall thickness and supported load paths;
- hole diameters and fit tolerances.

For every cycle: identify one coherent issue set, modify only affected parameters/modules, rerender the relevant views, compare, and confirm no regression elsewhere.

### 9. Verify completion

Before calling the result complete:

1. Complete an OpenSCAD full render, not only preview compilation.
2. Confirm the top-level object is valid non-empty 3D geometry.
3. Export a non-empty STL.
4. Inspect at least isometric, top, front, and side views.
5. List all remaining estimated dimensions.
6. Classify the deliverable as concept, dimension-check, fit-test, printable prototype, or calibrated manufacturing model.

Never describe a model as production-ready without verified tolerances, material choice, manufacturing process, and assembly testing.

## Report each cycle

Report:

- what changed;
- which measured dimensions were applied;
- which assumptions remain;
- render and geometry-check results;
- the next most valuable measurement;
- links to updated SCAD, previews, and STL artifacts.

