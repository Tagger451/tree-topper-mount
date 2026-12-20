// Tree Topper Mount v17 - self-locking snap tabs, solid pocket walls, sticks snap into the top piece
// -----------------------------------------------------------
// STICKS (print 3, lying on their SIDE): zip-tie them to the tree's
//   stiff center pole, standing up around the floppy tip.
// TOP PIECE (print 1, upright): push each stick up into a pocket in its
//   base until it CLICKS. A flexible tab on the stick snaps into a small
//   window in the side of the top piece.
// RELEASE: press the tab in through the window and pull the stick down.
//
//        __         <- core (inside the star's cone)
//       /  \
//     _/____\_      <- collar (cone mouth rests here)
//      |[#]  |      <- short hub: 3 deep pockets (they run up inside the
//                      collar and core), each with a snap window [#]
//       |   |
//       |   |       <- 3 sticks, zip-tied to the pole
//
// Bambu P2S / Bambu Studio: PLA or PETG (tab is sized for PLA: ~0.9% strain),
// 0.20 mm Standard, 4 walls, 25% gyroid, no supports.
// -----------------------------------------------------------

/* [What to export] */
part = "top"; // [top, sticks, assembly]

/* [Core (inside the star's cone)] */
core_base_d = 40;
cone_taper = 0.15;
core_len = 85;
collar_h = 5;
collar_lip = 3;
rib_count = 6;
rib_r = 0.7;

/* [Tree tip and cord] */
bore_d = 18;
cord_slot_w = 6.5;

/* [Sticks] */
stick_len = 140;
stick_w = 12;      // tangential width
stick_t = 6;       // radial thickness
stick_round = 1.2;
// How deep the stick tops go into the top piece (mm). The pockets run up
// inside the collar and the bottom of the core, so the hub stays short.
pocket_depth = 38;
// Height of the plain section below the collar (mm)
hub_height = 20;
// Gap around the stick in the pocket (mm, each side)
pocket_gap = 0.25;
slots = 4;
slot_len = 5.5;    // along the stick
slot_wid = 2.5;    // across the stick

// Solid wall between the pockets and the tree-tip hole (mm). Keeps the
// pockets from breaking into the hole and leaving thin fins.
pocket_inner_wall = 1.6;

/* [Snap tab] */
// Print the sticks as a mirror image. true = matches the v15 top piece
// (windows on the -Y side of each pocket). Still prints with the tab on the bed.
stick_mirror = true;
// Tab length (longer = softer)
tab_len = 18;
// Tab thickness (thinner = softer)
tab_t = 2.0;
// Gap cut around the tab (mm)
tab_gap = 1.0;
// Solid rail along the top edge of the tab, as printed (mm). The tab itself
// runs down to the print bed, so nothing is printed over thin air.
rail_w = 4;
// Height of the hook's catch above the bottom of the top piece (mm)
hook_catch_z = 14;
// How far the hook sticks out (mm)
hook_h = 1.8;
// Hook width (mm)
hook_w = 6;
// Hook length along the stick: ramp + flat (mm)
hook_ramp = 3;
hook_flat = 1.5;
// Undercut on the hook's catch face (deg): pulling on the stick draws the
// hook deeper into the window instead of pushing it out
hook_undercut = 12;
// Play in the snap window (mm)
win_gap = 0.3;

$fn = 120;

// ---------- derived ----------
bore_r   = bore_d / 2;
core_r0  = core_base_d / 2;
core_r1  = (core_base_d - cone_taper * core_len) / 2;
collar_r = core_r0 + collar_lip;
pk_w     = stick_w + 2 * pocket_gap;
pk_t     = stick_t + 2 * pocket_gap;
pk_in    = bore_r + pocket_inner_wall;
hub_r    = pk_in + pk_t + 3;               // 3 mm outer wall over the pocket
hub_h    = hub_height;
chamfer_h = max(collar_r - hub_r, 0);
z_collar = hub_h + chamfer_h;
z_core   = z_collar + collar_h;
stick_angles = [90, 210, 330];

hook_catch = pocket_depth - hook_catch_z;       // catch face, measured from stick top
hook_top = hook_catch - hook_flat - hook_ramp;
// The hook sits at the bed side of the stick, so the window is off-centre.
// Which side depends on the stick's handedness (stick_mirror).
win_y    = stick_mirror ? hook_w / 2 - stick_w / 2 : stick_w / 2 - hook_w / 2;
win_z0   = hook_catch_z - win_gap - (hook_h + 3) * tan(hook_undercut); // lowest point of the window
win_top  = hook_catch_z + hook_flat + hook_ramp + win_gap;  // window top on the hub
win_h    = win_top - win_z0;

assert(core_r1 - bore_r >= 3, "Core wall too thin at top");
assert(stick_t - tab_t >= hook_h, "Not enough room behind the tab to flex");
assert(hook_w <= stick_w - rail_w - tab_gap - 1, "Hook wider than the tab");
assert(hook_top - 1 + tab_len <= pocket_depth - 1, "Tab root must be inside the pocket");
assert(hook_top - 1 - tab_gap >= 3, "Hook too close to the stick top");
assert(win_z0 + win_h <= hub_h - 0.5, "Snap window runs into the chamfer");
// wall between pocket and core surface where the pocket ends
pocket_wall = (core_base_d - cone_taper * max(pocket_depth - z_core, 0)) / 2 - (pk_in + pk_t);
assert(pocket_wall >= 2, str("Pocket breaks through the core: wall ", pocket_wall));
echo(str("Wall at the top of the pockets: ", pocket_wall, " mm"));
echo(str("Top piece height: ", z_core + core_len, " mm (hub ", hub_h, " mm)"));

// ---------- top piece ----------
module top_piece() {
    difference() {
        union() {
            cylinder(h = hub_h + 0.01, r = hub_r);
            translate([0, 0, hub_h]) cylinder(h = chamfer_h + 0.01, r1 = hub_r, r2 = collar_r);
            translate([0, 0, z_collar]) cylinder(h = collar_h, r = collar_r);
            translate([0, 0, z_core]) cylinder(h = core_len, r1 = core_r0, r2 = core_r1);
            for (i = [0 : rib_count - 1])
                rotate([0, 0, i * 360 / rib_count])
                    hull() {
                        translate([core_r0 - 0.3, 0, z_core]) cylinder(h = 0.01, r = rib_r, $fn = 24);
                        translate([core_r1 - 0.3, 0, z_core + core_len - 4]) cylinder(h = 0.01, r = rib_r * 0.5, $fn = 24);
                    }
        }
        translate([0, 0, -1]) cylinder(h = z_core + core_len + 2, r = bore_r);
        for (a = stick_angles) rotate([0, 0, a]) {
            // pocket + lead-in funnel
            translate([pk_in, -pk_w / 2, -1]) cube([pk_t, pk_w, pocket_depth + 1]);
            hull() {
                translate([pk_in, -pk_w / 2, 2.5]) cube([pk_t, pk_w, 0.01]);
                translate([pk_in - 1.5, -pk_w / 2 - 1.5, -0.01]) cube([pk_t + 3, pk_w + 3, 0.01]);
            }
            // snap window through the outer wall
            // its bottom face slopes down and outward to match the hook's
            // undercut, so a pull on the stick drives the hook outward
            hull() {
                r_in = pk_in + pk_t;          // pocket's outer wall
                translate([pk_in + 1, win_y - (hook_w + 2 * win_gap) / 2, hook_catch_z - win_gap])
                    cube([r_in - pk_in - 1, hook_w + 2 * win_gap, win_top - (hook_catch_z - win_gap)]);
                translate([hub_r + 1, win_y - (hook_w + 2 * win_gap) / 2,
                           hook_catch_z - win_gap - (hub_r + 1 - r_in) * tan(hook_undercut)])
                    cube([0.01, hook_w + 2 * win_gap,
                          win_top - (hook_catch_z - win_gap) + (hub_r + 1 - r_in) * tan(hook_undercut)]);
            }
        }
        rotate([0, 0, 270]) translate([0, -cord_slot_w / 2, -1])
            cube([collar_r + 2, cord_slot_w, z_core + core_len + 2]);
    }
}

// ---------- stick ----------
// Stick coordinates: x = along the stick (x = 0 is the TOP end),
// y = radial (y = 0 inner face, y = stick_t outer face), z = across (width).
// Printed as-is: lying on its side, so layers run along the stick.
module stick() {
    r = stick_round;
    // As printed (lying on its side), z is up. The tab runs from the bed
    // (z = 0) up to tz1, with one solid rail above it. Everything the tab
    // needs is built up from the bed, so there are no overhangs.
    tz1 = stick_w - rail_w - tab_gap;
    // The tab's root is BELOW the hook (toward the pocket mouth) and its free
    // end points up, carrying the hook. Pulling the stick down then puts the
    // tab in tension, which pulls the hook deeper into the window: it locks.
    // The root is still inside the pocket, so the stick is solid where it
    // leaves the pocket.
    tx0 = hook_top - 1;      tx1 = tx0 + tab_len;               // free end at tx0, root at tx1
    difference() {
        union() {
            hull()
                for (x = [r, stick_len - r], y = [r, stick_t - r], z = [r, stick_w - r])
                    translate([x, y, z]) sphere(r = r, $fn = 20);
            // hook on the outer face, sitting on the bed: ramp leads in,
            // square catch face holds
            translate([0, stick_t - 0.4, 0])
                linear_extrude(height = hook_w)
                    polygon([[hook_top, 0], [hook_top + hook_ramp, hook_h + 0.4],
                             [hook_catch + (hook_h + 0.4) * tan(hook_undercut), hook_h + 0.4],
                             [hook_catch, 0]]);
        }
        // slit between the tab and the rail (the rail bridges over it)
        translate([tx0, -1, tz1]) cube([tx1 - tx0, stick_t + 2, tab_gap]);
        // slit across the free (upper) end of the tab
        translate([tx0 - tab_gap, -1, -1]) cube([tab_gap, stick_t + 2, tz1 + tab_gap + 1]);
        // hollow behind the tab so it can flex inward (open to the bed)
        translate([tx0 - 0.01, -1, -1]) cube([tx1 - tx0, stick_t - tab_t + 1, tz1 + 1]);
        // zip tie slots, below the top piece
        for (k = [0 : slots - 1]) {
            x = pocket_depth + 6 + k * ((stick_len - pocket_depth - 18) / max(slots - 1, 1));
            translate([x, -1, stick_w / 2 - slot_wid / 2]) cube([slot_len, stick_t + 2, slot_wid]);
        }
    }
}

// The stick as it is printed: optionally mirrored left-to-right (across its
// thickness), which swaps the side the hook ends up on in the pocket. The
// tab still sits on the bed. Centred on z = stick_w / 2 for placement.
module stick_printed() {
    translate([0, 0, -stick_w / 2])
        if (stick_mirror) translate([0, stick_t, 0]) mirror([0, 1, 0]) stick();
        else stick();
}

module sticks_plate() {
    for (i = [0 : 2]) translate([0, i * (stick_t + hook_h + 8) + hook_h, stick_w / 2]) stick_printed();
}

// stick placed in its pocket at angle 0 (x -> down, y -> radial, z -> tangential)
module stick_in_place() {
    // Where the PRINTED stick ends up, hook facing out. For the normal stick
    // that is a true rotation (y -> radial X, z -> -Y, length -> down).
    // The mirrored stick is mirror([0,1,0]) of stick(); turned hook-out, that
    // is the same as a rotation of mirror([0,0,1]) of stick(), which is the
    // matrix below (y -> X, z -> +Y, length -> down).
    if (stick_mirror)
        translate([pk_in + pocket_gap, -stick_w / 2, pocket_depth])
            multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) stick();
    else
        translate([pk_in + pocket_gap, stick_w / 2, pocket_depth])
            multmatrix([[0, 1, 0, 0], [0, 0, -1, 0], [-1, 0, 0, 0], [0, 0, 0, 1]]) stick();
}

if (part == "top") top_piece();
else if (part == "sticks") sticks_plate();
else if (part == "assembly") {
    top_piece();
    for (a = stick_angles) rotate([0, 0, a]) color("orange") stick_in_place();
}
