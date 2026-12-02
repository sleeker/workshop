---
id: workshop-skills
name: Workshop Skills & Capabilities
skills:
  - woodworking
  - metal-working
  - microcontroller-programming
  - mechanical-work
  - soldering
  - wiring
  - design
  - desktop-publishing
---

# Workshop Skills & Capabilities

Reference catalog of in-house fabrication, electronics, mechanical, and design skills available in this workshop. When planning a build in a downstream project, prefer approaches that combine these capabilities with the workshop's [machines](../machines/), [third-party services](../services/), and [suppliers](../suppliers/).

> **Note**: This directory (`workshop-skills/`) documents *human/shop fabrication capabilities*. Antigravity AI agent skills live separately in [`skills/`](../skills/).

## Skills Overview

| Skill | ID | Typical Workshop Applications |
| :--- | :--- | :--- |
| **Woodworking** | `woodworking` | Timber joinery, cabinetry, jigs, sheet goods assembly, sanding, finishing |
| **Metal Working** | `metal-working` | Cutting, drilling, tapping, filing, deburring, brackets, frames, light fabrication |
| **MicroController Programming** | `microcontroller-programming` | Firmware for ESP32, Arduino, RP2040/Pico, STM32; sensors, actuators, communications |
| **Mechanical Work** | `mechanical-work` | Bearings, shafts, belts, leadscrews, fasteners, linkages, enclosures, assembly & alignment |
| **Soldering** | `soldering` | Through-hole & SMD PCB assembly, wire-to-board joints, heat-set inserts, rework |
| **Wiring** | `wiring` | Looms, crimping, connectors, power distribution, strain relief, panel wiring |
| **Design** | `design` | Parametric CAD (OpenSCAD), mechanical layout, ergonomics, enclosures, fixtures |
| **Desktop Publishing** | `desktop-publishing` | Labels, front-panel graphics, assembly manuals, decals, documentation, print layouts |

---

## Detailed Capabilities

### Woodworking (`woodworking`)
- **Scope**: Cutting, shaping, joining, and finishing timber, plywood, MDF, and sheet goods.
- **Pairs well with**: [LowRider v4 CNC](../machines/lowrider-v4-cnc.md) for CNC-cut sheet panels and jigs; [Bunnings](../suppliers/bunnings.md) for timber, sheet stock, adhesives, and finishes.

### Metal Working (`metal-working`)
- **Scope**: Measuring, cutting, drilling, countersinking, tapping metric threads, filing, deburring, and assembling aluminium extrusion or steel/aluminium brackets and plates.
- **Pairs well with**: [Action Laser Cutting](../services/action-laser-cutting.md) for precision laser-cut steel, stainless, and aluminium plate parts; [Bunnings](../suppliers/bunnings.md) for stock profiles and fasteners.

### MicroController Programming (`microcontroller-programming`)
- **Scope**: Embedded firmware development (C/C++, Arduino, PlatformIO, ESP-IDF, MicroPython), I2C/SPI/UART/CAN peripherals, motor/stepper/servo control, Wi-Fi/BLE telemetry, and state machines.
- **Pairs well with**: Soldering, Wiring, and 3D-printed enclosures from the [Bambu Lab A1](../machines/bambu-lab-a1.md).

### Mechanical Work (`mechanical-work`)
- **Scope**: Mechanical assembly, linear motion, bearings, pulleys, shafts, alignment, torque/fastener selection, heat-set insert installation, and troubleshooting mechanical fit.
- **Pairs well with**: [reference-tolerances.md](../materials/reference-tolerances.md) and [`scad-libs/fasteners.scad`](../scad-libs/fasteners.scad).

### Soldering (`soldering`)
- **Scope**: PCB component soldering (through-hole and SMD), protoboard/perfboard builds, header pins, connector tinning, rework, and brass heat-set insert installation into 3D-printed parts.
- **Pairs well with**: MicroController Programming and Wiring.

### Wiring (`wiring`)
- **Scope**: Harness/loom planning, wire gauge selection, crimping (JST, DuPont, ferrules, ring/spade terminals), heat-shrink insulation, cable routing, power distribution, and strain relief.
- **Pairs well with**: Soldering, Mechanical Work, and 3D-printed cable clips/enclosures.

### Design (`design`)
- **Scope**: System architecture, parametric 3D/2D CAD modeling (OpenSCAD), DFM (design for manufacturing) across FDM 3D printing, CNC routing, and laser cutting, plus BOM planning.
- **Pairs well with**: [`scad-libs/`](../scad-libs/) and [`skills/workshop-cad/SKILL.md`](../skills/workshop-cad/SKILL.md).

### Desktop Publishing (`desktop-publishing`)
- **Scope**: Print-ready graphic layouts, control-panel overlays, equipment labels, wiring diagrams, assembly instructions, templates, and documentation.
- **Pairs well with**: Design and final project documentation.
