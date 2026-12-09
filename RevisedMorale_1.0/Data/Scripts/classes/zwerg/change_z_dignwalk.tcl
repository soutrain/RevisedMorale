$start
$replace
// ----------------------------------------------------------------------

proc dig_starttask {startpos} {
	global current_digpose
	if {$startpos==0} {set current_digpos [get_pos this]} {global current_digpos}
	set startpos $current_digpos
	log "dig_starttask @ $startpos"
	log "mypos: [get_pos this]"
$with
// ----------------------------------------------------------------------

proc dig_starttask {startpos} {
	global current_digpose current_digpos
	if {$startpos==0} {set current_digpos [get_pos this]}
	set startpos $current_digpos
	log "dig_starttask @ $startpos"
	log "mypos: [get_pos this]"
$end
$start
$replace
}

proc dig_continue {{try 0}} {
	global current_time_plan current_worktask current_digpose current_tool_class
//	log "dig_continue"
	if { [get_remaining_sparetime this] == 0.0 || $current_worktask!="dig"} {
		if {$try>6} {dig_resetid this}
$with
}

proc dig_continue {{try 0}} {
	global current_time_plan current_worktask current_digpose current_tool_class current_digpos
//	log "dig_continue"
	if { [get_remaining_sparetime this] == 0.0 || $current_worktask!="dig"} {
		if {$try>6} {dig_resetid this}
$end
$start
$replace
			}
		}
		gnome_announce_dig this $digpoint
		if {[vector_unpacky $digpoint]>0&&$try<9} {
			//log "dig_continue ($digpoint) $try $hastorotate"
			if {!$laser&&![dig_check $digpoint $try]} {dig_continue [expr $try + 1];return}
$with
			}
		}
		gnome_announce_dig this $digpoint
        set current_digpos $digpoint
		if {[vector_unpacky $digpoint]>0&&$try<9} {
			//log "dig_continue ($digpoint) $try $hastorotate"
			if {!$laser&&![dig_check $digpoint $try]} {dig_continue [expr $try + 1];return}
$end
$start
$replace
}

proc dig_execute {digpoint} {
	global tttgain_dig tttinfluence_dig tttfailmax_dig current_digpose
	set digattr [get_attrib this exp_Stein]
	set minextrarange 3.0
	if {[string match {l?} $current_digpose]} {
$with
}

proc dig_execute {digpoint} {
	global tttgain_dig tttinfluence_dig tttfailmax_dig current_digpose current_digpos
	set digattr [get_attrib this exp_Stein]
	set minextrarange 3.0
	if {[string match {l?} $current_digpose]} {
$end
$start
$replace
	set dig_z [lindex $digpoint 2]
	set digcount [expr [hmax 0.5 [expr sqrt($digattr*$tttinfluence_dig*$airhammer)]]]
	gnome_announce_dig this $digpoint
	while {$laser||[vector_dist $digpoint $thispos]<(3.0+$digattr*2.0)&&abs([lindex $digpoint 2]-$dig_z)<2} {
		if {$laser||rand()<$digcount*[get_material $digpoint]*0.7} {
			if {[dig_apply $digpoint this]} {
$with
	set dig_z [lindex $digpoint 2]
	set digcount [expr [hmax 0.5 [expr sqrt($digattr*$tttinfluence_dig*$airhammer)]]]
	gnome_announce_dig this $digpoint
    set current_digpos $digpoint
	while {$laser||[vector_dist $digpoint $thispos]<(3.0+$digattr*2.0)&&abs([lindex $digpoint 2]-$dig_z)<2} {
		if {$laser||rand()<$digcount*[get_material $digpoint]*0.7} {
			if {[dig_apply $digpoint this]} {
$end
$start
$replace

// läuft in die Nähe eines Items (oder eines Punktes)

proc walk_near_item {item radius {tolerance 0.1} {speedtype auto}} {
	//log "WALK NEAR ITEM [get_objname this] pos: $item radius: $radius"
	set thispos [get_pos this]

$with

// läuft in die Nähe eines Items (oder eines Punktes)

proc walk_near_item {item radius {tolerance 0.1} {speedtype auto} {maxplus 2}} {
	//log "WALK NEAR ITEM [get_objname this] pos: $item radius: $radius"
	set thispos [get_pos this]

$end
$start
$replace
	}

    // Position zum Hinlaufen ermitteln
	set walkpos [vector_fix [get_place -center $itempos -nearpos $thispos -mindist $radius -circle [expr $radius +2] -except this]]
	//log "$walkpos"
	if {[lindex $walkpos 0]<0} {
        // fehlgeschlagen - 2. Versuch ohne Materials
		log "walk_near_item: get_place 1 failed"
   		set walkpos [vector_fix [get_place -center $itempos -nearpos $thispos -mindist $radius -circle [expr $radius +2] -except this -materials false]]
		//log "$walkpos"
    	if {[lindex $walkpos 0]<0} {
			log "walk_near_item: get_place 2 failed - last fallback is vector_fix!"
$with
	}

    // Position zum Hinlaufen ermitteln
	set walkpos [vector_fix [get_place -center $itempos -nearpos $thispos -mindist $radius -circle [expr $radius+$maxplus] -except this]]
	//log "$walkpos"
	if {[lindex $walkpos 0]<0} {
        // fehlgeschlagen - 2. Versuch ohne Materials
		log "walk_near_item: get_place 1 failed"
   		set walkpos [vector_fix [get_place -center $itempos -nearpos $thispos -mindist $radius -circle [expr $radius+$maxplus] -except this -materials false]]
		//log "$walkpos"
    	if {[lindex $walkpos 0]<0} {
			log "walk_near_item: get_place 2 failed - last fallback is vector_fix!"
$end
$start
$replace
		set walkfail_tasks ""
		state_enable this
	}
}

proc note_pathlength {pos {lock 1}} {
$with
		set walkfail_tasks ""
		state_enable this
	}
	global walkfail_count walkfail_ticker
	if {3 == [get_walkresult this]} {
		if {![info exists walkfail_count]} {set walkfail_count 0}
		if {[incr walkfail_count] >= 3} {
			if {![info exists walkfail_ticker]} {
				set walkfail_ticker [newsticker new [get_owner this] -text "[get_objname this] [lmsg {is stuck}]" -category gnomeinfo -click "set_view [vector_setz [get_pos this] 0]"]
			}
		}
	} else {
		set walkfail_count 0
		if {[info exists walkfail_ticker]} {
			newsticker delete $walkfail_ticker
			unset walkfail_ticker
		}
	}
}

proc note_pathlength {pos {lock 1}} {
$end

$start
$replace
	action this walk "$paramstring" $finishcode $breakcode
$with
	# Diagnostic wrapper; do not change walk parameters or original callbacks.
	set rm133_trace 0
	catch {
		set rm133_trace [string match -nocase *Peder* [get_objname this]]
		set rm133_i [lsearch -exact $paramstring -object]
		if {$rm133_i!=-1} {
			set rm133_obj [lindex $paramstring [expr {$rm133_i+1}]]
			if {[obj_valid $rm133_obj]&&[get_objclass $rm133_obj]=="Disco"} {set rm133_trace 1}
		}
	}
	if {$rm133_trace} {
		catch {rm133_walk_trace start $paramstring}
		set finishcode "[list catch [list rm133_walk_trace finish $paramstring]]\n$finishcode"
		set breakcode "[list catch [list rm133_walk_trace break $paramstring]]\n$breakcode"
	}
	action this walk "$paramstring" $finishcode $breakcode
$end

$start
$replace
			log "[get_objname this]: walk not successful"
			tasklist_clear this
$with
			log "[get_objname this]: walk not successful"
			catch {global current_plan current_worktask current_workplace;if {$current_plan=="work" && $current_worktask=="pack"} {rm155_pack_trace walkfail $current_workplace}}
			catch {
				global current_occupation sparetime_fun_mode sparetime_current_place_ref sparetime_seat has_bathed
				if {$sparetime_fun_mode=="home"} {catch {rm155_home_trace walkfail $sparetime_current_place_ref $sparetime_seat}}
				if {$current_occupation=="bth" || $sparetime_fun_mode=="home"} {rm122d_log RM154_LEISURE_WALKFAIL "ref=$sparetime_current_place_ref seat=$sparetime_seat occupation=$current_occupation mode=$sparetime_fun_mode bathstep=$has_bathed walk=[get_walkresult this]"}
			}
			tasklist_clear this
$end

$start
$replace
log "[get_objname this]: walk not successful"
			catch {global current_plan
$with
log "[get_objname this]: walk not successful"
			catch {rm182_walk_fail}
			catch {global current_plan
$end

$start
$replace
	action this walk "$paramstring" $finishcode $breakcode
}
$with
    # Record the destination before walk/state changes, preserve both original callbacks.
    set rm183_ctx {}
    if {[catch {set rm183_ctx [rm183_begin $paramstring $finishcode]} rm183_err]} {rm183_wrap_error begin $rm183_err}
    if {$rm183_ctx!=""} {
        set rm183_cmd [linsert $rm183_ctx 0 rm183_result]
        set finishcode "[list rm183_callback [concat $rm183_cmd finish]]\n$finishcode"
        set breakcode "[list rm183_callback [concat $rm183_cmd break]]\n$breakcode"
    }
	action this walk "$paramstring" $finishcode $breakcode
}
$end

$start
$replace
			catch {rm182_walk_fail}

$with
			# RM183: failure recorded in the walk-action callback.

$end
