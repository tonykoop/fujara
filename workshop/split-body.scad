// Fujara G2 split-body study. Export in mm. Dry fit, before undercut and tone holes.
// Joint plane Z=0. Head x=0. Nominal finished foot (add trim allowance in stock).
part="all"; // [all,upper,lower,plug,cap,feed]
sample=false; // true crops both tubes to 4.25 in for a head inspection model
spread=0.45; // inches
$fn=96;
side=1.875; bore=1.25; L=sample?4.25:69.1250000; feedL=sample?4.25:28.960000; jet=0.5;
module tube(len,diam) {rotate([0,90,0]) cylinder(h=len,d=diam);}
module half(top) {
 difference(){
  translate([0,-side/2,top?0:-side/2]) cube([L,side,side/2]);
  translate([-.01,0,0]) tube(L+.02,bore);
  if(top){
   translate([1.725,-jet/2,0]) cube([.4,jet,side]);
   translate([.25,-jet/2,side/2-.020]) cube([1.48,jet,.03]);
  }
 }
}
module cap() {
 difference(){
  translate([0,-.625,0])cube([1.725,1.25,.625]);
  translate([.375,-jet/2,-.01])cube([.75,jet,.26]);
  translate([.75,0,.2])cylinder(h=.5,d=.375);
 }
}
module feed() { difference(){tube(feedL,1.125);translate([-.01,0,0])tube(feedL+.02,0.625);} }
scale(25.4) {
 if(part=="all"||part=="upper") color("BurlyWood") translate([0,0,spread])half(true);
 if(part=="all"||part=="lower") color("Sienna") translate([0,0,-spread])half(false);
 if(part=="all"||part=="plug") color("Wheat") tube(1.725,bore);
 if(part=="all"||part=="cap") color("Peru") translate([0,0,side/2+.020+2*spread])cap();
 if(part=="all"||part=="feed") color("Teal") translate([.75,-side/2-0.5625-.25-spread,0])feed();
}
