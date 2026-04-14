# Exporting

## Manual OpenSCAD Export

Run these from the repository root.

Left tray half:

```powershell
openscad -o stl/vevor_packout_single_drawer_organizer_v01_left_half.stl source/vevor_packout_single_drawer_organizer_left_half_v01.scad
```

Right tray half:

```powershell
openscad -o stl/vevor_packout_single_drawer_organizer_v01_right_half.stl source/vevor_packout_single_drawer_organizer_right_half_v01.scad
```

Fit strip:

```powershell
openscad -o stl/vevor_packout_single_drawer_organizer_fit_test_strip_v01.stl source/vevor_packout_single_drawer_organizer_fit_test_strip_v01.scad
```

Preview image:

```powershell
openscad --hardwarnings -o preview/vevor_packout_single_drawer_organizer_v01_preview_iso.png --imgsize 1600,1200 --autocenter --viewall --camera=500,-500,420,60,0,25,1400 source/vevor_packout_single_drawer_organizer_v01.scad
```

## PowerShell Helper

The included helper script regenerates both STL halves, the fit strip, and the preview:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\export.ps1
```
