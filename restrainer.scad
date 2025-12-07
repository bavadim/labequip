$fn = 64;                       // детализация окружностей

D_int   = 29;                   // внутренний диаметр туннеля
L_min   = 51;                   
L_max   = 83;                   // максимальная внутренняя длина
W_outer = 44;                   // наружная ширина по основанию
L_outer = 96;                   // наружная длина корпуса
H_outer = 51;                   // наружная высота
tikness = 3;


module body_outer(){ 
    hull(){
        translate([0, 0, H_outer/2])
            rotate([0,90,0])
                cylinder(h=L_outer, r=W_outer/2, center=true);
        translate([-L_outer/2, -W_outer/2, 0]) 
            cube([L_outer, W_outer, W_outer/2]);
    }
}
    
module body() {
    yz_scale_coff = (W_outer - 2*tikness)/W_outer;

    module body_hull() {
        difference() {
            body_outer();
            translate([0, 0,tikness])
                scale([2, yz_scale_coff, yz_scale_coff])
                    body_outer();
        }
    }
    
    module body_air() {
        difference() {
            body_hull();
            union() {
                for (i = [0 : 7]) {
                    translate([-i*2.5*tikness + L_outer/2 - 4*tikness, tikness*3, W_outer/2])
                        cube([tikness, W_outer*2, H_outer/2]);
                };
                for (i = [0 : 7]) {
                    translate([-i*2.5*tikness + L_outer/2 - 4*tikness, -2*W_outer-tikness*2, W_outer/2])
                        cube([tikness, W_outer*2, H_outer/2]);
                }
            }
        }
    }
    
    difference() {
        body_air();
        translate([0,0,-2])
            cube([L_max/2-tikness + 2, tikness, H_outer+2]);
    }
}

//intersection() {
//    translate([-L_outer/2 + 3*tikness, -W_outer/2, 0])
//        cube([tikness, W_outer, H_outer]);
//    body();
//}
body_outer();