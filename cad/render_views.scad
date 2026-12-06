include <orb.scad>
view = "assembly";
module F() translate([0,y_f,0]) rotate([-90,0,0]) import("stl/orb-front.stl");
module B() translate([0,y_bf,0]) rotate([90,0,0]) import("stl/orb-back.stl");
module C() translate([0,y_bf,0]) rotate([90,0,0]) import("stl/orb-cover.stl");
if (view=="assembly")      { color([0.93,0.93,0.91]) F(); color([0.80,0.83,0.87]) B(); color([0.50,0.54,0.58]) C(); hw_screen(); hw_pi(); hw_mic(); }
else if (view=="cut")      { color([0.93,0.93,0.91]) import("/tmp/cut_front.stl"); color([0.80,0.83,0.87]) import("/tmp/cut_back.stl"); hw(); }
else if (view=="exploded") { color([0.93,0.93,0.91]) translate([0,-75,0]) F(); translate([0,-75,0]){hw_screen(); hw_board();}
                             color([0.80,0.83,0.87]) translate([0,55,0]) B(); color([0.50,0.54,0.58]) translate([0,55,0]) C(); translate([0,55,0]){hw_pi(); hw_mic();} }
else if (view=="fitF") intersection(){ F(); hw(); }
else if (view=="fitB") intersection(){ B(); hw(); }
k = -1;
module hwk(){
  if (k==0) hw_screen();
  if (k==1) hw_board();
  if (k>=2) translate([0,0,z_pcb]) {
    if (k==2) translate([x_port-pi_w, y_pi0, 0]) cube([pi_w, pi_l, pi_t]);
    if (k==3) translate([x_port-pi_w+1.5, y_pi0+pi_l-21+usb_over, pi_t]) cube([53, 21, 16]);
    if (k==4) { translate([x_port-38, y_pi0+22, pi_t]) cube([15,15,10]); translate([x_port-26, y_pi0+40, pi_t]) cube([10,15,10]); translate([x_port-pi_w+1, y_pi0+7, pi_t]) cube([5.1, 51, 8.5]); }
    if (k==5) for (bx=[11.2,26,39.5]) translate([x_port-2, y_pi0+bx-5, pi_t-1]) cube([22, 10, 7]);
    if (k==6) { translate([x_port-pi_w+22, y_pi0-2.5, -1.5]) cube([11, 15, 1.5]); translate([x_port-pi_w+6, y_pi0+6, -2]) cube([pi_w-12, pi_l-30, 2]); }
  }
}
if (view=="fk") intersection(){ union(){F();B();} hwk(); }
if (view=="fkB") intersection(){ B(); hwk(); }
if (view=="fkF") intersection(){ F(); hwk(); }
if (view=="FB") intersection(){ F(); B(); }

else if (view=="cover")  { color([0.50,0.54,0.58]) C(); }
else if (view=="backcov"){ color([0.93,0.93,0.91]) F(); color([0.80,0.83,0.87]) B(); color([0.50,0.54,0.58]) C(); hw_pi(); hw_mic(); }
else if (view=="fitC")   intersection(){ C(); hw(); }

else if (view=="right")  { color([0.93,0.93,0.91]) F(); color([0.80,0.83,0.87]) B(); color([0.50,0.54,0.58]) C(); hw_screen(); hw_pi(); hw_mic(); }
