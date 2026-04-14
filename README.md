# VEVOR PACKOUT Single Drawer Organizer

Parametric OpenSCAD organizer for one shallow drawer in the Milwaukee PACKOUT 4-Drawer toolbox, tuned around the VEVOR 65-piece 1/2-inch drive impact socket set.

![Preview](preview/vevor_packout_single_drawer_organizer_v01_preview_iso.png)

## What This Repo Includes

- Editable source: [source/vevor_packout_single_drawer_organizer_v01.scad](source/vevor_packout_single_drawer_organizer_v01.scad)
- Left-half export wrapper: [source/vevor_packout_single_drawer_organizer_left_half_v01.scad](source/vevor_packout_single_drawer_organizer_left_half_v01.scad)
- Right-half export wrapper: [source/vevor_packout_single_drawer_organizer_right_half_v01.scad](source/vevor_packout_single_drawer_organizer_right_half_v01.scad)
- Fit-strip export wrapper: [source/vevor_packout_single_drawer_organizer_fit_test_strip_v01.scad](source/vevor_packout_single_drawer_organizer_fit_test_strip_v01.scad)
- Printable STLs in [stl/](stl/)
- Export helper script: [scripts/export.ps1](scripts/export.ps1)

## Reviewed Default Layout

The shipped default layout is a realistic one-drawer core, not a claim that the original blow-mold case contents fit unchanged.

Default stored pieces:

- 15 metric deep sockets
- 11 SAE deep sockets
- 10 prioritized metric shallow sockets
- 6 prioritized SAE shallow sockets
- 1 ratchet
- 3 extensions
- 1 universal joint
- 2 adapters

That is 48 stored pieces in one shallow drawer.

## Quick Start

1. If you want the ready-to-print parts, use the STL files in [stl/](stl/).
2. If you want to verify fit first, print `vevor_packout_single_drawer_organizer_fit_test_strip_v01.stl`.
3. If you want to customize the design, open [source/vevor_packout_single_drawer_organizer_v01.scad](source/vevor_packout_single_drawer_organizer_v01.scad) in OpenSCAD and update the drawer measurements, tolerance, and socket table.

## Key Parameters

Required top-level parameters in the main source:

- `drawer_inner_width_mm`
- `drawer_inner_depth_mm`
- `drawer_inner_height_mm`
- `tray_clearance_mm`
- `wall_thickness_mm`
- `floor_thickness_mm`
- `global_fit_tolerance_mm`
- `corner_radius_mm`
- `split_into_two_prints`
- `shallow_socket_vertical_mode`

Useful tuning parameters beyond the required list:

- `metric_shallow_priority_indices`
- `sae_shallow_priority_indices`
- `metric_shallow_vertical_row_count`
- `sae_shallow_vertical_row_count`

## Dimensions

- Reviewed tray envelope: `412.8 x 248.958 x 24.0 mm`
- Typical split-print workflow: print `left_half()` and `right_half()` flat on the tray floor
- Supports: none

## Print Recommendations

PLA:

- `0.20 mm` layer height
- `4` walls
- `5` top and bottom layers
- `12 to 15%` gyroid infill
- `0.4 mm` nozzle
- `55 to 60 C` bed

PETG:

- `0.20 mm` layer height
- `4` walls
- `4 to 5` top and bottom layers
- `12 to 15%` gyroid infill
- `0.4 mm` nozzle
- `70 to 80 C` bed

## Fit And Export Notes

- Measurement and tolerance workflow: [docs/measure-and-fit.md](docs/measure-and-fit.md)
- OpenSCAD export workflow: [docs/exporting.md](docs/exporting.md)
- Trademark note: [NOTICE.md](NOTICE.md)

## License

This package does not include a final public license selection yet. Before publishing, choose one of the options described in [LICENSE-CHOICE-NEEDED.md](LICENSE-CHOICE-NEEDED.md).
