$start
$replace
		call scripts/classes/zwerg/z_spare_reprod.tcl
		call scripts/classes/zwerg/z_work_strike.tcl
		call scripts/classes/items/calls/takeitems.tcl

		state_reset this
		state_trigger this idle
$with
		call scripts/classes/zwerg/z_spare_reprod.tcl
		call scripts/classes/zwerg/z_work_strike.tcl
		call scripts/classes/items/calls/takeitems.tcl
        call scripts/misc/z_autoprod.tcl

		state_reset this
		state_trigger this idle
$end
$start
$replace
	call scripts/classes/zwerg/z_spare_reprod.tcl
	call scripts/misc/genericfight.tcl
	call scripts/classes/zwerg/z_work_strike.tcl

	handle_event evt_timer0 {
		call_method this init
$with
	call scripts/classes/zwerg/z_spare_reprod.tcl
	call scripts/misc/genericfight.tcl
	call scripts/classes/zwerg/z_work_strike.tcl
    call scripts/misc/z_autoprod.tcl

	handle_event evt_timer0 {
		call_method this init
$end
$start
$replace

	state_enter idle {
		set idletimeout 0
		gnome_idle this 1
	}

	state idle {
$with

	state_enter idle {
		set idletimeout 0
		if {![get_disable_old_autoprod]} {gnome_idle this 1} else {prod_gnomeidle this 1}
	}

	state idle {
$end

$start
$replace
		if { $sparetime_current_place_ref > 0 } {
			prod_guest guestremove $sparetime_current_place_ref [get_ref this]
$with
		if { $sparetime_current_place_ref > 0 } {
			catch {if {$sparetime_fun_mode=="home"} {rm155_home_trace idle_release $sparetime_current_place_ref $sparetime_seat}}
			catch {if {$current_occupation=="bth" || $sparetime_fun_mode=="home"} {rm122d_log RM154_IDLE_RELEASE "ref=$sparetime_current_place_ref seat=$sparetime_seat occupation=$current_occupation mode=$sparetime_fun_mode bathstep=$has_bathed walk=[get_walkresult this] tasks=[tasklist_cnt this]"}}
			prod_guest guestremove $sparetime_current_place_ref [get_ref this]
$end

$start
$replace
catch {if {$sparetime_fun_mode=="home"} {rm155_home_trace idle_release $sparetime_current_place_ref $sparetime_seat}}
$with
catch {if {$sparetime_fun_mode=="home"} {rm155_home_trace idle_release $sparetime_current_place_ref $sparetime_seat;rm156_home_cleanup $sparetime_current_place_ref $sparetime_seat idle_release}}
$end

$start
$replace
		incr idletimeout
		if { $sparetime_current_place_ref > 0 } {
$with
		incr idletimeout
		catch {if {$current_occupation=="bth"} {rm150_bath_queue_leave}}
		if { $sparetime_current_place_ref > 0 } {
			catch {rm157_sport_cleanup $sparetime_current_place_ref idle}
$end
