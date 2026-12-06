// =====================================================================
// Grok desk ORB  -  2-part PLA shell
// Raspberry Pi 4B (+ small heatsinks) + Elecrow 2.8" round 480x480
// HDMI display, model DLH04828B (circular CNC aluminum housing).
// Dimensions from Elecrow 2.8-Size_DLH04828B.pdf and the user manual.
// Units mm.  Assembly frame: X right, Y toward the BACK, Z up.
// Body = ellipsoid 124 (X) x 124 (Z) x 152 (Y), cut flat at the
// face (round 92 mm face), the back (USB window) and the bottom (foot).
// Split at Y=0 (widest point) -> both halves print with no supports.
//
//   part = "front" | "back" | "cover" | "assembly" | "exploded" | "hw"
//        | "fit_front" | "fit_back" | "fit_cover"
// =====================================================================
part = "none";
hi  = (part=="front" || part=="back" || part=="cover");
$fn = hi ? 120 : 64;

// ---------------- body ----------------
A      = 62;        // X/Z semi-axis (outer)  -> 124 mm wide
C      = 76;        // Y semi-axis (outer)
wall   = 2.2;
Ai     = A - wall;
Ci     = C - wall;
face_r = 46;                                   // 92 mm flat face
y_f    = -C*sqrt(1 - pow(face_r/A,2));         // face plane  (~ -50.9)
back_r = 41;
y_bf   = C*sqrt(1 - pow(back_r/A,2));          // back flat   (~ +57.0)
z_foot = -50;                                  // flat foot
split  = 12;

// ---------------- screen (Elecrow DLH04828B drawing) ----------------
// Housing is a CIRCLE, not a square: Ø89.50 x 10.00 mm (the 89.50 x 89.50
// x 10.00 outline in the shop listing is the bounding box). Rear step
// Ø82.17 x 7.50 mm; front flange is the remaining 2.50 mm at Ø89.50.
// Visible opening R36.56 (shield VA), active area R35.56 / 70.13 mm spec.
case_d   = 89.50;  case_t  = 10.00;
rear_d   = 82.17;  rear_t  = 7.50;
flange_t = case_t - rear_t;                    // 2.50
aa_d     = 70.13;
shield_d = 2*36.56;                            // 73.12
bezel_t  = 3.0;                                // lip in front of the flange
win_d    = 73.8;                               // just outside the shield VA
pocket_d = case_d + 0.80;                      // 0.40 mm radial clearance
pocket_t = case_t + 0.40;
ring_r   = 51;                                 // thickened ring around the pocket
glass_y  = y_f + bezel_t;                      // housing front (glass side)
// 4x Ø4.00 (M4) holes on a 58 x 58 mm square, on the back face
hole_span = 58.00;
hole_d    = 4.00;

// Ports sit on the rim, facing +X (toward the Pi 4 HDMI / USB-C),
// into an internal well — the outer shell has no side opening.
// Drawing (port-bay close-up): USB-C cutout 9.00 x 3.22, Mini-HDMI
// 11.42 x 3.34 (8.70 at the narrow top of the trapezoid). Openings
// start 5.11 / 5.02 mm from the front face. Pinhole brightness key
// between them. Back-view chord of the bay: 47.99 wide, 7.15 sagitta.
port_from_front = 5.11;
usb_c_w  = 9.00;   usb_c_h  = 3.22;
hdmi_w   = 11.42;  hdmi_h   = 3.34;
// Centers in Z, pair roughly centered on the X axis. USB-C toward +Z,
// Mini-HDMI toward -Z, ~10 mm gap (matches the 10.30 drawing pitch).
usb_c_z  =  10.8;
hdmi_z   =  -9.6;
// Port bay is a 47.99 mm chord with 7.15 mm sagitta, so the port
// faces sit 7.15 mm inside the Ø89.50 outline.
port_recess = 7.15;
port_face_x = case_d/2 - port_recess;          // 37.60
// ChenYang CY-CN-017-UP (90 deg Mini HDMI male FPC): plug is standard
// Mini HDMI; a ~20 x 16 mm PCB sits just outside the port face with
// the FFC ZIF on the back (about 6 mm along the insertion axis).
// Orient the long side of the PCB toward +Y (into the cavity).
ffc_pcb_x = 6.0;
ffc_pcb_y = 16.0;
ffc_pcb_z = 20.0;
// Right-angle USB-C plug (SUNGUY-style): elbow must stay under ~10 mm
// past the port face (well depth is 11.9 mm). Modeled keep-out is 8.5 mm
// along +X, then the cable turns +Y.
usbc_rad  = 8.5;                               // along +X from the port face
usbc_arm  = 16.0;                              // along +Y

// ---------------- Raspberry Pi 4B (official drawing) ----------------
pi_l = 85; pi_w = 56; pi_t = 1.5;
usb_over = 2.5;                                 // USB/ETH overhang past PCB
z_pcb    = -22;                                 // PCB underside
standoff = 4;
y_pi0    = y_bf - 0.8 - usb_over - pi_l;       // SD end of the PCB (~ -32.8)
x_port   = 28;                                  // port edge (USB-C/HDMI) at +X
// board coords (bx along length from SD end, by from port edge) -> body
function pi_xy(bx,by) = [x_port - by, y_pi0 + bx];
pi_holes = [[3.5,3.5],[61.5,3.5],[3.5,52.5],[61.5,52.5]];
tray_t   = 2.4;
z_tray   = z_pcb - standoff;                    // tray top
tray_w   = 66;
tray_y0  = y_pi0 - 1.5;

// ---------------- joint ----------------
lip_h    = 7;
lip_t    = 1.8;
lip_clr  = 0.10;
bump_h   = 0.7;

// ---------------- USB window / snap-in cover ----------------
// Window cut matches usb_window(): X -30.5..30.5, Z (z_pcb-1)..+19.5
win_x0   = -30.5;
win_w    = 61;
win_z0   = z_pcb - 1.0;                   // -23.0
win_h    = 19.5;                           // to -3.5
cov_clr  = 0.20;                           // per-side clearance
// Catch notches on the inside top and bottom window edges, centered in X
catch_w  = 12;
catch_dz = 1.0;                            // into the wall (Z)
catch_dy = 1.0;                            // into the wall from the inner face (Y)
// DUNGZDUZ CGS-M3 / CHS-M3, Amazon B0CNVZ27YH. Listing dimensions
// 18 x 8 x 48 mm (Amazon.com, Amazon.ca, eBay UK: 0.71 x 0.31 x 1.89 in).
// 18 mm = body width, 8 mm = thickness, 48 mm = overall length incl. USB-A.
mic_w    = 18;
mic_h    = 8;
mic_l    = 48;
mic_clr  = 1.0;                            // clearance around the body
// Pi 4 official mechanical drawing (RP-008343-DS-1): USB 2.0 stacked-pair
// centre is 9 mm from the USB-C/HDMI edge; stack height 16.0 mm. Individual
// upper/lower openings are not on that drawing. Lower-port centre is 3.56 mm
// above the PCB (1.0 mm housing floor + half of a 5.12 mm USB-A opening).
// Chosen port: bottom-right as seen from the back (USB 2.0, lower). USB 2.0
// is required — the listing is USB 2.0, and reviews report it fails in USB 3.
usb2_by  = 9;
usb2_x   = x_port - usb2_by;               // 19
usb_lo   = 3.56;                           // mm above PCB top; not official
mic_z    = z_pcb + pi_t + usb_lo;

// =====================================================================
module ell(a,c) scale([a,c,a]) sphere(1);
module slab_y(y0,y1) translate([-200,y0,-200]) cube([400,y1-y0,400]);
module above_z(z)    translate([-200,-200,z]) cube([400,400,400]);

module outer_body() intersection(){ ell(A,C); slab_y(y_f,y_bf); above_z(z_foot); }
module cavity()     intersection(){ ell(Ai,Ci); slab_y(y_f+wall, y_bf-wall); above_z(z_foot+wall); }
module shell()      difference(){ outer_body(); cavity(); }

// teardrop peg along Z (assembly), point toward -Y (= "up" in the back print)
module tdrop(d,h) linear_extrude(h) hull(){ circle(d=d,$fn=24); translate([0,-d/2*1.41,0]) circle(d=0.1); }

// ============================ FRONT ==================================
module front_part(){
  union(){
  difference(){
    union(){
      intersection(){ shell(); slab_y(y_f, split); }
      front_pads();
      // thick ring / solid around the screen pocket, clipped to the outer body
      intersection(){
        translate([0,y_f,0]) rotate([-90,0,0]) cylinder(r=ring_r, h=bezel_t+pocket_t+0.4);
        ell(A,C);
      }
    }
    // window, 45 deg chamfer on the outside
    translate([0,y_f-1,0]) rotate([-90,0,0]) cylinder(d=win_d, h=10);
    translate([0,y_f-0.01,0]) rotate([-90,0,0]) cylinder(d1=win_d+2.4, d2=win_d, h=1.2);
    // cylindrical pocket for the Ø89.50 x 10.00 housing (clears the
    // 4 M4 hole bosses on the back rim as well)
    translate([0,glass_y,0]) rotate([-90,0,0]) cylinder(d=pocket_d, h=20);
    // internal cable well at +X (outer wall stays closed)
    port_well();
    // snap detents (45 deg grooves) for the back part's lip bumps
    for (a=[90,210,330]) detent(a);
    // fingernail notches at 90 and 270, cut inward from the pocket
    // wall (not outward — the wall is only ~2–3 mm at the face). Start
    // a few mm behind the face, where the ellipsoid is thicker.
    for (a=[90,270]) rotate([0,-a,0])
      translate([pocket_d/2-3.2, glass_y+3.0, -4]) cube([3.5, 8, 8]);
  }
  retain_tabs();
  }
}
// 3 snap tabs behind the housing (leave +X open for the internal well).
// 1.2 mm overlap on the rear rim, 0.9 mm thick, 45 deg lead-in on the
// inside so the 85 g puck can be pushed in from the cavity.
module retain_tabs(){
  // Ledge behind the Ø89.50 rear rim, 1.2 mm radial overlap, 0.15 mm
  // of Y-play. 45 deg underside so the front print (face on the bed)
  // has no collapsing overhang.
  for (a=[90,180,270]) rotate([0,-a,0]) {
    hull(){
      translate([case_d/2-1.2, glass_y+case_t+1.35, -5])
        cube([1.2, 0.3, 10]);                         // tip, 1.2 mm behind the back
      translate([pocket_d/2-0.2, glass_y+case_t+0.15, -5])
        cube([2.0, 1.5, 10]);                         // root on the pocket wall
    }
  }
}
// Internal well at the +X port bay. Clipped to the inner ellipsoid
// so the outer wall stays fully closed — no hole on the right side.
// Low-profile 90-deg / FPC plugs sit in here and the cables turn
// +Y into the main cavity toward the Pi.
module port_well(){
  intersection(){
    translate([port_face_x-1, glass_y+1.0, -26])
      cube([30, split - (glass_y+1.0) + 2, 52]);
    // 1.5 mm minimum outer skin — a little thinner than the
    // 2.2 mm wall, only in this well, so a 9–10 mm USB-C elbow fits.
    ell(A-1.5, C-1.5);
  }
}
module detent(a) {
  rotate([0,-a,0]) translate([rin_at(split-lip_h/2)-0.3, split-lip_h/2, 0])
    rotate([0,90,0]) linear_extrude(1.1, scale=[1,0.01]) square([13, 2.8], center=true);
}
// radius of the inner wall in the XZ plane at a given y
function rin_at(y)  = Ai*sqrt(1-pow(y/Ci,2));
function lip_r_at(y)= rin_at(y) - lip_clr;
lip_ro = rin_at(split) - lip_clr;

// ============================ BACK ===================================
module back_part(){
  difference(){
    union(){
      intersection(){ shell(); slab_y(split, y_bf); }
      lip();
      tray();
      ribs();
      standoffs();
    }
    usb_window();
    catch_notches();
    cable_slot();
    top_vents();
    floor_vents();
  }
}
module lip(){
  difference(){
    union(){
      intersection(){
        translate([0,split+0.5,0]) rotate([90,0,0]) difference(){
          cylinder(r=lip_ro, h=lip_h+0.5); translate([0,0,-1]) cylinder(r=lip_ro-lip_t, h=lip_h+3); }
        above_z(z_foot+wall+0.3);
      }
      for (a=[90,210,330]) lip_bump(a);
      // root: ties the lip into the back shell
      intersection(){
        difference(){ ell(Ai+0.5, Ci+0.5); translate([0,split-1,0]) rotate([-90,0,0]) cylinder(r=lip_ro-lip_t, h=10); }
        slab_y(split, split+3);
        above_z(z_foot+wall-0.1);
      }
    }
    // relief slots so the lip can flex at the bumps
    for (a=[90,210,330]) for (s=[-1,1]) rotate([0,-(a+s*9),0])
      translate([lip_ro-6, split-lip_h-1, -0.6]) cube([8, lip_h-1.5, 1.2]);
  }
}
// 45-deg ridge on the lip outer face, circumferential width 12 mm
module lip_bump(a){
  rotate([0,-a,0]) translate([lip_ro-0.05, split-lip_h/2, 0])
    rotate([0,90,0]) linear_extrude(bump_h, scale=[1,0.01]) square([12, 2.0], center=true);
}
// Pi carrier.  Back part: two short T-rails (+floor ribs) with pins at the two
// USB-end holes.  Front part: two floor ribs whose tops are pads under the two
// SD-end holes (no pins there, so the halves slide together).
rail_x  = [x_port-3.5, x_port-52.5];          // = +24.5 / -24.5
rail_y0 = y_pi0 + 61.5 - 7;                    // back rails start 7 mm before the back holes
module tray(){
  intersection(){
    union(){
      for (x=rail_x) translate([x-4, rail_y0, z_tray-tray_t]) cube([8, y_bf-rail_y0, tray_t]);
      translate([-tray_w/2, y_pi0+61.5-3, z_tray-tray_t]) cube([tray_w, 6, tray_t]);
    }
    ell(Ai+0.5, Ci+0.5);
  }
}
module ribs(){
  for (x=rail_x) intersection(){
    translate([x-1.1, rail_y0, z_foot]) cube([2.2, y_bf-rail_y0, z_tray-z_foot]);
    ell(Ai+0.5, Ci+0.5);
  }
}
module standoffs(){
  for (h=[pi_holes[1], pi_holes[3]]) let(p=pi_xy(h[0],h[1])) translate([p[0],p[1],z_tray-0.1]){
    tdrop(5.0, standoff+0.1);
    cylinder(d=2.35, h=standoff+0.1+pi_t+1.6, $fn=20);   // locating pin through the Pi hole
    translate([0,0,standoff+pi_t+1.6]) cylinder(d1=2.35,d2=1.6,h=0.5,$fn=20);
  }
}
// front-part ribs / pads under the SD-end holes
fr_y0 = y_f + bezel_t + case_t + 0.2;         // just behind the housing, overlaps the ring
fr_y1 = y_pi0 + 3.5 + 2.4;                      // a little past the hole
module front_pads(){
  for (h=[pi_holes[0], pi_holes[2]]) let(p=pi_xy(h[0],h[1])) intersection(){
    union(){
      translate([p[0]-1.1, fr_y0, z_foot]) cube([2.2, fr_y1-fr_y0, (z_pcb-2.1)-z_foot]);
      hull(){
        translate([p[0]-1.1, p[1]-9, z_pcb-2.2]) cube([2.2, 0.1, 0.1]);
        translate([p[0]-2.4, p[1]-3.5, z_pcb-2.2]) cube([4.8, fr_y1-(p[1]-3.5), 2.1]);
      }
      // ramp so the Pi slides onto the pads
    }
    ell(Ai+0.5, Ci+0.5);
  }
}
module usb_window(){
  // USB-A x4 + Ethernet end: Pi4 block is ~ 53 wide x 16 tall above PCB
  translate([-30.5, y_bf-12, z_pcb-1.0]) cube([61, 20, 19.5]);
  // notch below the window on the -X side (spare cable path)
  translate([-30.5, y_bf-12, z_pcb-7]) cube([8, 20, 7]);
}
module cable_slot(){
  // USB-C power lead exits low at the back, slot open to the desk (lay the cable in)
  translate([20, y_bf-14, z_foot-1]) cube([5.5, 20, 6]);
}
module top_vents(){
  for (x=[-24:8:24]) intersection(){
    translate([x-1.5, 12, 0]) cube([3, 30, 80]);
    above_z(30);
  }
}
module floor_vents(){
  for (x=[-28:7:28]) if (abs(abs(x)-20)>3) translate([x-1.5, 8, z_foot-1]) cube([3, 38, wall+2]);
}

// Catch ledges on the inside top and bottom of the USB window.
// The cover's snap hooks click into these. Centered in X so they stay
// clear of the mic cutout (right) and the screen-cable notch (left).
module catch_notches(){
  ny  = y_bf - wall;
  zw0 = win_z0;
  zw1 = win_z0 + win_h;
  translate([-catch_w/2, ny-0.2, zw0-catch_dz])
    cube([catch_w, catch_dy+0.2, catch_dz+0.25]);
  translate([-catch_w/2, ny-0.2, zw1-0.25])
    cube([catch_w, catch_dy+0.2, catch_dz+0.25]);
}

// Snap-in cover: fills the main USB window, flush with the flat back.
// Leaves the screen-cable notch below on -X uncovered. Plate is 0.8 mm
// because the Pi USB/ETH block ends at y_bf-0.8.
module cover_part(){
  difference(){
    union(){
      // Flush plate, 0.6 mm thick, 0.2 mm clear of the USB/ETH block
      // which ends at y_bf-0.8.
      translate([win_x0+cov_clr, y_bf-0.6, win_z0+cov_clr])
        cube([win_w-2*cov_clr, 0.6, win_h-2*cov_clr]);
      // Stiffener bars in the top and bottom margins (clear of the USB block)
      translate([win_x0+cov_clr, y_bf-2.0, win_z0+cov_clr])
        cube([win_w-2*cov_clr, 1.6, 2.1]);          // bottom, z to -20.7
      translate([win_x0+cov_clr, y_bf-2.0, -4.3])
        cube([win_w-2*cov_clr, 1.6, (win_z0+win_h-cov_clr)+4.3]);  // top, z -4.3..-3.7
      cover_clip(1);
      cover_clip(-1);
    }
    // mic cutout, 1 mm clearance around the 18 x 8 mm body
    translate([usb2_x-(mic_w/2+mic_clr), y_bf-4, mic_z-(mic_h/2+mic_clr)])
      cube([mic_w+2*mic_clr, 8, mic_h+2*mic_clr]);
  }
}
module cover_clip(sgn){
  // sgn +1 = top hook (+Z), -1 = bottom. 45-deg hook, prints with no supports.
  // Top beam stays at z >= -4.3 (USB/ETH block top is z = -4.5).
  beam_w = 8;
  hook_h = 0.75;
  y_in   = y_bf - wall - 0.2;              // just inside, in the notch
  y_out  = y_bf - 0.4;                     // overlaps the plate / stiffener
  z_e    = (sgn>0) ? win_z0+win_h-cov_clr : win_z0+cov_clr;
  z0     = (sgn>0) ? -4.3 : z_e;
  z1     = (sgn>0) ? z_e  : z_e+1.0;
  translate([-beam_w/2, y_in, z0]) cube([beam_w, y_out-y_in, z1-z0]);
  // 45-degree hook in the notch
  hull(){
    zh0 = min(z_e, z_e+sgn*hook_h);
    translate([-beam_w/2, y_in, zh0]) cube([beam_w, 0.35, hook_h]);
    translate([-beam_w/2, y_in+hook_h, z_e-0.05]) cube([beam_w, 0.2, 0.1]);
  }
}

module hw_mic(){
  // DUNGZDUZ body plugged into the lower USB 2.0 port; 12 mm of the
  // 48 mm length sits in the receptacle, the rest sticks out the back.
  insert = 12;
  color([0.12,0.12,0.14])
    translate([usb2_x-mic_w/2, (y_bf-0.8)-insert, mic_z-mic_h/2])
      cube([mic_w, mic_l, mic_h]);
}

// ======================= hardware (for fit checks) ====================
module hw_screen(){
  // CNC aluminum housing (modeled as the Ø89.50 x 10.00 bounding cylinder)
  color([0.18,0.18,0.19]) translate([0,glass_y,0]) rotate([-90,0,0])
    cylinder(d=case_d, h=case_t);
  color([0.10,0.22,0.48]) translate([0,glass_y-0.01,0]) rotate([-90,0,0])
    cylinder(d=aa_d, h=0.05);
  // M4 holes on the back, 58 mm square, drawn entirely inside the housing
  color([0.05,0.05,0.05]) for (sx=[-1,1], sz=[-1,1])
    translate([sx*hole_span/2, glass_y+case_t-1.5, sz*hole_span/2])
      rotate([-90,0,0]) cylinder(d=hole_d, h=1.2, $fn=20);
  // Low-profile 90-deg connectors at the recessed port face, turning +Y
  color([0.15,0.15,0.15]) {
    // USB-C right-angle: short radial stub, then arm into the cavity
    translate([port_face_x, glass_y+port_from_front, usb_c_z-usb_c_w/2])
      cube([usbc_rad, usb_c_h+2, usb_c_w]);
    translate([port_face_x, glass_y+port_from_front, usb_c_z-usb_c_w/2])
      cube([4.0, usbc_arm, usb_c_w]);
    // ChenYang 90-deg Mini HDMI FPC: PCB in YZ, FFC toward +Y
    translate([port_face_x, glass_y+port_from_front, hdmi_z-ffc_pcb_z/2])
      cube([ffc_pcb_x, ffc_pcb_y, ffc_pcb_z]);
  }
}
// No separate controller board — electronics are inside the housing.
module hw_board(){}
module hw_pi(){
  translate([0,0,z_pcb]){
    color([0.1,0.5,0.2]) translate([x_port-pi_w, y_pi0, 0]) cube([pi_w, pi_l, pi_t]);
    // USB/ETH block (back end)
    color([0.75,0.75,0.78]) translate([x_port-pi_w+1.5, y_pi0+pi_l-21+usb_over, pi_t]) cube([53, 21, 16]);
    // heatsinks (SoC, RAM, USB ctrl), 10 mm tall
    color([0.8,0.8,0.85]) translate([x_port-38, y_pi0+22, pi_t]) cube([15,15,10]);
    color([0.8,0.8,0.85]) translate([x_port-26, y_pi0+40, pi_t]) cube([10,15,10]);
    // GPIO header
    color([0.1,0.1,0.1]) translate([x_port-pi_w+1, y_pi0+7, pi_t]) cube([5.1, 51, 8.5]);
    // USB-C + 2x micro-HDMI plugs heading +X (22 mm)
    color([0.15,0.15,0.15]) for (bx=[11.2,26,39.5]) translate([x_port-2, y_pi0+bx-5, pi_t-1]) cube([22, 10, 7]);
    // micro-SD card sticking out of the SD end (underside)
    color([0.3,0.3,0.3]) translate([x_port-pi_w+22, y_pi0-2.5, -1.5]) cube([11, 15, 1.5]);
    // underside parts keep-out (2 mm)
    color([0.2,0.4,0.2]) translate([x_port-pi_w+6, y_pi0+6, -2]) cube([pi_w-12, pi_l-30, 2]);
  }
}
module hw(){ hw_screen(); hw_board(); hw_pi(); }

// ======================= print orientation ===========================
module front_print() rotate([90,0,0]) translate([0,-y_f,0]) front_part();          // face on bed
module back_print()  translate([0,0,0]) rotate([-90,0,0]) translate([0,-y_bf,0]) back_part(); // back on bed
module cover_print() rotate([-90,0,0]) translate([0,-y_bf,0]) cover_part();        // outer face on bed

if      (part=="front") front_print();
else if (part=="back")  back_print();
else if (part=="cover") cover_print();
else if (part=="hw")    hw();
else if (part=="fit_front") intersection(){ front_part(); hw(); }
else if (part=="fit_back")  intersection(){ back_part();  hw(); }
else if (part=="fit_cover") intersection(){ cover_part(); hw(); }
else if (part=="exploded"){
  color([0.92,0.92,0.90]) translate([0,-45,0]) front_part();
  translate([0,-45,0]) hw_screen();
  color([0.80,0.82,0.85]) translate([0,45,0]) back_part();
  color([0.55,0.58,0.62]) translate([0,45,0]) cover_part();
  translate([0,45,0]) hw_pi();
  translate([0,45,0]) hw_mic();
}
else if (part=="assembly") {
  color([0.92,0.92,0.90]) front_part();
  color([0.80,0.82,0.85]) back_part();
  color([0.55,0.58,0.62]) cover_part();
  hw();
  hw_mic();
}
