// Water monitor riser V10. Dimensions in mm.
h=25;           // vertical skirt height
gap=0.4;        // fit allowance per side
skin=2;         // top and sloped faces, measured normal to surface
lip=2.4;        // mating walls
base=3;         // floor
recess=0.5;     // floor above lower rim
wire=6;         // cable slot width
pilot=2.6;      // M3 tapping pilot
$fn=48;

// Derived dimensions
inset=lip+gap;
trayH=h-recess-0.5;
module block(x,y,z,d){
    translate([-x,-y,z]) cube([2*x,2*y,d]);
}
module flare(a,b,inset){
    x=60+a-inset;
    y=40+a-inset;
    translate([0,0,a]) linear_extrude(b-a,scale=[1+(b-a)/x,1+(b-a)/y])
        square([2*x,2*y],center=true);
}
// Local +X points outward, Z is the height from the start of the lip.
module stations(){
    for(a=[0:90:270], s=[-1,1])
        rotate([0,0,a]) translate([a%180==0?90:70,s*(a%180==0?42:60),0])
            children();
}
module bore(d){
    translate([0,0,h/2]) rotate([0,90,0]) cylinder(d=d,h=24,center=true);
}
// Both slots run from the open edges to a common round opening.
module slot(){
    translate([0,-70,h/2]) {
        rotate([90,0,0]) cylinder(d=wire,h=24,center=true);
        translate([-wire/2,-12,0]) cube([wire,24,h]);
    }
}
module lid(skin=skin){
    difference(){
        union(){
            difference(){
                flare(0,30,0);
                flare(skin,31,skin*sqrt(2));
            }
            translate([0,0,30]){
                difference(){
                    union(){
                        block(90,70,0,h);
                        block(89.7,69.7,-0.2,0.4);
                    }
                    block(90-lip,70-lip,-1,h+2);
                }
            }
        }
        for(a=[0:90:270],s=[-7,7])
            rotate([0,0,a]) translate([a%180==0?75:55,s,15])
                rotate([0,-45,0]) cylinder(d=2,h=10,center=true);
        translate([0,0,30]){
            stations() bore(3.6);
            slot();
        }
    }
}
module cover(){
    difference(){
        union(){
            difference(){
                block(90-inset,70-inset,0,trayH);
                block(90-inset-lip,70-inset-lip,base,trayH);
            }
            // Full-height 8 mm tapping pads anchored to the floor.
            stations() translate([-inset-8,-6,0]) cube([8,12,trayH]);
        }
        translate([0,0,-recess]){
            stations() bore(pilot);
            slot();
        }
    }
}
module installed(){
    translate([0,0,h+30-recess]) rotate([0,180,0]) lid();
}
