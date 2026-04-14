// vevor_packout_single_drawer_organizer_v01
// Parametric organizer for one Milwaukee PACKOUT 4-drawer shallow drawer.
// Units: millimeters

$fn = 48;

// Required top-level editable parameters
drawer_inner_width_mm = 414.0;
drawer_inner_depth_mm = 317.5;
drawer_inner_height_mm = 58.4;
tray_clearance_mm = 0.6;
wall_thickness_mm = 2.2;
floor_thickness_mm = 2.4;
global_fit_tolerance_mm = 0.45;
corner_radius_mm = 8.0;
split_into_two_prints = true;
shallow_socket_vertical_mode = true;

// Render control
render_mode = split_into_two_prints ? "pair_preview" : "full";

// General tuning
label_depth_mm = 0.55;
label_size_mm = 3.8;
label_font = "Liberation Sans:style=Bold";
section_gap_mm = 2.2;
item_gap_mm = 2.0;
thumb_notch_diameter_mm = 12.0;
channel_relief_depth_mm = 1.2;
tray_height_mm = min(drawer_inner_height_mm - 2 * tray_clearance_mm, 24.0);
max_half_depth_mm = 252.0;

// Priority subsets for the shallow sockets that can realistically fit in one drawer.
// Defaults keep all deep sockets plus the most footprint-efficient shallow sizes.
metric_shallow_priority_indices = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
sae_shallow_priority_indices = [0, 1, 2, 3, 4, 5];
metric_shallow_vertical_row_count = 5;
sae_shallow_vertical_row_count = 6;
accessory_strip_width_mm = 40.0;

// Accessory starter dimensions
ratchet_length_mm = 258.0;
ratchet_width_mm = 28.0;
ratchet_pocket_depth_mm = 14.5;
extension_3_length_mm = 82.0;
extension_5_length_mm = 132.0;
extension_10_length_mm = 258.0;
extension_width_mm = 18.0;
extension_pocket_depth_mm = 11.5;
universal_joint_size_mm = [34.0, 28.0];
adapter_pocket_size_mm = [24.0, 24.0];
adapter_pocket_depth_mm = 14.0;

// Table field indexes
socket_label_i = 0;
socket_group_i = 1;
socket_nominal_i = 2;
socket_od_i = 3;
socket_length_i = 4;
socket_storage_i = 5;
socket_pocket_diameter_i = 6;
socket_pocket_length_i = 7;

function socket_row(
    label,
    group,
    nominal_size,
    measured_od_mm,
    measured_length_mm,
    storage_mode
) = [
    label,
    group,
    nominal_size,
    measured_od_mm,
    measured_length_mm,
    storage_mode,
    measured_od_mm + global_fit_tolerance_mm * 2 + 0.3,
    measured_length_mm + global_fit_tolerance_mm * 2 + 0.6
];

function list_sum(values, i = 0) =
    i >= len(values) ? 0 : values[i] + list_sum(values, i + 1);

function rows_from_columns(items, row_count) =
    row_count <= 0 || len(items) == 0
        ? []
        : [
            for (r = [0:row_count - 1])
                [for (i = [r:row_count:len(items) - 1]) items[i]]
          ];

function selected_rows(items, selected_indices) =
    [for (idx = selected_indices) if (idx >= 0 && idx < len(items)) items[idx]];

function row_total_channel_length_mm(row) =
    len(row) == 0
        ? 0
        : list_sum([for (socket = row) socket[socket_pocket_length_i]]) + item_gap_mm * (len(row) - 1);

function row_total_pocket_width_mm(row) =
    len(row) == 0
        ? 0
        : list_sum([for (socket = row) socket[socket_pocket_diameter_i]]) + item_gap_mm * (len(row) - 1);

function row_max_diameter_mm(row) =
    len(row) == 0 ? 0 : max([for (socket = row) socket[socket_pocket_diameter_i]]);

function row_channel_pitch_mm(row) =
    len(row) == 0
        ? 0
        : max(15.5, row_max_diameter_mm(row) * 0.57 + wall_thickness_mm * 0.6);

function row_vertical_pitch_mm(row) =
    len(row) == 0
        ? 0
        : max(20.0, row_max_diameter_mm(row) * 0.72 + wall_thickness_mm * 0.45);

function row_horizontal_item_offset_mm(row, item_index) =
    item_index <= 0
        ? 0
        : list_sum([for (i = [0:item_index - 1]) row[i][socket_pocket_length_i]]) + item_gap_mm * item_index;

function row_vertical_item_offset_mm(row, item_index) =
    item_index <= 0
        ? 0
        : list_sum([for (i = [0:item_index - 1]) row[i][socket_pocket_diameter_i]]) + item_gap_mm * item_index;

function row_group_height_mm(rows, mode = "horizontal") =
    len(rows) == 0
        ? 0
        : list_sum([
            for (row = rows)
                mode == "horizontal" ? row_channel_pitch_mm(row) : row_vertical_pitch_mm(row)
          ]) + section_gap_mm * (len(rows) - 1);

function row_prefix_offset_mm(rows, row_index, mode = "horizontal") =
    row_index <= 0
        ? 0
        : list_sum([
            for (i = [0:row_index - 1])
                mode == "horizontal" ? row_channel_pitch_mm(rows[i]) : row_vertical_pitch_mm(rows[i])
          ]) + section_gap_mm * row_index;

function max_socket_length_mm(rows) =
    len(rows) == 0 ? 0 : max([for (socket = rows) socket[socket_length_i]]);

function actual_storage_mode(socket_row_value) =
    socket_row_value[socket_storage_i] == "horizontal"
        ? "horizontal"
        : vertical_shallow_allowed ? "vertical" : "horizontal";

function pocket_depth_mm(socket_row_value) =
    actual_storage_mode(socket_row_value) == "vertical"
        ? min(
            tray_height_mm - floor_thickness_mm - 0.8,
            max(10.0, socket_row_value[socket_length_i] * 0.38)
          )
        : min(
            tray_height_mm - floor_thickness_mm - 0.8,
            max(7.0, socket_row_value[socket_pocket_diameter_i] * 0.52)
          );

function socket_label_value(socket_row_value) = socket_row_value[socket_label_i];
function socket_pocket_diameter_mm(socket_row_value) = socket_row_value[socket_pocket_diameter_i];
function socket_pocket_length_mm(socket_row_value) = socket_row_value[socket_pocket_length_i];

// Socket data table fields:
// label, group, nominal_size, measured_od_mm, measured_length_mm,
// storage_mode, pocket_diameter_mm, pocket_length_mm
metric_labels = [
    "10mm", "11mm", "12mm", "13mm", "14mm",
    "15mm", "16mm", "17mm", "18mm", "19mm",
    "20mm", "21mm", "22mm", "23mm", "24mm"
];

metric_shallow_od_mm = [
    18.2, 19.6, 20.8, 22.4, 23.6,
    24.8, 26.2, 27.5, 28.8, 30.4,
    31.8, 33.4, 34.8, 36.2, 37.6
];

metric_shallow_length_mm = [
    38.0, 38.5, 39.0, 39.5, 40.0,
    40.5, 41.0, 42.0, 42.5, 43.5,
    44.0, 45.0, 46.0, 47.0, 48.0
];

metric_deep_od_mm = [
    19.6, 21.0, 22.2, 23.8, 25.2,
    26.8, 28.2, 29.8, 31.2, 32.8,
    34.4, 36.0, 37.6, 39.2, 40.8
];

metric_deep_length_mm = [
    78.0, 78.5, 79.0, 79.5, 80.0,
    81.0, 82.0, 83.0, 84.0, 85.0,
    86.0, 87.0, 88.0, 89.0, 90.0
];

sae_labels = [
    "3/8", "7/16", "1/2", "9/16", "5/8",
    "11/16", "3/4", "13/16", "7/8", "15/16", "1"
];

sae_shallow_od_mm = [
    20.0, 21.6, 22.8, 24.6, 26.2,
    27.8, 29.4, 31.0, 33.4, 35.0, 36.8
];

sae_shallow_length_mm = [
    39.0, 39.5, 40.0, 41.0, 42.0,
    43.0, 44.0, 45.0, 46.0, 47.0, 48.0
];

sae_deep_od_mm = [
    21.2, 22.8, 24.0, 25.8, 27.4,
    29.0, 30.6, 32.2, 34.8, 36.4, 38.2
];

sae_deep_length_mm = [
    79.0, 80.0, 81.0, 82.0, 83.0,
    84.0, 85.0, 86.0, 87.0, 88.0, 89.0
];

metric_shallow_rows = [
    for (i = [0:len(metric_labels) - 1])
        socket_row(
            metric_labels[i],
            "metric_shallow",
            metric_labels[i],
            metric_shallow_od_mm[i],
            metric_shallow_length_mm[i],
            "vertical_if_height_allows"
        )
];

metric_deep_rows = [
    for (i = [0:len(metric_labels) - 1])
        socket_row(
            metric_labels[i],
            "metric_deep",
            metric_labels[i],
            metric_deep_od_mm[i],
            metric_deep_length_mm[i],
            "horizontal"
        )
];

sae_shallow_rows = [
    for (i = [0:len(sae_labels) - 1])
        socket_row(
            str(sae_labels[i], "\""),
            "sae_shallow",
            str(sae_labels[i], "\""),
            sae_shallow_od_mm[i],
            sae_shallow_length_mm[i],
            "horizontal"
        )
];

sae_deep_rows = [
    for (i = [0:len(sae_labels) - 1])
        socket_row(
            str(sae_labels[i], "\""),
            "sae_deep",
            str(sae_labels[i], "\""),
            sae_deep_od_mm[i],
            sae_deep_length_mm[i],
            "horizontal"
        )
];

socket_data = concat(metric_deep_rows, sae_deep_rows, metric_shallow_rows, sae_shallow_rows);

metric_shallow_priority_rows = selected_rows(metric_shallow_rows, metric_shallow_priority_indices);
sae_shallow_priority_rows = selected_rows(sae_shallow_rows, sae_shallow_priority_indices);
priority_shallow_rows = concat(metric_shallow_priority_rows, sae_shallow_priority_rows);
vertical_shallow_allowed =
    shallow_socket_vertical_mode &&
    len(priority_shallow_rows) > 0 &&
    drawer_inner_height_mm - 2 * tray_clearance_mm >= max_socket_length_mm(priority_shallow_rows) + floor_thickness_mm + 1.5;

metric_shallow_vertical = vertical_shallow_allowed ? metric_shallow_priority_rows : [];
sae_shallow_vertical = vertical_shallow_allowed ? sae_shallow_priority_rows : [];
enabled_shallow_socket_count = len(metric_shallow_vertical) + len(sae_shallow_vertical);
omitted_shallow_socket_count = len(metric_shallow_rows) + len(sae_shallow_rows) - enabled_shallow_socket_count;
enabled_socket_count = len(metric_deep_rows) + len(sae_deep_rows) + enabled_shallow_socket_count;

metric_deep_layout_rows = rows_from_columns(metric_deep_rows, 5);
sae_deep_layout_rows = rows_from_columns(sae_deep_rows, 3);
metric_vertical_rows =
    len(metric_shallow_vertical) == 0
        ? []
        : rows_from_columns(metric_shallow_vertical, min(metric_shallow_vertical_row_count, len(metric_shallow_vertical)));
sae_vertical_rows =
    len(sae_shallow_vertical) == 0
        ? []
        : rows_from_columns(sae_shallow_vertical, min(sae_shallow_vertical_row_count, len(sae_shallow_vertical)));

usable_width_mm = drawer_inner_width_mm - 2 * tray_clearance_mm;
metric_vertical_block_width_mm =
    len(metric_vertical_rows) == 0
        ? 0
        : max([for (row = metric_vertical_rows) row_total_pocket_width_mm(row)]) + wall_thickness_mm * 1.2;
sae_vertical_block_width_mm =
    len(sae_vertical_rows) == 0
        ? 0
        : max([for (row = sae_vertical_rows) row_total_pocket_width_mm(row)]) + wall_thickness_mm * 1.2;
metric_deep_row_width_mm = max([for (row = metric_deep_layout_rows) row_total_channel_length_mm(row)]);
accessory_stack_height_mm = universal_joint_size_mm[1] + adapter_pocket_size_mm[1] * 2 + item_gap_mm * 2;
side_cluster_width_mm =
    accessory_strip_width_mm +
    (metric_vertical_block_width_mm > 0 ? section_gap_mm + metric_vertical_block_width_mm : 0) +
    (sae_vertical_block_width_mm > 0 ? section_gap_mm + sae_vertical_block_width_mm : 0);
reduced_deep_zone_width_mm = usable_width_mm - 2 * wall_thickness_mm - side_cluster_width_mm - section_gap_mm;

metric_deep_zone_height_mm = row_group_height_mm(metric_deep_layout_rows, "horizontal");
metric_vertical_block_height_mm = row_group_height_mm(metric_vertical_rows, "vertical");
sae_vertical_block_height_mm = row_group_height_mm(sae_vertical_rows, "vertical");
reduced_zone_height_mm = max(metric_deep_zone_height_mm, metric_vertical_block_height_mm, sae_vertical_block_height_mm, accessory_stack_height_mm);
sae_deep_zone_height_mm = row_group_height_mm(sae_deep_layout_rows, "horizontal");
accessory_band_height_mm = 36.0;

requested_tray_depth_mm =
    2 * wall_thickness_mm +
    accessory_band_height_mm +
    reduced_zone_height_mm +
    (sae_deep_zone_height_mm > 0 ? section_gap_mm + sae_deep_zone_height_mm : 0);

tray_outer_width_mm = usable_width_mm;
tray_outer_depth_mm = min(
    drawer_inner_depth_mm - 2 * tray_clearance_mm,
    split_into_two_prints ? max_half_depth_mm : drawer_inner_depth_mm - 2 * tray_clearance_mm,
    requested_tray_depth_mm
);

inner_width_mm = tray_outer_width_mm - 2 * wall_thickness_mm;

module rounded_rect_2d(size = [10, 10], r = 2, center = false) {
    actual_radius = min(r, min(size[0], size[1]) / 2 - 0.01);
    translate(center ? [-size[0] / 2, -size[1] / 2] : [0, 0])
        offset(r = actual_radius)
            offset(delta = -actual_radius)
                square(size);
}

module rounded_box(size = [10, 10, 10], r = 2, center = false) {
    translate(center ? [-size[0] / 2, -size[1] / 2, -size[2] / 2] : [0, 0, 0])
        linear_extrude(height = size[2])
            rounded_rect_2d([size[0], size[1]], r = min(r, size[2] / 2));
}

module label_text(text_value, x, y, angle = 0, size = label_size_mm) {
    translate([x, y, tray_height_mm - label_depth_mm + 0.01])
        rotate([0, 0, angle])
            linear_extrude(height = label_depth_mm)
                text(text_value, size = size, font = label_font, halign = "center", valign = "center");
}

module horizontal_socket_channel(channel_length_mm, channel_diameter_mm, channel_depth_mm) {
    difference() {
        rounded_box(
            [channel_length_mm, channel_diameter_mm, channel_depth_mm + 0.2],
            r = min(channel_diameter_mm / 2 - 0.2, 3.6)
        );

        translate([channel_length_mm * 0.14, channel_diameter_mm / 2, channel_depth_mm - channel_relief_depth_mm])
            cylinder(h = channel_relief_depth_mm + 0.4, d = thumb_notch_diameter_mm);

        translate([channel_length_mm * 0.86, channel_diameter_mm / 2, channel_depth_mm - channel_relief_depth_mm])
            cylinder(h = channel_relief_depth_mm + 0.4, d = thumb_notch_diameter_mm);
    }
}

module vertical_socket_pocket(pocket_diameter_mm, pocket_depth_mm) {
    union() {
        cylinder(h = pocket_depth_mm + 0.2, d = pocket_diameter_mm);

        translate([0, -pocket_diameter_mm * 0.36, pocket_depth_mm * 0.45])
            rotate([90, 0, 0])
                cylinder(h = pocket_diameter_mm * 0.75, d = pocket_diameter_mm * 0.36, center = true);
    }
}

module ratchet_channel(channel_length_mm, channel_width_mm, channel_depth_mm) {
    rounded_box([channel_length_mm, channel_width_mm, channel_depth_mm + 0.2], r = 4.0);
}

module extension_channel(channel_length_mm, channel_width_mm, channel_depth_mm) {
    rounded_box([channel_length_mm, channel_width_mm, channel_depth_mm + 0.2], r = min(3.0, channel_width_mm / 2 - 0.2));
}

module accessory_pocket(size = [20, 20], pocket_depth_mm = adapter_pocket_depth_mm) {
    rounded_box([size[0], size[1], pocket_depth_mm + 0.2], r = min(4.0, min(size[0], size[1]) / 2 - 0.2));
}

module place_horizontal_group(rows, origin_x, origin_y, zone_width_mm, align = "alternating") {
    for (row_index = [0:len(rows) - 1]) {
        row = rows[row_index];
        row_width_mm = row_total_channel_length_mm(row);
        row_y = origin_y + row_prefix_offset_mm(rows, row_index, "horizontal");
        row_x =
            align == "left"
                ? origin_x
                : align == "right"
                    ? origin_x + max(0, zone_width_mm - row_width_mm)
                    : row_index % 2 == 0
                        ? origin_x
                        : origin_x + max(0, zone_width_mm - row_width_mm);

        for (item_index = [0:len(row) - 1]) {
            socket = row[item_index];
            socket_x = row_x + row_horizontal_item_offset_mm(row, item_index);
            socket_y = row_y;
            channel_length_mm = socket_pocket_length_mm(socket);
            channel_diameter_mm = socket_pocket_diameter_mm(socket);
            channel_depth_mm = pocket_depth_mm(socket);

            translate([socket_x, socket_y, floor_thickness_mm])
                horizontal_socket_channel(channel_length_mm, channel_diameter_mm, channel_depth_mm);

            label_position_x = socket_x + channel_length_mm / 2;
            label_position_y = socket_y + channel_diameter_mm / 2;
            label_angle = channel_length_mm > 60 ? 0 : 90;
            label_size_local = len(socket_label_value(socket)) > 4 ? 3.3 : 3.6;
            label_text(socket_label_value(socket), label_position_x, label_position_y, angle = label_angle, size = label_size_local);
        }
    }
}

module place_vertical_group(rows, origin_x, origin_y, zone_width_mm) {
    for (row_index = [0:len(rows) - 1]) {
        row = rows[row_index];
        row_y = origin_y + row_prefix_offset_mm(rows, row_index, "vertical");
        row_width_mm = row_total_pocket_width_mm(row);
        row_x = origin_x + max(0, (zone_width_mm - row_width_mm) / 2);

        for (item_index = [0:len(row) - 1]) {
            socket = row[item_index];
            pocket_x = row_x + row_vertical_item_offset_mm(row, item_index) + socket_pocket_diameter_mm(socket) / 2;
            pocket_y = row_y + socket_pocket_diameter_mm(socket) / 2;

            translate([pocket_x, pocket_y, floor_thickness_mm])
                vertical_socket_pocket(socket_pocket_diameter_mm(socket), pocket_depth_mm(socket));

            label_text(
                socket_label_value(socket),
                pocket_x,
                pocket_y,
                angle = 90,
                size = len(socket_label_value(socket)) > 4 ? 3.1 : 3.3
            );
        }
    }
}

module organizer_negative_space() {
    front_row_y = wall_thickness_mm;
    second_row_y = wall_thickness_mm + 17.0;

    // Front accessory band
    translate([wall_thickness_mm, front_row_y, floor_thickness_mm])
        ratchet_channel(ratchet_length_mm, ratchet_width_mm, ratchet_pocket_depth_mm);
    translate([wall_thickness_mm + ratchet_length_mm + item_gap_mm, front_row_y + 3.0, floor_thickness_mm])
        extension_channel(extension_5_length_mm, extension_width_mm, extension_pocket_depth_mm);

    label_text("ratchet", wall_thickness_mm + ratchet_length_mm / 2, front_row_y + ratchet_width_mm / 2, size = 4.0);
    label_text("5 in ext", wall_thickness_mm + ratchet_length_mm + item_gap_mm + extension_5_length_mm / 2, front_row_y + extension_width_mm / 2 + 3.0, size = 3.5);

    translate([wall_thickness_mm, second_row_y, floor_thickness_mm])
        extension_channel(extension_10_length_mm, extension_width_mm, extension_pocket_depth_mm);
    translate([wall_thickness_mm + extension_10_length_mm + item_gap_mm, second_row_y + 3.0, floor_thickness_mm])
        extension_channel(extension_3_length_mm, extension_width_mm, extension_pocket_depth_mm);

    label_text("10 in ext", wall_thickness_mm + extension_10_length_mm / 2, second_row_y + extension_width_mm / 2, size = 3.6);
    label_text("3 in ext", wall_thickness_mm + extension_10_length_mm + item_gap_mm + extension_3_length_mm / 2, second_row_y + extension_width_mm / 2 + 3.0, size = 3.3);

    // Main socket field
    main_origin_y = wall_thickness_mm + accessory_band_height_mm;
    reduced_origin_x = wall_thickness_mm;
    reduced_zone_width = reduced_deep_zone_width_mm;
    side_cluster_origin_x = wall_thickness_mm + reduced_deep_zone_width_mm + section_gap_mm;
    metric_vertical_origin_x = side_cluster_origin_x;
    sae_vertical_origin_x = metric_vertical_origin_x + (len(metric_vertical_rows) > 0 ? metric_vertical_block_width_mm + section_gap_mm : 0);
    accessory_strip_origin_x = wall_thickness_mm + inner_width_mm - accessory_strip_width_mm;
    accessory_origin_y = main_origin_y + max(0, (reduced_zone_height_mm - accessory_stack_height_mm) / 2);

    place_horizontal_group(metric_deep_layout_rows, reduced_origin_x, main_origin_y, reduced_zone_width, align = "alternating");

    if (len(metric_vertical_rows) > 0)
        place_vertical_group(
            metric_vertical_rows,
            metric_vertical_origin_x,
            main_origin_y + max(0, (reduced_zone_height_mm - metric_vertical_block_height_mm) / 2),
            metric_vertical_block_width_mm
        );

    if (len(sae_vertical_rows) > 0)
        place_vertical_group(
            sae_vertical_rows,
            sae_vertical_origin_x,
            main_origin_y + max(0, (reduced_zone_height_mm - sae_vertical_block_height_mm) / 2),
            sae_vertical_block_width_mm
        );

    // Dead-space accessory strip inside the main band.
    universal_origin_x = accessory_strip_origin_x + (accessory_strip_width_mm - universal_joint_size_mm[0]) / 2;
    adapter_origin_x = accessory_strip_origin_x + (accessory_strip_width_mm - adapter_pocket_size_mm[0]) / 2;

    translate([universal_origin_x, accessory_origin_y, floor_thickness_mm])
        accessory_pocket(universal_joint_size_mm, adapter_pocket_depth_mm);
    translate([adapter_origin_x, accessory_origin_y + universal_joint_size_mm[1] + item_gap_mm, floor_thickness_mm])
        accessory_pocket(adapter_pocket_size_mm, adapter_pocket_depth_mm);
    translate([adapter_origin_x, accessory_origin_y + universal_joint_size_mm[1] + adapter_pocket_size_mm[1] + item_gap_mm * 2, floor_thickness_mm])
        accessory_pocket(adapter_pocket_size_mm, adapter_pocket_depth_mm);

    label_text("u-joint", accessory_strip_origin_x + accessory_strip_width_mm / 2, accessory_origin_y + universal_joint_size_mm[1] / 2, size = 3.0);
    label_text("adpt", accessory_strip_origin_x + accessory_strip_width_mm / 2, accessory_origin_y + universal_joint_size_mm[1] + item_gap_mm + adapter_pocket_size_mm[1] / 2, size = 3.0);
    label_text("adpt", accessory_strip_origin_x + accessory_strip_width_mm / 2, accessory_origin_y + universal_joint_size_mm[1] + adapter_pocket_size_mm[1] + item_gap_mm * 2 + adapter_pocket_size_mm[1] / 2, size = 3.0);

    sae_origin_y = main_origin_y + reduced_zone_height_mm + section_gap_mm;
    place_horizontal_group(sae_deep_layout_rows, reduced_origin_x, sae_origin_y, inner_width_mm, align = "alternating");

    // Group labels
    label_text("metric deep", reduced_origin_x + reduced_zone_width / 2, main_origin_y - 5.0, size = 5.0);
    if (len(metric_vertical_rows) > 0)
        label_text("metric shallow", metric_vertical_origin_x + metric_vertical_block_width_mm / 2, main_origin_y - 5.0, size = 4.2);
    if (len(sae_vertical_rows) > 0)
        label_text("SAE shallow", sae_vertical_origin_x + sae_vertical_block_width_mm / 2, main_origin_y - 5.0, size = 4.2);
    label_text("u-joint + adapters", accessory_strip_origin_x + accessory_strip_width_mm / 2, main_origin_y - 5.0, size = 3.3);
    label_text("SAE deep", reduced_origin_x + inner_width_mm / 2, sae_origin_y - 5.0, size = 4.8);
}

module tray_shell() {
    rounded_box([tray_outer_width_mm, tray_outer_depth_mm, tray_height_mm], r = corner_radius_mm);
}

module full_tray() {
    difference() {
        tray_shell();
        organizer_negative_space();
    }
}

module left_half() {
    intersection() {
        full_tray();
        translate([-1, -1, -1])
            cube([tray_outer_width_mm / 2 + 1, tray_outer_depth_mm + 2, tray_height_mm + 2]);
    }
}

module right_half() {
    intersection() {
        full_tray();
        translate([tray_outer_width_mm / 2, -1, -1])
            cube([tray_outer_width_mm / 2 + 1, tray_outer_depth_mm + 2, tray_height_mm + 2]);
    }
}

module fit_test_strip() {
    test_sockets = [
        metric_shallow_rows[0],
        metric_shallow_rows[7],
        metric_shallow_rows[14],
        metric_deep_rows[4],
        metric_deep_rows[11],
        sae_shallow_rows[3],
        sae_deep_rows[8]
    ];

    test_width_mm = 212;
    test_depth_mm = 72;
    test_height_mm = tray_height_mm;

    difference() {
        rounded_box([test_width_mm, test_depth_mm, test_height_mm], r = 6);

        for (i = [0:2]) {
            socket = test_sockets[i];
            x = 18 + i * 62;
            y = 18;

            translate([x, y, floor_thickness_mm])
                vertical_socket_pocket(socket_pocket_diameter_mm(socket), pocket_depth_mm(socket));
            label_text(socket_label_value(socket), x, y, angle = 90, size = 3.2);
        }

        for (i = [3:6]) {
            socket = test_sockets[i];
            x = 12 + (i - 3) * 50;
            y = 42;

            translate([x, y, floor_thickness_mm])
                horizontal_socket_channel(socket_pocket_length_mm(socket), socket_pocket_diameter_mm(socket), pocket_depth_mm(socket));
            label_text(socket_label_value(socket), x + socket_pocket_length_mm(socket) / 2, y + socket_pocket_diameter_mm(socket) / 2, size = 3.0);
        }
    }
}

module pair_preview() {
    translate([0, 0, 0]) left_half();
    translate([tray_outer_width_mm / 2 + 8, 0, 0]) right_half();
}

echo(str("Organizer width mm: ", tray_outer_width_mm));
echo(str("Organizer depth mm: ", tray_outer_depth_mm));
echo(str("Metric shallow enabled count: ", len(metric_shallow_vertical)));
echo(str("SAE shallow enabled count: ", len(sae_shallow_vertical)));
echo(str("Enabled socket count: ", enabled_socket_count));
echo(str("Omitted shallow socket count: ", omitted_shallow_socket_count));
echo(str("Socket rows in full data table: ", len(socket_data)));
echo(str("Metric deep row width mm: ", metric_deep_row_width_mm, " / band width mm: ", reduced_deep_zone_width_mm));
echo(str("Requested tray depth mm: ", requested_tray_depth_mm));
echo(str("Requested split depth fits <= ", max_half_depth_mm, " mm: ", tray_outer_depth_mm <= max_half_depth_mm));

if (render_mode == "full")
    full_tray();
else if (render_mode == "left")
    left_half();
else if (render_mode == "right")
    right_half();
else if (render_mode == "fit_test")
    fit_test_strip();
else
    pair_preview();
