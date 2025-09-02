v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 300 170 950 440 {flags=graph
y1=-0.16049394
y2=1.8395063
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=-2e-08
x2=1.8e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
node="in
pin_out"
color="6 7"
dataset=-1
unitx=1
logx=0
logy=0
}
B 2 310 -450 1110 -50 {flags=graph
y1=0
y2=2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=-2e-08
x2=1.8e-07
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color=8
node=i(vin)}
N 110 -80 190 -80 {lab=#net1}
N 110 -60 190 -60 {lab=VSS}
N 110 -40 130 -40 {lab=pin_out}
N 130 -40 130 -20 {lab=pin_out}
N 130 -20 150 -20 {lab=pin_out}
N 150 -20 270 -20 {lab=pin_out}
N 270 -20 330 -20 {lab=pin_out}
N 190 -120 190 -80 {lab=#net1}
N 190 -250 190 -180 {lab=VDD}
C {devices/code.sym} -390 -150 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {devices/launcher.sym} -360 40 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran
"
}
C {inverter2.sym} -40 -60 0 0 {name=x1}
C {vsource.sym} -220 -200 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} -150 -200 0 0 {name=V2 value=0 savecurrent=false}
C {lab_wire.sym} -220 -230 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -150 -230 0 0 {name=p2 sig_type=std_logic lab=VSS}
C {gnd.sym} -220 -170 0 0 {name=l1 lab=GND}
C {gnd.sym} -150 -170 0 0 {name=l2 lab=GND}
C {lab_wire.sym} 190 -250 2 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 190 -60 2 0 {name=p4 sig_type=std_logic lab=VSS}
C {ipin.sym} -190 -80 0 0 {name=p5 lab=in}
C {opin.sym} 330 -20 0 0 {name=p6 lab=pin_out}
C {simulator_commands_shown.sym} -140 80 0 0 {name=COMMANDS
simulator=ngspice
only_toplevel=false 
value="
* ngspice commands
.options savecurrents
vin in 0 pulse 0 1.8 5n 1n 1n 10n 20n
.control
save all

tran 100p 200n

write testbench.raw

.endc
"}
C {devices/ammeter.sym} 190 -150 0 0 {name=Vr3}
