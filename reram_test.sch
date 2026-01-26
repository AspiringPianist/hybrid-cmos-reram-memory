v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 230 -850 1030 -450 {flags=graph
y1=-0.18042437
y2=0.61522817
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=6.2782533e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node="v(vsl) - v(vsl_ground)
vbl
vwl
read"
color="7 12 4 13"
dataset=-1
unitx=1
logx=0
logy=0
x2=1.2295791e-07}
B 2 1290 -860 2090 -460 {flags=graph
y1=-0.040064706
y2=0.17362555
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=6.2782533e-08
x2=1.2295791e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
sweep=time
hilight_wave=-1
color="12 13"
node="i(vbl)
vout1"}
N 590 -220 640 -220 {lab=be}
N 790 -300 790 -270 {lab=0}
N 790 -270 810 -270 {lab=0}
N 340 -300 340 -250 {lab=vwl}
N 340 -300 560 -300 {lab=vwl}
N 560 -300 560 -260 {lab=vwl}
N 340 -190 340 -170 {lab=0}
N 740 -360 790 -360 {lab=vbl}
N 640 -360 680 -360 {lab=vbl}
N 640 -360 640 -290 {lab=vbl}
N 640 -290 640 -280 {lab=vbl}
N 680 -360 740 -360 {lab=vbl}
N 560 -220 560 -130 {lab=0}
N 480 -110 480 -90 {lab=vsl_ground}
N 480 -220 480 -170 {lab=vsl}
N 480 -220 530 -220 {lab=vsl}
N 610 -140 610 -120 {lab=0}
N 2080 -100 2080 -90 {lab=0}
N 2080 -180 2080 -160 {lab=vdd}
N 2080 -90 2080 -70 {lab=0}
N 1940 -180 2080 -180 {lab=vdd}
N 1940 -200 2040 -200 {lab=0}
N 1610 -60 1610 -40 {lab=0}
N 1550 -180 1640 -180 {lab=vin_p}
N 1480 -200 1640 -200 {lab=vin_n}
N 1940 -160 1970 -160 {lab=vout1}
N 1810 -400 1810 -380 {lab=vout1}
N 1810 -320 1810 -290 {lab=vin_n}
N 1950 -320 1950 -290 {lab=vin_n}
N 1950 -410 1950 -380 {lab=vout1}
N 1610 -160 1640 -160 {lab=vbias_n}
N 1610 -160 1610 -120 {lab=vbias_n}
N 1780 -120 1860 -120 {lab=0}
N 1920 -120 1970 -120 {lab=vout1}
N 1970 -160 1970 -120 {lab=vout1}
N 370 -10 410 -10 {lab=read}
N 370 -10 370 80 {lab=read}
N 370 80 410 80 {lab=read}
N 450 -60 450 -40 {lab=0}
N 450 110 450 130 {lab=#net1}
N 450 20 450 50 {lab=vsl_ground}
N 480 -90 600 -90 {lab=vsl_ground}
N 600 -90 600 30 {lab=vsl_ground}
N 450 30 600 30 {lab=vsl_ground}
N 180 60 180 90 {lab=0}
N 180 0 240 0 {lab=#net2}
N 450 -10 550 -10 {lab=vdd}
N 450 80 570 80 {lab=0}
N 300 0 370 0 {lab=read}
N 450 190 450 210 {lab=vin_n}
N 610 -220 610 -200 {lab=be}
N 1550 -100 1550 -80 {lab=0}
N 1550 -120 1550 -100 {lab=0}
N 600 10 610 10 {lab=vsl_ground}
N 670 10 710 10 {lab=0}
C {sky130_fd_pr/reram.sym} 640 -250 0 0 {name=R4 model=sky130_fd_pr_reram__reram_cell spiceprefix=X Tfilament_0=3.8e-9}
C {devices/vsource.sym} 340 -220 0 0 {name=vwl
value="PWL(0 0 9n 0 10n 3 20n 3 21n 0 24n 0 25n 1 40n 1 41n 0 44n 0 45n 3 65n 3 66n 0 69n 0 70n 1 85n 1 86n 0 89n 0 90n 3 100n 3 101n 0 104n 0 105n 1 120n 1 121n 0)"}
C {devices/vsource.sym} 790 -330 0 0 {name=vbl
value="PWL(0 0 29n 0 30n 0 30.5n 0.2 39.5n 0.2 40n 0 54n 0 55n 0 55.5n 3 64.5n 3 65n 0 74n 0 75n 0 75.5n 0.2 84.5n 0.2 85n 0 110n 0 110.5n 0.2 119.5n 0.2 120n 0)"}
C {devices/lab_pin.sym} 810 -270 0 1 {name=p5 lab=0}
C {devices/lab_pin.sym} 560 -130 2 1 {name=p9 lab=0}
C {code.sym} 20 -580 0 0 {name=NGSPICE
value="
.control
set filetype=ascii
tran 50p 130n
write reram_program.raw
.endc
"}
C {code.sym} 20 -430 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {lab_pin.sym} 450 -300 1 0 {name=p2 sig_type=std_logic lab=vwl}
C {launcher.sym} 370 -400 0 0 {name=h1
descr="load waves"
tclcommand="xschem raw_read $netlist_dir/reram_program.raw tran"
}
C {devices/lab_pin.sym} 340 -170 2 1 {name=p4 lab=0}
C {lab_pin.sym} 650 -360 1 0 {name=p6 sig_type=std_logic lab=vbl}
C {lab_pin.sym} 620 -220 1 0 {name=p7 sig_type=std_logic lab=be}
C {devices/vsource.sym} 480 -140 0 0 {name=vsl
value="PWL(0 0 14n 0 15n 0 15.5n 3 19.5n 3 20n 0 49n 0 50n 0 50.5n 0 64.5n 0 65n 0 94n 0 95n 0 95.5n 3 99.5n 3 100n 0 120n 0)"}
C {lab_pin.sym} 480 -200 0 0 {name=p3 sig_type=std_logic lab=vsl}
C {sky130_fd_pr/nfet_01v8.sym} 560 -240 1 0 {name=M1
W=7
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {res.sym} 610 -170 0 0 {name=R1
value=1G
footprint=1206
device=resistor
m=1}
C {devices/lab_pin.sym} 610 -120 2 1 {name=p1 lab=0}
C {/home/unnat/memgrid/tia.sym} 1790 -180 0 0 {name=x1}
C {vsource.sym} 2080 -130 0 0 {name=V1 value=1.8 savecurrent=false}
C {devices/lab_pin.sym} 2080 -70 2 1 {name=p10 lab=0}
C {devices/lab_pin.sym} 2040 -200 0 1 {name=p8 lab=0}
C {vsource.sym} 1610 -90 0 0 {name=V2 value=0 savecurrent=false}
C {devices/lab_pin.sym} 1610 -40 2 1 {name=p11 lab=0}
C {vsource.sym} 1550 -150 0 0 {name=vref1 value=0 savecurrent=false}
C {devices/lab_pin.sym} 1550 -80 2 1 {name=p12 lab=0}
C {devices/lab_pin.sym} 1510 -200 3 1 {name=p14 lab=vin_n}
C {devices/lab_pin.sym} 1580 -180 3 1 {name=p15 lab=vin_p}
C {devices/lab_pin.sym} 2000 -180 3 1 {name=p16 lab=vdd}
C {devices/lab_pin.sym} 1970 -160 0 1 {name=p17 lab=vout1}
C {devices/lab_pin.sym} 1810 -400 2 1 {name=p18 lab=vout1}
C {devices/lab_pin.sym} 1810 -290 2 1 {name=p19 lab=vin_n}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1950 -350 0 0 {name=Cf model=cap_mim_m3_1 W=1 L=1000 MF=1 spiceprefix=X}
C {devices/lab_pin.sym} 1950 -410 2 1 {name=p20 lab=vout1}
C {devices/lab_pin.sym} 1950 -290 0 1 {name=p22 lab=vin_n}
C {devices/lab_pin.sym} 1610 -140 0 1 {name=p23 lab=vbias_n}
C {res.sym} 1890 -120 1 0 {name=R2
value=1G
footprint=1206
device=resistor
m=1}
C {devices/lab_pin.sym} 1780 -120 1 1 {name=p24 lab=0}
C {sky130_fd_pr/res_generic_l1.sym} 1810 -350 0 0 {name=R3
W=1
L=27
model=res_generic_l1
mult=1}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 430 -10 0 0 {name=M3
W=1
L=0.35
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8_lvt
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 430 80 0 0 {name=M2
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {devices/lab_pin.sym} 450 210 0 1 {name=p13 lab=vin_n}
C {devices/lab_pin.sym} 450 -60 2 1 {name=p25 lab=0}
C {lab_pin.sym} 600 -30 2 0 {name=p26 sig_type=std_logic lab=vsl_ground}
C {devices/vsource.sym} 180 30 0 0 {name=vread
value="PWL(0 0 20n 0 21n 1.8 40n 1.8 41n 0 65n 0 66n 1.8 85n 1.8 86n 0 100n 0 101n 1.8 120n 1.8)"}
C {devices/lab_pin.sym} 180 90 2 1 {name=p27 lab=0}
C {devices/lab_pin.sym} 550 -10 3 1 {name=p29 lab=vdd}
C {devices/lab_pin.sym} 570 80 0 1 {name=p30 lab=0}
C {res.sym} 270 0 3 0 {name=R5
value=10k
footprint=1206
device=resistor
m=1}
C {res.sym} 450 160 0 0 {name=R6
value=100
footprint=1206
device=resistor
m=1}
C {devices/lab_pin.sym} 340 0 3 1 {name=p28 lab=read}
C {res.sym} 640 10 1 0 {name=R7
value=10k
footprint=1206
device=resistor
m=1}
C {devices/lab_pin.sym} 710 10 0 1 {name=p21 lab=0}
