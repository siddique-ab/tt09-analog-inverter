v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 10 -60 10 40 {lab=in}
N 50 -30 50 10 {lab=out}
N 50 -120 50 -90 {lab=VDD}
N 50 70 50 100 {lab=VSS}
N 50 -60 120 -60 {lab=VDD}
N 120 -120 120 -60 {lab=VDD}
N 50 -120 120 -120 {lab=VDD}
N -20 -10 10 -10 {lab=in}
N 50 -10 100 -10 {lab=out}
N 50 40 120 40 {lab=VSS}
N 120 40 120 100 {lab=VSS}
N 50 100 120 100 {lab=VSS}
C {iopin.sym} -210 -60 0 0 {name=p1 lab=VDD}
C {iopin.sym} -210 -20 0 0 {name=p2 lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} 30 -60 0 0 {name=M1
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
model=pfet_01v8
spiceprefix=X
}
C {lab_wire.sym} 50 -120 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 50 100 0 0 {name=p4 sig_type=std_logic lab=VSS}
C {ipin.sym} -20 -10 0 0 {name=p5 lab=in}
C {opin.sym} 100 -10 0 0 {name=p6 lab=out}
C {sky130_fd_pr/nfet_01v8.sym} 30 40 0 0 {name=M2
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
model=nfet_01v8
spiceprefix=X
}
