# Workshop Hardware & CAD Reference (`workshop`)

Reusable hardware inventory, machine envelopes, fabrication tolerances, OpenSCAD libraries, and Antigravity agent rules/skills for designing and building physical projects.

Attach this repository to active design/build projects so AI coding/CAD agents automatically respect your real machine dimensions, tooling inventory, and joinery tolerances when generating OpenSCAD (`.scad`), `.stl`, `.dxf`/`.svg`, and `BOM.md` files.

---

## Current Workshop Machines

| Machine | Category | Working Envelope (X × Y × Z) | Primary Processes & Formats | Spec File |
| :--- | :--- | :--- | :--- | :--- |
| **Bambu Lab A1** | FDM 3D Printer | `256 × 256 × 256 mm` | Functional prints, jigs, brackets, enclosures (`.stl`, `.3mf`) | [machines/bambu-lab-a1.md](./machines/bambu-lab-a1.md) |
| **V1 Engineering LowRider v4 CNC** | Full-Sheet CNC Router | `1200 × 2400 mm` *(~80 mm Z)* | Sheet goods (plywood, MDF, acrylic, HDPE), 2.5D joinery, 3D relief (`.dxf`, `.svg`, `.stl`) | [machines/lowrider-v4-cnc.md](./machines/lowrider-v4-cnc.md) |

Additional fabrication references:
- [materials/reference-tolerances.md](./materials/reference-tolerances.md) — 3D print fit clearances and CNC sheet-stock thickness rules.
- [machines/_template.md](./machines/_template.md) — Template for adding new machines or shop tools.

---

## Repository Layout

```text
workshop/
├── AGENTS.md                           # Agent instructions for maintaining/referencing this repo
├── README.md                           # Usage & multi-repo Antigravity setup guide
├── machines/
│   ├── bambu-lab-a1.md                 # Bambu Lab A1 specs, nozzles, filaments, print rules
│   ├── lowrider-v4-cnc.md              # LowRider v4 (1200×2400 mm) specs, bits, CNC joinery rules
│   └── _template.md                    # Blank template for adding future machines
├── materials/
│   └── reference-tolerances.md         # Fit clearances, heat-set inserts, nominal vs actual stock
├── scad-libs/
│   ├── workshop.scad                   # Machine envelope constants & fit assertions
│   ├── fasteners.scad                  # Metric bolts, counterbores, hex traps, heat-set bosses, 2020
│   └── cnc_helpers.scad                # Dogbone/T-bone corner reliefs & 2D/3D sheet export helpers
├── skills/
│   └── workshop-cad/
│       └── SKILL.md                    # Shared Antigravity skill for OpenSCAD + STL/DXF + BOM builds
└── templates/
    ├── workshop-constraints.md         # Drop-in rule file for downstream design repos
    └── export-cad.sh                   # CLI script to batch-export STL & DXF artifacts via OpenSCAD
```

---

## Using `workshop` in a Design Project (Antigravity Two-Repo Setup)

Because Antigravity validates workspace sessions against the primary folder root, avoid multi-root `.code-workspace` files. Use **Approach 1 (Git Submodule)** for a self-contained single-root build repo, or **Approach 2 (Parent Wrapper Folder)** if you want decoupled Git histories on disk.

### Approach 1: Git Submodule Inside Each Build Repo *(Recommended)*

1. **Bootstrap a new or existing design project** (one-block setup from your build repo root):
   ```bash
   git submodule add https://github.com/sleeker/workshop.git workshop
   mkdir -p .agents/rules scripts cad exports/stl exports/dxf
   cp workshop/templates/workshop-constraints.md .agents/rules/workshop-constraints.md
   cp workshop/templates/export-cad.sh scripts/export-cad.sh
   chmod +x scripts/export-cad.sh
   cat << 'EOF' > .agents/skills.json
   {
     "entries": [
       { "path": "workshop/skills" }
     ]
   }
   EOF
   git add .gitmodules workshop .agents scripts
   git commit -m "Attach workshop submodule, Antigravity rules, and CAD export script"
   ```
   *(When cloning a build project on another machine later, run `git clone --recurse-submodules <project-url>` or `git submodule update --init --recursive`.)*

2. **Import reusable OpenSCAD modules** from your design project's `cad/*.scad` files:
   ```openscad
   include <../workshop/scad-libs/workshop.scad>
   use <../workshop/scad-libs/fasteners.scad>
   include <../workshop/scad-libs/cnc_helpers.scad>
   ```

3. **Batch-export `.stl` and `.dxf` manufacturing files**:
   - Name 3D-printed part files `cad/print_<name>.scad` and CNC sheet part files `cad/cnc_<name>.scad`, then run:
     ```bash
     ./scripts/export-cad.sh
     ```
   - Outputs land in `exports/stl/*.stl` (Bambu Lab A1) and `exports/dxf/*.dxf` (LowRider v4 CNC with `-D export_2d=true`).

4. **Pull latest `workshop` tool/spec updates** into a build project anytime:
   ```bash
   git submodule update --remote --merge workshop
   git add workshop && git commit -m "Update workshop specs submodule"
   ```

### Approach 2: Parent Workspace Folder *(No Submodules)*

1. Create a non-Git parent folder and clone both repositories side by side:
   ```text
   ~/Projects/active-build/          # Open THIS folder via File -> Open Folder
   ├── AGENTS.md                     # Copy from workshop/templates/workshop-constraints.md (adjust paths)
   ├── workshop/                     # Read-only hardware reference repo
   └── my-project/                   # Active design repo (.scad, exports/, BOM.md)
   ```
2. Open the parent directory via **File → Open Folder** (do not use *Add Folder to Workspace*).
3. Keep `workshop/` read-only during project builds; place all generated `.scad`, `.stl`, `.dxf`, and `BOM.md` files inside `my-project/`.
