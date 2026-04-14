param(
    [switch]$SkipPreview
)

$ErrorActionPreference = "Stop"

$repo_root = Split-Path -Parent $PSScriptRoot
$source_dir = Join-Path $repo_root "source"
$stl_dir = Join-Path $repo_root "stl"
$preview_dir = Join-Path $repo_root "preview"

$openscad = Get-Command openscad -ErrorAction Stop

$left_source = Join-Path $source_dir "vevor_packout_single_drawer_organizer_left_half_v01.scad"
$right_source = Join-Path $source_dir "vevor_packout_single_drawer_organizer_right_half_v01.scad"
$fit_source = Join-Path $source_dir "vevor_packout_single_drawer_organizer_fit_test_strip_v01.scad"
$main_source = Join-Path $source_dir "vevor_packout_single_drawer_organizer_v01.scad"

$left_stl = Join-Path $stl_dir "vevor_packout_single_drawer_organizer_v01_left_half.stl"
$right_stl = Join-Path $stl_dir "vevor_packout_single_drawer_organizer_v01_right_half.stl"
$fit_stl = Join-Path $stl_dir "vevor_packout_single_drawer_organizer_fit_test_strip_v01.stl"
$preview_png = Join-Path $preview_dir "vevor_packout_single_drawer_organizer_v01_preview_iso.png"

New-Item -ItemType Directory -Force -Path $stl_dir, $preview_dir | Out-Null

& $openscad.Path -o $left_stl $left_source
& $openscad.Path -o $right_stl $right_source
& $openscad.Path -o $fit_stl $fit_source

if (-not $SkipPreview) {
    & $openscad.Path `
        --hardwarnings `
        -o $preview_png `
        --imgsize 1600,1200 `
        --autocenter `
        --viewall `
        --camera=500,-500,420,60,0,25,1400 `
        $main_source
}
