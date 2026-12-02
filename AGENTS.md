# Workshop Repository Guidelines

This repository (`workshop`) is the single source of truth and living cross-project knowledge base for physical workshop machines, tooling, material tolerances, workshop skills, third-party fabrication services, preferred suppliers, shared OpenSCAD libraries, and the workshop wiki.

## Core Conventions

1. **Units**: Always use **millimeters (`mm`)** and **degrees (`°`)** across all Markdown specs, wiki entries, and OpenSCAD (`.scad`) libraries. Even imperial router bits (`1/4"`, `1/8"`) must list their exact metric equivalents (`6.35 mm`, `3.175 mm`) for OpenSCAD geometry.
2. **Machine, Service, Supplier & Wiki Files (`machines/*.md`, `services/*.md`, `suppliers/*.md`, `wiki/**`)**:
   - Keep structured YAML frontmatter at the top of each spec/wiki file (`id`, `name`, `category`, `envelope_mm`, `formats`, etc.) so scripts and agents can parse key limits unambiguously.
   - Follow [machines/_template.md](./machines/_template.md), [services/_template.md](./services/_template.md), [suppliers/_template.md](./suppliers/_template.md), [wiki/projects/_template.md](./wiki/projects/_template.md), and [wiki/topics/_template.md](./wiki/topics/_template.md) when adding new entries.
   - Keep in-house human/shop capabilities documented in [workshop-skills/README.md](./workshop-skills/README.md) (separate from `skills/`, which holds Antigravity AI agent skills).
   - Whenever a machine's working envelope changes, update the matching constant in [scad-libs/workshop.scad](./scad-libs/workshop.scad).
3. **OpenSCAD Libraries (`scad-libs/*.scad`)**:
   - Files meant to expose **constants** (such as `workshop.scad` or tool diameters in `cnc_helpers.scad`) should be safe for `include <...>` without rendering stray top-level geometry.
   - Files exposing **modules/functions** (`fasteners.scad`, `cnc_helpers.scad`) must render nothing at top level when included, so both `use <...>` and `include <...>` remain clean.
   - Parameterize fit tolerances and sheet thicknesses rather than hardcoding nominal stock thickness.
4. **When Referenced from a Downstream Build Project (Git Submodule)**:
   - **Consult First**: Always check [machines/bambu-lab-a1.md](./machines/bambu-lab-a1.md), [machines/lowrider-v4-cnc.md](./machines/lowrider-v4-cnc.md), [materials/reference-tolerances.md](./materials/reference-tolerances.md), [workshop-skills/README.md](./workshop-skills/README.md), [services/](./services/), [suppliers/](./suppliers/), and [wiki/README.md](./wiki/README.md) before sizing parts, choosing fabrication methods, sourcing fasteners/components, or writing OpenSCAD code.
   - **Keep Project Deliverables Separate**: Write project-specific CAD (`.scad`), manufacturing exports (`.stl`, `.dxf`, `.svg`), and `BOM.md` files into the parent build repository, not inside `workshop/`.
   - **Actively Maintain the Wiki & Catalogs**: Treat `workshop/` as a living cross-project knowledge base. Whenever a project conversation uncovers reusable design lessons, measured tolerances, proven techniques, or newly mentioned tools, skills, third-party services, or suppliers:
     1. Distill the reusable knowledge into [wiki/topics/](./wiki/topics/) and/or [wiki/projects/](./wiki/projects/), update the index in [wiki/README.md](./wiki/README.md), and append a dated entry to [wiki/log.md](./wiki/log.md).
     2. Dynamically update [`machines/`](./machines/), [`workshop-skills/README.md`](./workshop-skills/README.md), [`services/`](./services/), [`suppliers/`](./suppliers/), or [`materials/reference-tolerances.md`](./materials/reference-tolerances.md) so future projects automatically benefit from the updated inventory and lessons.
     3. Respect submodule Git hygiene: note any edits made inside `workshop/` so the user can commit them on the submodule's branch (avoiding lost commits on a detached HEAD) and update the parent repo's submodule pointer.
