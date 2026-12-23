<div align="center">

<img src="./assets/hero-banner.svg" alt="Pocket Shelf hero banner: a blue 3D-printed desk shelf holding a small cyan item" width="100%" />

**A one-piece desk shelf for keys, earbuds, and other pocket-sized items. Designed to print without supports.**

<br />

[![OpenSCAD](https://img.shields.io/badge/OpenSCAD-Parametric-387AB8?style=for-the-badge&labelColor=0F172A)](./pocket_shelf.scad)
[![No Supports](https://img.shields.io/badge/Print-No_Supports-22D3EE?style=for-the-badge&labelColor=0F172A)](#quick-start)
[![STL](https://img.shields.io/badge/Mesh-STL_Included-10B981?style=for-the-badge&labelColor=0F172A)](./pocket_shelf.stl)
[![Status](https://img.shields.io/badge/Status-First_Pass-F59E0B?style=for-the-badge&labelColor=0F172A)](#status)

<p align="center">
  <a href="#highlights">Highlights</a> &nbsp;·&nbsp;
  <a href="#quick-start">Quick Start</a> &nbsp;·&nbsp;
  <a href="#parameters">Parameters</a> &nbsp;·&nbsp;
  <a href="#project-structure">Structure</a> &nbsp;·&nbsp;
  <a href="#status">Status</a>
</p>

</div>

---

## Highlights

| Feature | Detail |
| :--- | :--- |
| **Support-free print** | Flat base on the build plate; rails rise straight up. |
| **Parametric model** | Every dimension is a named variable in [`pocket_shelf.scad`](./pocket_shelf.scad). |
| **Ready-to-slice mesh** | [`pocket_shelf.stl`](./pocket_shelf.stl) is included, so you can skip OpenSCAD. |
| **Compact footprint** | 120 × 65 × 18 mm overall, on a 3.2 mm base. |

![Pocket Shelf render preview](./pocket_shelf_preview.png)

---

## Quick Start

1. Print [`pocket_shelf.stl`](./pocket_shelf.stl) with the **flat base on the build plate**.
2. Use **no supports**. The rails are designed to print without them.

To change the design, open `pocket_shelf.scad` in [OpenSCAD](https://openscad.org/), edit the variables, and export a new STL.

> [!IMPORTANT]
> The STL is a first-pass model. Fit and strength still need confirmation with a physical print.

---

## Parameters

All values are in millimeters. Defaults come from `pocket_shelf.scad`. The table is sorted alphabetically.

| Variable | Default | Description |
| :--- | ---: | :--- |
| `back_height` | `18` | Total height of the back rail. |
| `base_thickness` | `3.2` | Thickness of the flat base slab. |
| `corner_radius` | `4` | Corner radius of the footprint. |
| `front_lip_height` | `6` | Height of the front lip. |
| `shelf_depth` | `65` | Outer depth of the shelf (Y axis). |
| `shelf_width` | `120` | Outer width of the shelf (X axis). |
| `side_height` | `12` | Height of the side rails. |
| `wall_thickness` | `2.4` | Thickness of every rail. |

---

## Project Structure

```text
3d-shelf/
├── assets/
│   └── hero-banner.svg          # README hero banner
├── README.md
├── pocket_shelf.scad            # parametric OpenSCAD source
├── pocket_shelf.stl             # ready-to-slice mesh
└── pocket_shelf_preview.png     # render preview
```

---

## Status

Pocket Shelf is a **first-pass design**. The geometry and STL are complete, but fit and strength have not been confirmed on a physical print yet. Print one, test it with the items it's meant for, and adjust the parameters if needed.
