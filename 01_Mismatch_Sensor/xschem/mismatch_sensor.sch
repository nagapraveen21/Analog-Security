v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -270 -130 -270 -110 {lab=VDD}
N -270 -50 -270 -30 {lab=0}
N -150 -160 -150 -140 {lab=VDD}
N -150 -160 -10 -160 {lab=VDD}
N -10 -160 -10 -140 {lab=VDD}
N -200 -10 -190 -10 {lab=vout1}
N -200 -60 -200 -10 {lab=vout1}
N -200 -60 -150 -60 {lab=vout1}
N -150 -60 -150 -40 {lab=vout1}
N -150 -80 -150 -60 {lab=vout1}
N -60 -10 -50 -10 {lab=vout2}
N -60 -60 -60 -10 {lab=vout2}
N -60 -60 -10 -60 {lab=vout2}
N -10 -60 -10 -40 {lab=vout2}
N -10 -80 -10 -60 {lab=vout2}
N -150 -10 -150 40 {lab=0}
N -10 -10 -10 40 {lab=0}
C {isource.sym} -150 -110 0 0 {name=I1 value=100n}
C {isource.sym} -10 -110 0 0 {name=I2 value=100n}
C {gnd.sym} -150 40 0 0 {name=l1 lab=0}
C {gnd.sym} -10 40 0 0 {name=l2 lab=0}
C {vsource.sym} -270 -80 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -270 -30 0 0 {name=l3 lab=0}
C {vdd.sym} -80 -160 0 0 {name=l4 lab=VDD}
C {vdd.sym} -270 -130 0 0 {name=l5 lab=VDD}
C {lab_wire.sym} -150 -60 0 0 {name=p1 sig_type=std_logic lab=vout1}
C {lab_wire.sym} -10 -60 0 0 {name=p2 sig_type=std_logic lab=vout2}
C {code_shown.sym} -110 60 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice mc
.param mc_mm_switch = 1
.param mc_pr_switch = 0"}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -30 -10 0 0 {name=M1
W=1.68
L=0.15
nf=1 
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -170 -10 0 0 {name=M2
W=1.68
L=0.15
nf=1 
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {code.sym} -120 140 0 0 {name=s2 only_toplevel=true value=".control
let mc_runs = 500
let run = 1

echo \\"run vout1 vout2 delta_v\\" > /foss/designs/Analog-Security-Portfolio/01_Mismatch_Sensor/matlab/mc_results_16x.txt

dowhile run <= mc_runs
reset
mc_source
op
let v1 = v(vout1)
let v2 = v(vout2)
let dv = v1 - v2
echo \\"$&run $&v1 $&v2 $&dv\\" >> /foss/designs/Analog-Security-Portfolio/01_Mismatch_Sensor/matlab/mc_results_16x.txt
let run = run + 1
end
echo \\"Monte Carlo Simulation Complete!\\"
.endc"}
