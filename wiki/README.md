# Workshop Wiki (Cross-Project Knowledge Base)

Living knowledge base shared across all downstream design and build projects that attach `workshop` as a git submodule.

Whenever a design conversation uncovers reusable knowledge—such as measured material thicknesses, fit clearances, joinery lessons, supplier SKUs, wiring patterns, or newly acquired tools/skills—agents record it here and propagate structured updates to the core workshop catalogs.

---

## Structure

- [log.md](./log.md) — Chronological log of cross-project learnings and dynamic updates made to `workshop/`.
- [`projects/`](./projects/) — Per-project summaries of design decisions, real-world test results, and lessons learned (use [projects/_template.md](./projects/_template.md)).
- [`topics/`](./topics/) — Reusable cross-project guides and reference notes organized by subject (use [topics/_template.md](./topics/_template.md)).

---

## Dynamic Maintenance Rules (For Agents in Downstream Projects)

1. **Consult Before Designing**: Read this index (`wiki/README.md`) and any relevant `wiki/topics/` or `wiki/projects/` pages before starting a new design so past lessons and verified tolerances are reused.
2. **Capture Durable Knowledge from Conversations**:
   - Distill **reusable** insights from design/build conversations into `wiki/topics/<topic>.md` and/or `wiki/projects/<project-slug>.md`.
   - Keep entries concise, factual, and metric (`mm`, `°`). Avoid dumping raw chat transcripts.
   - Append a dated entry to [log.md](./log.md) summarizing what was added or updated.
3. **Dynamically Update Core Catalogs**:
   When a conversation introduces or refines workshop building blocks, update the corresponding spec files directly (following their templates):
   - **Tools & Machines** → [`machines/`](../machines/) (and [`scad-libs/workshop.scad`](../scad-libs/workshop.scad) if envelopes change)
   - **Workshop Skills** → [`workshop-skills/README.md`](../workshop-skills/README.md)
   - **Third-Party Services** → [`services/`](../services/)
   - **Suppliers & Verified SKUs** → [`suppliers/`](../suppliers/)
   - **Measured Tolerances & Clearances** → [`materials/reference-tolerances.md`](../materials/reference-tolerances.md)
4. **Keep Project Deliverables Out of `workshop/`**:
   - Project-specific `.scad`, `.stl`, `.dxf`, and `BOM.md` files still belong in the parent build repository, not in `workshop/`.
5. **Submodule Git Hygiene**:
   - When modifying `workshop/` from inside a parent build repo, check whether `workshop/` is on a branch (e.g., `main`) rather than a detached HEAD before committing, and remind the user to push `workshop/` and update the parent repo's submodule pointer.

---

## Index

### Topics
*(Add links here as topic pages are created in `wiki/topics/`.)*

### Projects
- [WorkbenchDrawers](./projects/workbench-drawers.md) — Large `1700 × 900 × 900 mm` standalone 10-drawer CNC plywood workbench with asymmetric flip-symmetric plywood runners and locking caster base.
- [Hammerv1](./projects/hammer-v1.md) — Laminated `18 mm` marine plywood woodworking mallet (`300 × 135 × 72 mm`, `~700 g`) cut in a single `6.35 mm` (`1/4"`) LowRider v4 CNC job with `8 mm` dowel-pinned glue-up registration.
- [F18_simrig](./projects/f18-simrig.md) — Full-scale `1060 × 1450 × 940 mm` F/A-18C Hornet CNC sim rig cockpit (`12 mm` ply/MDF on LowRider v4) with 3D-printed DDI/UFC bezels, modular DZUS switch panels, and internal Arduino/DCS-BIOS bays.
- [toolcab](./projects/toolcab.md) — Parametric `348 × 248 × 794 mm` 12-slot CNC organiser cabinet (`16 mm` MDF carcass + `6 mm` thin dadoed ply/MDF shelves on LowRider v4) sized for Bunnings Tactix 310mm 22-Compartment boxes (`I/N 2580701`, `310 × 240 × 50 mm`).
- [indiginiousfort](./projects/indiginiousfort.md) — `1600 × 1600 mm` toddler play fort rework cladding all external walls and the crawl-in tunnel interior in `18 mm` CNC `90°` V-carved Marine Plywood with Indigenous-inspired motifs (5 LowRider v4 sheets).
