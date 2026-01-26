v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 450 -100 530 -100 {lab=vin_n}
N 570 -100 640 -100 {lab=vss}
N 570 -70 570 -40 {lab=tail}
N 570 -170 570 -130 {lab=vout}
N 70 20 140 20 {lab=vin_p}
N 180 -20 180 -10 {lab=n2}
N 180 50 180 70 {lab=tail}
N 780 -100 850 -100 {lab=vbias_n}
N 890 -140 890 -130 {lab=tail}
N 890 -70 890 -50 {lab=vss}
N 180 20 270 20 {lab=vss}
N 890 -100 1010 -100 {lab=vss}
N 830 0 830 20 {lab=vdd}
N 750 50 790 50 {lab=n2}
N 830 80 830 110 {lab=vout}
N 380 -440 400 -440 {lab=vin_n}
N 360 -410 380 -410 {lab=vin_p}
N 380 -380 400 -380 {lab=vbias_n}
N 540 -370 680 -370 {lab=vss}
N 540 -340 610 -340 {lab=vdd}
N 560 -300 600 -300 {lab=vout}
N 280 -60 280 -40 {lab=n2}
N 210 -90 240 -90 {lab=n2}
N 280 -140 280 -120 {lab=vdd}
C {code.sym} 220 -330 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {devices/lab_pin.sym} 570 -40 2 1 {name=p4 lab=tail}
C {devices/lab_pin.sym} 450 -100 2 1 {name=p1 lab=vin_n}
C {devices/lab_pin.sym} 570 -170 2 1 {name=p2 lab=vout}
C {devices/lab_pin.sym} 640 -100 0 1 {name=p3 lab=vss}
C {devices/lab_pin.sym} 70 20 2 1 {name=p5 lab=vin_p}
C {devices/lab_pin.sym} 180 -20 2 1 {name=p6 lab=n2}
C {devices/lab_pin.sym} 180 70 2 1 {name=p7 lab=tail}
C {devices/lab_pin.sym} 780 -100 2 1 {name=p8 lab=vbias_n}
C {devices/lab_pin.sym} 890 -140 2 1 {name=p9 lab=tail}
C {devices/lab_pin.sym} 890 -50 2 1 {name=p10 lab=vss}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 550 -100 0 0 {name=M1
W=20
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
C {sky130_fd_pr/pfet3_01v8_lvt.sym} 810 50 0 0 {name=M4
W=2
L=2
body=VDD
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
C {sky130_fd_pr/nfet_01v8_lvt.sym} 160 20 0 0 {name=M2
W=20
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
C {devices/lab_pin.sym} 270 20 0 1 {name=p11 lab=vss}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 870 -100 0 0 {name=Mtail
W=2
L=0.5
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
C {devices/lab_pin.sym} 1010 -100 0 1 {name=p12 lab=vss}
C {devices/lab_pin.sym} 830 0 2 1 {name=p13 lab=vdd}
C {devices/lab_pin.sym} 750 50 2 1 {name=p14 lab=n2}
C {devices/lab_pin.sym} 830 110 2 1 {name=p15 lab=vout}
C {ipin.sym} 380 -440 0 0 {name=p20 lab=vin_n}
C {ipin.sym} 360 -410 0 0 {name=p22 lab=vin_p}
C {ipin.sym} 380 -380 0 0 {name=p23 lab=vbias_n}
C {iopin.sym} 610 -340 0 0 {name=p21 lab=vdd}
C {opin.sym} 600 -300 0 0 {name=p24 lab=vout}
C {iopin.sym} 680 -370 0 0 {name=p25 lab=vss}
C {devices/lab_pin.sym} 540 -340 2 1 {name=p26 lab=vdd}
C {devices/lab_pin.sym} 540 -370 2 1 {name=p27 lab=vss}
C {devices/lab_pin.sym} 560 -300 2 1 {name=p28 lab=vout}
C {devices/lab_pin.sym} 400 -440 0 1 {name=p29 lab=vin_n}
C {devices/lab_pin.sym} 380 -410 0 1 {name=p30 lab=vin_p}
C {devices/lab_pin.sym} 400 -380 0 1 {name=p31 lab=vbias_n}
C {sky130_fd_pr/pfet3_01v8_lvt.sym} 260 -90 0 0 {name=M3
W=2
L=0.5
body=VDD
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
C {devices/lab_pin.sym} 280 -140 2 1 {name=p32 lab=vdd}
C {devices/lab_pin.sym} 210 -90 2 1 {name=p33 lab=n2}
C {devices/lab_pin.sym} 280 -40 1 1 {name=p34 lab=n2}
