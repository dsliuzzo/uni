#!/bin/bash

# 
# Vivado(TM)
# runme.sh: a Vivado-generated Runs Script for UNIX
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
# 

if [ -z "$PATH" ]; then
  PATH=/home/dsliuzzo/Vivado/2026.1/Vitis/bin:/home/dsliuzzo/Vivado/2026.1/Vivado/ids_lite/ISE/bin/lin64:/home/dsliuzzo/Vivado/2026.1/Vivado/bin
else
  PATH=/home/dsliuzzo/Vivado/2026.1/Vitis/bin:/home/dsliuzzo/Vivado/2026.1/Vivado/ids_lite/ISE/bin/lin64:/home/dsliuzzo/Vivado/2026.1/Vivado/bin:$PATH
fi
export PATH

if [ -z "$LD_LIBRARY_PATH" ]; then
  LD_LIBRARY_PATH=
else
  LD_LIBRARY_PATH=:$LD_LIBRARY_PATH
fi
export LD_LIBRARY_PATH

HD_PWD='/home/dsliuzzo/Documents/uni/code/elettronica/lezione_30_11/lezione_30_11.runs/impl_1'
cd "$HD_PWD"

HD_LOG=runme.log
/bin/touch $HD_LOG

ISEStep="./ISEWrap.sh"
EAStep()
{
     $ISEStep $HD_LOG "$@" >> $HD_LOG 2>&1
     if [ $? -ne 0 ]
     then
         exit
     fi
}

# pre-commands:
/bin/touch .init_design.begin.rst
EAStep vivado -log AddSub.vdi -applog -m64 -product Vivado -messageDb vivado.pb -mode batch -source AddSub.tcl -notrace


