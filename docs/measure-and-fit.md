# Measure And Fit Workflow

Measure these with calipers before trusting the final STL:

1. Drawer inner width at the floor, not just at the lip.
2. Drawer usable depth from the front inside face to the first rear interference.
3. Drawer usable height from the floor to the lowest obstruction above the tallest socket position.
4. Every socket's actual outside diameter at the widest body section.
5. Every socket's overall length.
6. Ratchet overall length, head width, and max thickness.
7. Extension bar lengths and the largest diameter at each collar.
8. Universal joint and adapter maximum envelope sizes.
9. Any corner radii, slide intrusions, or molded ribs inside the drawer that steal tray space.

Update these top-level parameters after measuring:

- `drawer_inner_width_mm`
- `drawer_inner_depth_mm`
- `drawer_inner_height_mm`
- `tray_clearance_mm`
- `global_fit_tolerance_mm`
- `metric_shallow_priority_indices`
- `sae_shallow_priority_indices`

Update the socket table as well:

- each socket row's measured OD
- each socket row's measured length
- any storage mode adjustments needed for your set

## Tolerance Tuning

Start with `global_fit_tolerance_mm = 0.45`.

- If the fit strip is too tight, increase by `0.10 mm`.
- If sockets rattle more than you like, reduce by `0.05 mm`.
- If only a few sockets are off, leave the global value alone and edit those rows' measured ODs or lengths directly.

## Layout Switching

- Hybrid layout: keep `shallow_socket_vertical_mode = true`
- Horizontal-only fallback: set `shallow_socket_vertical_mode = false`
- Split tray exports: keep `split_into_two_prints = true`
- Oversized single-piece export: set `split_into_two_prints = false`

In the reviewed default layout, vertical shallow storage is what makes the 48-piece one-drawer core practical. Horizontal-only mode is mainly a deep-socket-and-accessory fallback for tighter height limits.
