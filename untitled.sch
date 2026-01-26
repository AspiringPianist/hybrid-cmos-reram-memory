v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
P 4 5 -1000 -680 -1000 -150 -300 -150 -300 -680 -1000 -680 {}
T {Place these useful launchers in your schematic to:} -1040 -720 0 0 0.6 0.6 {}
T {Load sky 130 spice models} -630 -600 0 0 0.4 0.4 {}
T {Load sky 130 spice models
Faster version than above by
presenting only the selected
corner to the  simulator.} -630 -490 0 0 0.4 0.4 {}
T {Anotate operating
point data (voltages,
currents) into the 
schematic.} -630 -360 0 0 0.4 0.4 {}
T {read raw file and load
waves into Xschem graphs} -630 -230 0 0 0.4 0.4 {}
C {devices/code.sym} -970 -640 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {devices/launcher.sym} -930 -310 0 0 {name=h15
descr="Annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op"
}
C {sky130_fd_pr/corner.sym} -970 -490 0 0 {name=CORNER only_toplevel=true corner=tt}
C {devices/launcher.sym} -930 -180 0 0 {name=h16 
descr="Load custom waves" 
tclcommand="
xschem raw_read $netlist_dir/filename.raw tran
"
}
C {devices/launcher.sym} -930 -220 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran
"
}
