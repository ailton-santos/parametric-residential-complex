# Parametric Residential Complex — 3D Architectural Maquette (OpenSCAD)

A fully parametric, 1:1 metric-scale (`1 unit = 1 meter`) 3D architectural site and high-rise complex model built in **OpenSCAD**. Designed for computational design studies, urban massing exploration, and automated CAD/BIM mesh generation.

<p align="center">
  <img src="renders/01_overview_isometric.jpg" alt="Parametric Residential Complex - Isometric Overview" width="900">
</p>

## Key Engineering & Computational Design Features
- **True 1:1 Metric Scale:** Modeled in meters across an irregular > 9,000 m² polygon parcel integrated with surrounding avenues and diagonal road geometry.
- **OpenSCAD Customizer Ready:** Exposes structured UI parameters for tower story counts (`10–35` floors), floor-to-floor heights, and layer visibility toggles.
- **Podium Cutaway Mode (`show_facade_section`):** Dynamically caps high-rise towers at podium + 4 stories to inspect ground-level circulation, aquatic decks, and amenity zoning.
- **Modular Assembly Architecture:** Clean separation between urban context, site grading, monumental gatehouse, parametric residential towers, aquatic complex, sports courts, and landscaping.
- **Headless CLI Rendering:** Supports automated batch image generation and `.stl` / `.3mf` mesh export for downstream BIM, visualization, or 3D printing pipelines.

## Repository Structure
```text
parametric-residential-complex/
├── src/
│   └── parametric_residential_complex.scad
├── renders/
│   ├── 01_overview_isometric.jpg
│   ├── 02_site_plan_top.png
│   └── 03_podium_section_cut.png
├── LICENSE
└── README.md
```

## Configurable Parameters

| Parameter | Default | Range / Type | Description |
| :--- | :---: | :---: | :--- |
| `north_tower_floors` | `24` | `10–35` | Typical residential stories for the North Tower |
| `south_tower_floors` | `24` | `10–35` | Typical residential stories for the South Tower |
| `typical_floor_height` | `2.85` | `float (m)` | Floor-to-floor height for typical residential levels |
| `podium_floor_height` | `4.80` | `float (m)` | Ground-level lobby and amenity podium height |
| `show_facade_section` | `false` | `bool` | Caps towers at 4 stories for podium cutaway presentation |
| `show_urban_context` | `true` | `bool` | Toggles adjacent streets and sidewalks |
| `show_amenity_podium` | `true` | `bool` | Toggles pools, pool house, tennis/sand courts, and parks |
| `show_landscaping` | `true` | `bool` | Toggles procedural palm trees, flowering trees, and hedges |

## Quick Start

### Interactive Mode (GUI)
1. Open `src/parametric_residential_complex.scad` in **OpenSCAD** (`2021.01` or newer).
2. Enable **Window → Customizer** to adjust story counts and toggle site layers in real time.
3. Press `F5` for fast preview or `F6` to compute the CSG mesh and export `.stl` / `.3mf`.

### Automated CLI Rendering
Generate high-resolution views directly from the command line:

```bash
# Full isometric render (1920x1080)
openscad -o renders/01_overview_isometric.png \
  --imgsize=1920,1080 \
  --colorscheme="BeforeDawn" \
  --viewall --autocenter \
  src/parametric_residential_complex.scad

# Podium cutaway view via parameter override
openscad -o renders/03_podium_section_cut.png \
  --imgsize=1920,1080 \
  --colorscheme="BeforeDawn" \
  --viewall --autocenter \
  -D show_facade_section=true \
  src/parametric_residential_complex.scad
```

## Site Zoning Overview
- **Towers & Podium:** Dual high-rise towers with cantilevered glass balconies, horizontal slab reveals, podium curtain walls, and mechanical roof crowns.
- **Aquatic Complex:** 24.5 m lap pool with wet-deck loungers, in-pool palm planters, kids pool, timber sun decks, and bronze pergolas.
- **Sports & Recreation:** Regulation-proportioned clay tennis court with perimeter fencing, sand court arena, gourmet BBQ pavilion, private plunge-pool house, kids playground, and pet agility park.

## License
Distributed under the MIT License. See `LICENSE` for more information.