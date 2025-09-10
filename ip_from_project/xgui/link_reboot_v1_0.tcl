# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "CDC_FOR_LINK_SIG" -parent ${Page_0}
  ipgui::add_param $IPINST -name "CLK_HZ" -parent ${Page_0}
  ipgui::add_param $IPINST -name "REBOOT_HOLD_TIME" -parent ${Page_0}
  ipgui::add_param $IPINST -name "WAIT_LINKUP_TIME" -parent ${Page_0}


}

proc update_PARAM_VALUE.CDC_FOR_LINK_SIG { PARAM_VALUE.CDC_FOR_LINK_SIG } {
	# Procedure called to update CDC_FOR_LINK_SIG when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CDC_FOR_LINK_SIG { PARAM_VALUE.CDC_FOR_LINK_SIG } {
	# Procedure called to validate CDC_FOR_LINK_SIG
	return true
}

proc update_PARAM_VALUE.CLK_HZ { PARAM_VALUE.CLK_HZ } {
	# Procedure called to update CLK_HZ when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.CLK_HZ { PARAM_VALUE.CLK_HZ } {
	# Procedure called to validate CLK_HZ
	return true
}

proc update_PARAM_VALUE.REBOOT_HOLD_TIME { PARAM_VALUE.REBOOT_HOLD_TIME } {
	# Procedure called to update REBOOT_HOLD_TIME when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.REBOOT_HOLD_TIME { PARAM_VALUE.REBOOT_HOLD_TIME } {
	# Procedure called to validate REBOOT_HOLD_TIME
	return true
}

proc update_PARAM_VALUE.WAIT_LINKUP_TIME { PARAM_VALUE.WAIT_LINKUP_TIME } {
	# Procedure called to update WAIT_LINKUP_TIME when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.WAIT_LINKUP_TIME { PARAM_VALUE.WAIT_LINKUP_TIME } {
	# Procedure called to validate WAIT_LINKUP_TIME
	return true
}


proc update_MODELPARAM_VALUE.CLK_HZ { MODELPARAM_VALUE.CLK_HZ PARAM_VALUE.CLK_HZ } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CLK_HZ}] ${MODELPARAM_VALUE.CLK_HZ}
}

proc update_MODELPARAM_VALUE.WAIT_LINKUP_TIME { MODELPARAM_VALUE.WAIT_LINKUP_TIME PARAM_VALUE.WAIT_LINKUP_TIME } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.WAIT_LINKUP_TIME}] ${MODELPARAM_VALUE.WAIT_LINKUP_TIME}
}

proc update_MODELPARAM_VALUE.REBOOT_HOLD_TIME { MODELPARAM_VALUE.REBOOT_HOLD_TIME PARAM_VALUE.REBOOT_HOLD_TIME } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.REBOOT_HOLD_TIME}] ${MODELPARAM_VALUE.REBOOT_HOLD_TIME}
}

proc update_MODELPARAM_VALUE.CDC_FOR_LINK_SIG { MODELPARAM_VALUE.CDC_FOR_LINK_SIG PARAM_VALUE.CDC_FOR_LINK_SIG } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.CDC_FOR_LINK_SIG}] ${MODELPARAM_VALUE.CDC_FOR_LINK_SIG}
}

