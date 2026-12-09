$start
$replace
				set amount 1.0
			}
			set disappointment [expr {[hmax 0.0 [expr {$civ_state-[subst \$stt_eatciv_[get_objclass $place]]}]]-$besttaste*0.3}]
			set judgement [expr {(1-(1-($pathcosts*$pathcosts)/($stt_maxsearch_range*$stt_maxsearch_range))*(1-$disappointment*$disappointment))/$amount}]
			lappend qplacelist [list $place $judgement $disappointment $bestclass $pathcosts]
			if {[is_selected this]} {log "[get_objname $place]:o $offer,bc $bestclass,bt $besttaste,a $amount,pc $pathcosts"}
		}
$with
				set amount 1.0
			}
			set disappointment [expr {[hmax 0.0 [expr {$civ_state-[subst \$stt_eatciv_[get_objclass $place]]}]]-$besttaste*0.3}]
			set judgement [expr {($pathcosts/$stt_maxsearch_range + 10*$disappointment)/$amount}]
			lappend qplacelist [list $place $judgement $disappointment $bestclass $pathcosts]
			if {[is_selected this]} {log "[get_objname $place]:o $offer,bc $bestclass,bt $besttaste,a $amount,pc $pathcosts"}
		}
$end
$start
$replace
		set_objicon this -1 1 2 5
		tasklist_add this "change_tool 0"
		if {$eat_mode==""} {tasklist_add this "pickup $eat_item"}
		set sparetime_eat_item $eat_item
		lock_item $sparetime_eat_item
	} else {
$with
		set_objicon this -1 1 2 5
		tasklist_add this "change_tool 0"
		if {$eat_mode==""} {tasklist_add this "pickup $eat_item"}
		set_objworkicons this [get_objclass $eat_item]
		tasklist_add this "tasklist_add this {set_objworkicons this}"
		set sparetime_eat_item $eat_item
		lock_item $sparetime_eat_item
	} else {
$end
$start
$replace
			}
		}
		set disappointment [hmax 0.0 [expr {$civ_state-[subst \$stt_slpciv_[get_objclass $place]]}]]
		set judgement [expr {1-(1-($pathcosts*$pathcosts)/($stt_maxsearch_range*$stt_maxsearch_range))*(1-$disappointment*$disappointment)}]
		log "[get_objname this]: [get_objname $place] jd ($judgement)"
		if {$judgement+$stt_slpciv_0<$civ_state} {lappend qreflist [list $place $judgement $disappointment]}
	}
	if {[llength $qreflist]} {
		if {[is_selected this]} {log "qrl: $qreflist"}
$with
			}
		}
		set disappointment [hmax 0.0 [expr {$civ_state-[subst \$stt_slpciv_[get_objclass $place]]}]]
		set judgement [expr {$pathcosts/$stt_maxsearch_range + 10*$disappointment}]
		log "[get_objname this]: [get_objname $place] jd ($judgement)"
		lappend qreflist [list $place $judgement $disappointment]
	}
	if {[llength $qreflist]} {
		if {[is_selected this]} {log "qrl: $qreflist"}
$end
$start
$replace
		change_tool 0
		prod_guest guestset $ref $sleepseat [get_ref this]
		tasklist_add this "walk_dummy $ref $dummy"
		shortlock_dummy $ref $dummy
	} else {
		if {[get_gnomeposition this]} {sparetime_climb_somewhere;return}
$with
		change_tool 0
		prod_guest guestset $ref $sleepseat [get_ref this]
		tasklist_add this "walk_dummy $ref $dummy"
		set_objworkicons this [get_objclass $ref]
		tasklist_add this "set_objworkicons this"
		shortlock_dummy $ref $dummy
	} else {
		if {[get_gnomeposition this]} {sparetime_climb_somewhere;return}
$end
$start
$replace
			return
		}
		tasklist_add this "walk_pos \{$spoint\}"
		shortlock_pos $spoint
		set layanim laydown
		set sparetime_current_place 0
$with
			return
		}
		tasklist_add this "walk_pos \{$spoint\}"
		set_objworkicons this Mittelalterschlafzimmer
		tasklist_add this "set_objworkicons this"
		shortlock_pos $spoint
		set layanim laydown
		set sparetime_current_place 0
$end
$start
$replace
}
proc sparetime_slp_end {{finally 1}} {
	global sparetime_disapp_slp is_sleeping sparetime_disappointment sparetime_current_place
	if {$finally} {
		sparetime_check_in 0
		set sparetime_disapp_slp 0
$with
}
proc sparetime_slp_end {{finally 1}} {
	global sparetime_disapp_slp is_sleeping sparetime_disappointment sparetime_current_place
	global sparetime_seat
	if {$finally} {
		sparetime_check_in 0
		set sparetime_disapp_slp 0
$end
$start
$replace
			}
		}
		set disappointment [hmax 0.0 [expr {$civ_state-[subst \$stt_bthciv_[get_objclass $place]]}]]
		set judgement [expr {1-(1-($pathcosts*$pathcosts)/($stt_maxsearch_range*$stt_maxsearch_range))*(1-$disappointment*$disappointment)}]
		log "[get_objname this]: [get_objname $place] bath-jd ($judgement) ($disappointment)"
		if {$judgement+$stt_bthciv_0<$civ_state} {lappend plist [list $place $judgement $disappointment]}
	}
	if {$plist==""} {
		set spt_bath_disapp [expr {$civ_state - $stt_bthciv_0}]
	} else {
		set entry [lindex [lsort -index 1 -real $plist] 0]
		set spt_bath_disapp [lindex $entry 2]
		sparetime_check_in $place
		global sparetime_seat
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
	}
	//	tasklist_add this "play_anim sitdown_bath"
}
$with
			}
		}
		set disappointment [hmax 0.0 [expr {$civ_state-[subst \$stt_bthciv_[get_objclass $place]]}]]
		set judgement [expr {$pathcosts/$stt_maxsearch_range + 10*$disappointment}]
		log "[get_objname this]: [get_objname $place] bath-jd ($judgement) ($disappointment)"
		lappend plist [list $place $judgement $disappointment]
	}
	if {$plist==""} {
		set spt_bath_disapp [expr {$civ_state - $stt_bthciv_0}]
	} else {
		set entry [lindex [lsort -index 1 -real $plist] 0]
		set spt_bath_disapp [lindex $entry 2]
		set place [lindex $entry 0]
		sparetime_check_in $place
		global sparetime_seat
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
		set_objworkicons this [get_objclass $place]
		tasklist_add this "set_objworkicons this"
	}
	//	tasklist_add this "play_anim sitdown_bath"
}
$end
$start
$replace
}

proc sparetime_ill_start {} {
	if {[set hosp_list [obj_query this "-class Krankenhaus -range 40 -owner own -flagneg boxed"]]==0} {
		return 0
	}
	set found 0
$with
}

proc sparetime_ill_start {} {
	if {[set hosp_list [obj_query this "-class Krankenhaus -range 160 -owner own -flagneg boxed"]]==0} {
		return 0
	}
	set found 0
$end
$start
$replace
	set sparetime_current_place Krankenhaus
	set sparetime_current_place_ref $hospital
	tasklist_add this "walk_dummy $hospital $dummy"
	tasklist_add this "prod_turnleft"
}
proc sparetime_ill_loop {} {
$with
	set sparetime_current_place Krankenhaus
	set sparetime_current_place_ref $hospital
	tasklist_add this "walk_dummy $hospital $dummy"
	set_objworkicons this Krankenhaus
	tasklist_add this "set_objworkicons this"
	tasklist_add this "prod_turnleft"
}
proc sparetime_ill_loop {} {
$end
$start
$replace
	if {![obj_valid $sparetime_current_place_ref]} {sparetime_checkin 0}
	prod_guest addorder $sparetime_current_place_ref $sparetime_seat
	set arzt [call_method $sparetime_current_place_ref get_worker]
	if {$arzt == 0 } {
		set patient 0
	} else {
		set patient [call_method $sparetime_current_place_ref get_patient]
	}
	if {[get_ref this] == $patient} { 
		set todo [call_method $sparetime_current_place_ref get_current_todo]
		switch $todo {
$with
	if {![obj_valid $sparetime_current_place_ref]} {sparetime_checkin 0}
	prod_guest addorder $sparetime_current_place_ref $sparetime_seat
	set arzt [call_method $sparetime_current_place_ref get_worker]
	set patient [call_method $sparetime_current_place_ref get_patient]
	if {[get_ref this] == $patient} { 
		set todo [call_method $sparetime_current_place_ref get_current_todo]
		switch $todo {
$end
$start
$replace
	sparetime_check_in 0
}
proc sparetime_ill_check {} {
	global sparetime_current_place sparetime_current_place_ref
	if {$sparetime_current_place=="Krankenhaus"} {return 1}
	if {[set hosp_list [obj_query this "-class Krankenhaus -range 40 -owner own -flagneg boxed"]]==0} {
		return 0
	}
	foreach hospital $hosp_list {
$with
	sparetime_check_in 0
}
proc sparetime_ill_check {} {
	global sparetime_current_place sparetime_current_place_ref is_old
	if {$is_old == 3} {return 0}
	if {$sparetime_current_place=="Krankenhaus"} {return 1}
	if {[set hosp_list [obj_query this "-class Krankenhaus -range 160 -owner own -flagneg boxed"]]==0} {
		return 0
	}
	foreach hospital $hosp_list {
$end

$start
$replace
proc sparetime_bth_anim {place link} {
	if {![check_method [get_objclass $place] get_bath_actions]} {return 1}
	global sparetime_current_place myref
	sparetime_update_quality "bth" $sparetime_current_place
$with
proc sparetime_bth_anim {place link} {
	if {![check_method [get_objclass $place] get_bath_actions]} {return 1}
	global sparetime_current_place myref
	sparetime_update_quality "bth" $sparetime_current_place
$end

$start
$replace
proc sparetime_bth_start {} {
	global sparetime_current_place sparetime_current_place_ref reprod_partner civ_state
$with
proc sparetime_bth_start {} {
	global rm142_bath_action_done_in_visit
	set rm142_bath_action_done_in_visit 0
	global sparetime_current_place sparetime_current_place_ref reprod_partner civ_state
$end

$start
$replace
proc sparetime_bth_anim {place link} {
	if {![check_method [get_objclass $place] get_bath_actions]} {return 1}
	global sparetime_current_place myref
	sparetime_update_quality "bth" $sparetime_current_place
	set firstcmd 1
	foreach cmd [call_method $place get_bath_actions $myref $link] {
		if {$firstcmd} {
			eval $cmd
			set firstcmd 0
		} else {
			tasklist_add this $cmd
		}
	}
	return 0
}
$with
proc sparetime_bth_anim {place link} {
	if {![check_method [get_objclass $place] get_bath_actions]} {return 1}
	global sparetime_current_place myref
	sparetime_update_quality "bth" $sparetime_current_place
	set firstcmd 1
	foreach cmd [call_method $place get_bath_actions $myref $link] {
		if {$firstcmd} {
			eval $cmd
			set firstcmd 0
		} else {
			tasklist_add this $cmd
		}
	}
	# RM142: do not count the action at start; only after the complete animation list.
	if {$firstcmd==0} {tasklist_add this "rm142_bath_action_complete $link"}
	return 0
}
proc rm142_bath_action_complete {link} {
	global rm142_bath_action_done_in_visit rm142_bathed_this_shift rm142_toilet_this_shift spt_bath_desire
	set rm142_bath_action_done_in_visit 1
	if {$link==0} {
		set rm142_toilet_this_shift 1
		set what toilet
	} else {
		set rm142_bathed_this_shift 1
		set what bath
	}
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
}
$end

$start
$replace
proc sparetime_bth_end {} {
	global sparetime_current_place_ref sparetime_seat myref has_bathed
	set has_bathed 0
$with
proc sparetime_bth_end {} {
	global sparetime_current_place_ref sparetime_seat myref has_bathed
	global rm142_bath_action_done_in_visit rm142_bath_visit_completed rm142_bath_priority rm142_bathed_this_shift rm142_toilet_this_shift sparetime_future
	# RM142: engine has_bathed is a within-visit step and is reset here (vanilla).
	# Keep a separate per-shift marker only for a truly completed visit.
	if {$has_bathed>=5 && $rm142_bath_action_done_in_visit} {
		set rm142_bath_visit_completed 1
		set rm142_bath_priority 0
		set sparetime_future [lnand "bth" $sparetime_future]
		catch {rm122d_log RM142_BATH_VISIT_COMPLETE "bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
	} else {
		catch {rm122d_log RM142_BATH_VISIT_INCOMPLETE "step=$has_bathed action_done=$rm142_bath_action_done_in_visit desire=$spt_bath_desire"}
	}
	set has_bathed 0
$end

$start
$replace
global rm142_bath_action_done_in_visit rm142_bath_visit_completed rm142_bath_priority rm142_bathed_this_shift rm142_toilet_this_shift sparetime_future
	# RM142: engine has_bathed
$with
global rm142_bath_action_done_in_visit rm142_bath_visit_completed rm142_bath_priority rm142_bathed_this_shift rm142_toilet_this_shift sparetime_future spt_bath_desire
	# RM142: engine has_bathed
$end

$start
$replace
proc sparetime_bth_loop {} {
	global sparetime_current_place_ref sparetime_seat spt_bath_desire spt_bath_disapp has_bathed
	sparetime_check_prtn
$with
proc sparetime_bth_loop {} {
	global sparetime_current_place_ref sparetime_seat spt_bath_desire spt_bath_disapp has_bathed
	global rm142_bath_action_done_in_visit current_wish_occupation sparetime_goal sparetime_goal_reached
	# RM143: original has_bathed=5 would otherwise enter has_bathed>1 and repeat
	# the same bath action again when the task queue becomes empty.
	if {$has_bathed>=5 && $rm142_bath_action_done_in_visit} {
		set current_wish_occupation "fun"
		set sparetime_goal ""
		set sparetime_goal_reached 2
		catch {rm122d_log RM143_BATH_READY_EXIT "step=$has_bathed desire=$spt_bath_desire"}
		return
	}
	sparetime_check_prtn
$end

$start
$replace
	global rm142_bath_action_done_in_visit rm142_bathed_this_shift rm142_toilet_this_shift spt_bath_desire
	set rm142_bath_action_done_in_visit 1
$with
	global rm142_bath_action_done_in_visit rm142_bathed_this_shift rm142_toilet_this_shift spt_bath_desire
	global rm142_bath_visit_completed rm142_bath_priority sparetime_future
	set rm142_bath_action_done_in_visit 1
$end

$start
$replace
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
$with
	set rm142_bath_visit_completed 1
	set rm142_bath_priority 0
	set sparetime_future [lnand "bth" $sparetime_future]
	catch {rm122d_log RM149_BATH_OK "kind=$what seat=$link"}
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
$end

$start
$replace
	# Keep a separate per-shift marker only for a truly completed visit.
	if {$has_bathed>=5 && $rm142_bath_action_done_in_visit} {
$with
	# A single completed toilet OR bath action is sufficient for this free shift.
	if {$rm142_bath_action_done_in_visit} {
$end

$start
$replace
	# the same bath action again when the task queue becomes empty.
	if {$has_bathed>=5 && $rm142_bath_action_done_in_visit} {
$with
	# the same bath action again when the task queue becomes empty.
	if {$rm142_bath_action_done_in_visit} {
$end

$start
$replace
	set is_sleeping 0
	set sparetime_disappointment 0.0
}

proc sparetime_bth_start {} {
	global rm142_bath_action_done_in_visit
	set rm142_bath_action_done_in_visit 0
	global sparetime_current_place sparetime_current_place_ref reprod_partner civ_state
	global spt_bath_disapp stt_maxsearch_range
	global stt_bthciv_0 stt_bthciv_Mittelalterbad stt_bthciv_Industriebad stt_bthciv_Luxusbad
$with
	set is_sleeping 0
	set sparetime_disappointment 0.0
}

proc rm150_has_facility {kind} {
	if {$kind=="bath"} {
		set classes {Mittelalterbad Industriebad Luxusbad}
	} else {
		set classes {Mittelalterwohnzimmer Industriewohnzimmer Luxuswohnzimmer}
	}
	foreach ref [obj_query this -class $classes -owner own -flagneg boxed] {
		if {$ref && [obj_valid $ref] && [get_buildupstate $ref] && ![get_prod_pack $ref]} {return 1}
	}
	return 0
}
proc rm150_bath_effective_quality {} {
	global spt_bath_desire funloss_bthquality rm150_dirty_since rm150_bath_effective
	set now [gettime]
	set q $funloss_bthquality
	if {$spt_bath_desire<=2.0} {
		set rm150_dirty_since -1
	} else {
		if {![info exists rm150_dirty_since] || $rm150_dirty_since<0 || $rm150_dirty_since>$now} {
			set rm150_dirty_since $now
			catch {rm122d_log RM150_DIRTY_START "since=$now dirt=$spt_bath_desire"}
		}
		if {$now-$rm150_dirty_since>=1440.0 && $q>0.1} {
			set dirt [hmin 10.0 $spt_bath_desire]
			set q [expr {0.1+($q-0.1)*(10.0-$dirt)/8.0}]
		}
	}
	set rm150_bath_effective $q
	return $q
}
# Per-building/per-action FIFO. Object-local storage, lazy initialization on old saves.
proc rm150_bath_queue {place seat} {
	set var ::rm150_bath_fifo$seat
	set q {}
	catch {set q [obj_eval $place [list set $var]]}
	set valid {}
	set now [gettime]
	foreach entry $q {
		set who [lindex $entry 0]
		if {$who && [obj_valid $who] && [lindex $entry 1]>$now} {lappend valid $entry}
	}
	obj_eval $place [list set $var $valid]
	return $valid
}
proc rm150_bath_queue_leave {} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until
	if {[info exists rm150_wait_bath] && $rm150_wait_bath && [obj_valid $rm150_wait_bath]} {
		set q [rm150_bath_queue $rm150_wait_bath $rm150_wait_seat]
		set keep {}
		foreach entry $q {if {[lindex $entry 0]!=[get_ref this]} {lappend keep $entry}}
		obj_eval $rm150_wait_bath [list set ::rm150_bath_fifo$rm150_wait_seat $keep]
	}
	set rm150_wait_bath 0
	set rm150_wait_seat -1
	set rm150_wait_until 0
}
proc rm150_bath_seat_free {place seat} {
	if {[prod_guest guestget $place $seat]} {return 0}
	set q [rm150_bath_queue $place $seat]
	return [expr {[llength $q]==0 || [lindex [lindex $q 0] 0]==[get_ref this]}]
}
proc rm150_bath_first_seat {place {wait 1}} {
	# Preserve native preferred action seat when it is not reserved by the FIFO.
	set native [prod_guest guestfree $place]
	if {$native<0} {return -1}
	if {$native>=0 && $native<2 && [rm150_bath_seat_free $place $native]} {return $native}
	foreach seat {0 1} {if {[rm150_bath_seat_free $place $seat]} {return $seat}}
	if {$wait && ![prod_guest guestget $place 2]} {return 2}
	return -1
}
proc rm150_bath_claim {place seat} {
	global sparetime_current_place sparetime_current_place_ref sparetime_seat sparetime_reservation
	# Original check_in treats seat 0 as automatic; reserve the exact target instead.
	sparetime_check_in 0
	prod_guest guestset $place $seat [get_ref this]
	prod_guest resetorder $place $seat
	set sparetime_seat $seat
	set sparetime_current_place_ref $place
	set sparetime_current_place [get_objclass $place]
	set sparetime_reservation 0
}
proc rm150_bath_wait_join {place target} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until sparetime_seat myref
	rm150_bath_queue_leave
	set rm150_wait_bath $place
	set rm150_wait_seat $target
	set rm150_wait_until [expr {[gettime]+30.0}]
	set q [rm150_bath_queue $place $target]
	lappend q [list [get_ref this] $rm150_wait_until]
	obj_eval $place [list set ::rm150_bath_fifo$target $q]
	# Release the action seat BEFORE waiting. A physical waiting seat is optional.
	call_method $place remove_from_bath $myref $sparetime_seat
	sparetime_check_in 0
	if {![prod_guest guestget $place 2]} {
		rm150_bath_claim $place 2
		walk_dummy $place [prod_guest getlink $place 2]
	}
	catch {rm122d_log RM150_BATH_WAIT_JOIN "ref=$place target=$target until=$rm150_wait_until"}
}

proc sparetime_bth_start {} {
	global rm142_bath_action_done_in_visit
	rm150_bath_queue_leave
	set rm142_bath_action_done_in_visit 0
	global sparetime_current_place sparetime_current_place_ref reprod_partner civ_state
	global spt_bath_disapp stt_maxsearch_range
	global stt_bthciv_0 stt_bthciv_Mittelalterbad stt_bthciv_Industriebad stt_bthciv_Luxusbad
$end

$start
$replace
	if {$pl==0} {set pl ""}
	set plist {}
	foreach place $pl {
		if {[get_prod_pack $place]} {continue}
		if {[prod_guest guestfree $place] == -1} {
			continue
		}
		if {[vector_dist [get_pos this] [get_pos $place]]<5.0} {
			set pathcosts 0.0
$with
	if {$pl==0} {set pl ""}
	set plist {}
	foreach place $pl {
		if {[get_prod_pack $place]} {continue}
		if {![get_buildupstate $place] || [rm150_bath_first_seat $place]==-1} {
			continue
		}
		if {[vector_dist [get_pos this] [get_pos $place]]<5.0} {
			set pathcosts 0.0
$end

$start
$replace
	} else {
		set entry [lindex [lsort -index 1 -real $plist] 0]
		set spt_bath_disapp [lindex $entry 2]
		set place [lindex $entry 0]
		sparetime_check_in $place
		global sparetime_seat
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
		set_objworkicons this [get_objclass $place]
$with
	} else {
		set entry [lindex [lsort -index 1 -real $plist] 0]
		set spt_bath_disapp [lindex $entry 2]
		set place [lindex $entry 0]
		set seat [rm150_bath_first_seat $place]
		if {$seat<0} {return}
		rm150_bath_claim $place $seat
		global sparetime_seat
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
		set_objworkicons this [get_objclass $place]
$end

$start
$replace
}
proc sparetime_bth_loop {} {
	global sparetime_current_place_ref sparetime_seat spt_bath_desire spt_bath_disapp has_bathed
	global rm142_bath_action_done_in_visit current_wish_occupation sparetime_goal sparetime_goal_reached
	# RM143: original has_bathed=5 would otherwise enter has_bathed>1 and repeat
	# the same bath action again when the task queue becomes empty.
	if {$rm142_bath_action_done_in_visit} {
		set current_wish_occupation "fun"
		set sparetime_goal ""
		set sparetime_goal_reached 2
		catch {rm122d_log RM143_BATH_READY_EXIT "step=$has_bathed desire=$spt_bath_desire"}
		return
	}
	sparetime_check_prtn
	if {$sparetime_current_place_ref} {
		if {[obj_valid $sparetime_current_place_ref]} {
			if {[get_buildupstate $sparetime_current_place_ref]&&![get_prod_pack $sparetime_current_place_ref]} {
				set place $sparetime_current_place_ref
				if {$has_bathed} {
					if {$has_bathed>1} {
						fincr spt_bath_desire -5.0
						if {[sparetime_bth_anim $place $sparetime_seat]} {
							sparetime_filler_loop
						}
						set has_bathed 5
					} else {
						if {$spt_bath_desire<2.0} {
							set has_bathed 5
						} else {
							if {[set link [call_method $place get_otherdummy $sparetime_seat]]!=-1} {
								sparetime_check_in $place $link
								set dummy [prod_guest getlink $place $sparetime_seat]
								walk_dummy $place $dummy
								set has_bathed 2
							} else {
								set has_bathed 5
							}
						}
					}
				} elseif {[call_method $place is_wait_dummy $sparetime_seat]} {
					if {[prod_guest guestfree $place]!=-1} {
						sparetime_check_in $place
						set dummy [prod_guest getlink $place $sparetime_seat]
						walk_dummy $place $dummy
					} else {
					sparetime_filler_loop
					}
				} else {
					fincr spt_bath_desire -5.0
					if {[sparetime_bth_anim $place $sparetime_seat]} {
						sparetime_filler_loop
					}
					set has_bathed 1
				}
				return
			}
		}
		sparetime_check_in 0
		act_when_idle
		return
	}
	sparetime_update_quality "bth" 0
	tasklist_add this "play_anim washface"
	tasklist_add this "incr has_bathed 2"
}
proc sparetime_bth_anim {place link} {
	if {![check_method [get_objclass $place] get_bath_actions]} {return 1}
	global sparetime_current_place myref
	sparetime_update_quality "bth" $sparetime_current_place
	set firstcmd 1
	foreach cmd [call_method $place get_bath_actions $myref $link] {
		if {$firstcmd} {
			eval $cmd
$with
}
proc sparetime_bth_loop {} {
	global sparetime_current_place_ref sparetime_seat spt_bath_desire spt_bath_disapp has_bathed
	global rm142_bath_action_done_in_visit current_wish_occupation sparetime_goal sparetime_goal_reached
	global rm150_wait_bath rm150_wait_seat rm150_wait_until myref
	if {$has_bathed>=5} {
		set current_wish_occupation "fun"
		set sparetime_goal ""
		set sparetime_goal_reached 2
		return
	}
	if {[info exists rm150_wait_bath] && $rm150_wait_bath} {
		set place $rm150_wait_bath
		set target $rm150_wait_seat
		if {![obj_valid $place] || ![get_buildupstate $place] || [get_prod_pack $place] || [gettime]>=$rm150_wait_until} {
			catch {rm122d_log RM150_BATH_WAIT_END "ref=$place target=$target reason=timeout_or_unavailable"}
			rm150_bath_queue_leave
			set has_bathed 5
			return
		}
		if {[rm150_bath_seat_free $place $target]} {
			rm150_bath_claim $place $target
			rm150_bath_queue_leave
			set has_bathed 2
			walk_dummy $place [prod_guest getlink $place $target]
			catch {rm122d_log RM150_BATH_WAIT_ADMIT "ref=$place target=$target"}
		} else {
			wait_time 1
		}
		return
	}
	sparetime_check_prtn
	if {!$sparetime_current_place_ref || ![obj_valid $sparetime_current_place_ref] || ![get_buildupstate $sparetime_current_place_ref] || [get_prod_pack $sparetime_current_place_ref]} {
		# No completed action means no OK; return to FUN and retry when a bath is free.
		sparetime_check_in 0
		set has_bathed 5
		return
	}
	set place $sparetime_current_place_ref
	if {$has_bathed==1} {
		if {!$rm142_bath_action_done_in_visit || $spt_bath_desire<2.0} {
			set has_bathed 5
			return
		}
		set target [expr {1-$sparetime_seat}]
		if {[rm150_bath_seat_free $place $target]} {
			call_method $place remove_from_bath $myref $sparetime_seat
			rm150_bath_claim $place $target
			set has_bathed 2
			walk_dummy $place [prod_guest getlink $place $target]
			catch {rm122d_log RM150_BATH_SECOND_DIRECT "ref=$place target=$target"}
		} else {
			rm150_bath_wait_join $place $target
		}
		return
	}
	if {$has_bathed==0 && $sparetime_seat==2} {
		set target [rm150_bath_first_seat $place 0]
		if {$target>=0} {
			rm150_bath_claim $place $target
			walk_dummy $place [prod_guest getlink $place $target]
		} else {sparetime_filler_loop}
		return
	}
	if {$has_bathed==0 || $has_bathed==2} {
		if {$has_bathed==0} {set next 1} else {set next 5}
		if {$sparetime_seat<0 || $sparetime_seat>1 || [prod_guest guestget $place $sparetime_seat]!=[get_ref this]} {
			set has_bathed 5
			return
		}
		# Preserve original animation sequence; cleaning and quality are recorded
		# only in its completion callback, not on an aborted animation.
		if {[sparetime_bth_anim $place $sparetime_seat]} {set has_bathed 5; return}
		set has_bathed $next
	}
}
proc sparetime_bth_anim {place link} {
	if {![check_method [get_objclass $place] get_bath_actions]} {return 1}
	global sparetime_current_place myref
	set firstcmd 1
	foreach cmd [call_method $place get_bath_actions $myref $link] {
		if {$firstcmd} {
			eval $cmd
$end

$start
$replace
}
proc rm142_bath_action_complete {link} {
	global rm142_bath_action_done_in_visit rm142_bathed_this_shift rm142_toilet_this_shift spt_bath_desire
	global rm142_bath_visit_completed rm142_bath_priority sparetime_future
	set rm142_bath_action_done_in_visit 1
	if {$link==0} {
		set rm142_toilet_this_shift 1
		set what toilet
	} else {
$with
}
proc rm142_bath_action_complete {link} {
	global rm142_bath_action_done_in_visit rm142_bathed_this_shift rm142_toilet_this_shift spt_bath_desire
	global rm142_bath_visit_completed rm142_bath_priority sparetime_future
	global sparetime_current_place
	sparetime_update_quality "bth" $sparetime_current_place
	set rm142_bath_action_done_in_visit 1
	fincr spt_bath_desire -5.0
	rm150_bath_effective_quality
	if {$link==0} {
		set rm142_toilet_this_shift 1
		set what toilet
	} else {
$end

$start
$replace
		set what bath
	}
	set rm142_bath_visit_completed 1
	set rm142_bath_priority 0
	set sparetime_future [lnand "bth" $sparetime_future]
	catch {rm122d_log RM149_BATH_OK "kind=$what seat=$link"}
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
}
proc sparetime_bth_end {} {
	global sparetime_current_place_ref sparetime_seat myref has_bathed
	global rm142_bath_action_done_in_visit rm142_bath_visit_completed rm142_bath_priority rm142_bathed_this_shift rm142_toilet_this_shift sparetime_future spt_bath_desire
	# RM142: engine has_bathed is a within-visit step and is reset here (vanilla).
	# A single completed toilet OR bath action is sufficient for this free shift.
	if {$rm142_bath_action_done_in_visit} {
		set rm142_bath_visit_completed 1
$with
		set what bath
	}
	set rm142_bath_visit_completed 1
	set rm142_bath_priority 0
	# Keep bth in future until the current sequence finishes.
	catch {rm122d_log RM149_BATH_OK "kind=$what seat=$link"}
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
}
proc sparetime_bth_end {} {
	global sparetime_current_place_ref sparetime_seat myref has_bathed
	global rm142_bath_action_done_in_visit rm142_bath_visit_completed rm142_bath_priority rm142_bathed_this_shift rm142_toilet_this_shift sparetime_future spt_bath_desire
	rm150_bath_queue_leave
	# RM142: engine has_bathed is a within-visit step and is reset here (vanilla).
	# A single completed toilet OR bath action is sufficient for this free shift.
	if {$rm142_bath_action_done_in_visit} {
		set rm142_bath_visit_completed 1
$end

$start
$replace
	}
	set has_bathed 0
	if {$sparetime_current_place_ref} {
		if {[obj_valid $sparetime_current_place_ref]} {
			call_method $sparetime_current_place_ref remove_from_bath $myref $sparetime_seat
			prod_change_muetze sparetime
		}
	}
	sparetime_reset_clothes
$with
	}
	set has_bathed 0
	if {$sparetime_current_place_ref} {
		if {[obj_valid $sparetime_current_place_ref]} {
			if {$sparetime_seat>=0 && $sparetime_seat<2 && [prod_guest guestget $sparetime_current_place_ref $sparetime_seat]==$myref} {
				call_method $sparetime_current_place_ref remove_from_bath $myref $sparetime_seat
			}
			prod_change_muetze sparetime
		}
	}
	sparetime_reset_clothes
$end

$start
$replace
proc rm150_bath_first_seat {place {wait 1}} {
	# Preserve native preferred action seat when it is not reserved by the FIFO.
	set native [prod_guest guestfree $place]
	if {$native<0} {return -1}
	if {$native>=0 && $native<2 && [rm150_bath_seat_free $place $native]} {return $native}
	foreach seat {0 1} {if {[rm150_bath_seat_free $place $seat]} {return $seat}}
	if {$wait && ![prod_guest guestget $place 2]} {return 2}
	return -1
}
$with
proc rm150_bath_first_seat {place {wait 1}} {
	set native [prod_guest guestfree $place]
	if {$native>=0 && $native<2 && [rm150_bath_seat_free $place $native]} {return $native}
	foreach seat {0 1} {if {[rm150_bath_seat_free $place $seat]} {return $seat}}
	if {$wait && ![prod_guest guestget $place 2]} {return 2}
	return -1
}
$end

$start
$replace
proc rm150_bath_claim {place seat} {
	global sparetime_current_place sparetime_current_place_ref sparetime_seat sparetime_reservation
	# Original check_in treats seat 0 as automatic; reserve the exact target instead.
	sparetime_check_in 0
	prod_guest guestset $place $seat [get_ref this]
	prod_guest resetorder $place $seat
	set sparetime_seat $seat
	set sparetime_current_place_ref $place
	set sparetime_current_place [get_objclass $place]
	set sparetime_reservation 0
}
$with
proc rm150_bath_claim {place seat} {
	global sparetime_current_place sparetime_current_place_ref sparetime_seat sparetime_reservation
	if {![obj_valid $place] || $seat<0 || $seat>2} {return 0}
	if {$seat<2 && ![rm150_bath_seat_free $place $seat]} {return 0}
	if {$seat==2 && [prod_guest guestget $place 2]} {return 0}
	sparetime_check_in 0
	# Use native registration for the native preferred seat (including seat zero).
	if {[prod_guest guestfree $place]==$seat} {
		set claimed [sparetime_check_in $place]
	} else {
		prod_guest guestset $place $seat [get_ref this]
		prod_guest resetorder $place $seat
		set sparetime_seat $seat
		set sparetime_current_place_ref $place
		set sparetime_current_place [get_objclass $place]
		set sparetime_reservation 0
		set claimed 1
	}
	if {!$claimed || $sparetime_current_place_ref!=$place || $sparetime_seat!=$seat || [prod_guest guestget $place $seat]!=[get_ref this]} {
		catch {rm122d_log RM151_BATH_CLAIM_FAIL "ref=$place seat=$seat claimed=$claimed current=$sparetime_current_place_ref actual=$sparetime_seat occupant=[prod_guest guestget $place $seat]"}
		sparetime_check_in 0
		return 0
	}
	catch {rm122d_log RM151_BATH_CLAIM_OK "ref=$place seat=$seat"}
	return 1
}
$end

$start
$replace
		rm150_bath_claim $place 2
		walk_dummy $place [prod_guest getlink $place 2]
$with
		if {[rm150_bath_claim $place 2]} {walk_dummy $place [prod_guest getlink $place 2]}
$end

$start
$replace
proc sparetime_bth_start {} {
	global rm142_bath_action_done_in_visit
	rm150_bath_queue_leave
	set rm142_bath_action_done_in_visit 0
	global sparetime_current_place sparetime_current_place_ref reprod_partner civ_state
	global spt_bath_disapp stt_maxsearch_range
	global stt_bthciv_0 stt_bthciv_Mittelalterbad stt_bthciv_Industriebad stt_bthciv_Luxusbad
	set max_search_range [sparetime_searchrange]
	set half_search_range [expr {$max_search_range*0.5}]
	set pl [sparetime this queryrect bath -$max_search_range -$half_search_range $max_search_range $half_search_range]
	log "searching for bathsites: found ($pl)"
	if {$pl==0} {set pl ""}
	set plist {}
	foreach place $pl {
		if {[get_prod_pack $place]} {continue}
		if {![get_buildupstate $place] || [rm150_bath_first_seat $place]==-1} {
			continue
		}
		if {[vector_dist [get_pos this] [get_pos $place]]<5.0} {
			set pathcosts 0.0
		} else {
			set pathcosts [expr {abs([get_posx this]-[get_posx $place])+abs([get_posy this]-[get_posy $place])*2.0}]
			//if {$pathcosts>$max_search_range} {continue}
		}
		if {$reprod_partner&&[obj_valid $reprod_partner]} {
			if {$place == [call_method $reprod_partner get_sparetime_place]} {
				set pathcosts [expr {$pathcosts*0.5}]
			}
		}
		set disappointment [hmax 0.0 [expr {$civ_state-[subst \$stt_bthciv_[get_objclass $place]]}]]
		set judgement [expr {$pathcosts/$stt_maxsearch_range + 10*$disappointment}]
		log "[get_objname this]: [get_objname $place] bath-jd ($judgement) ($disappointment)"
		lappend plist [list $place $judgement $disappointment]
	}
	if {$plist==""} {
		set spt_bath_disapp [expr {$civ_state - $stt_bthciv_0}]
	} else {
		set entry [lindex [lsort -index 1 -real $plist] 0]
		set spt_bath_disapp [lindex $entry 2]
		set place [lindex $entry 0]
		set seat [rm150_bath_first_seat $place]
		if {$seat<0} {return}
		rm150_bath_claim $place $seat
		global sparetime_seat
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
		set_objworkicons this [get_objclass $place]
		tasklist_add this "set_objworkicons this"
	}
	//	tasklist_add this "play_anim sitdown_bath"
}
$with
proc rm151_bath_candidates {{diagnose 0}} {
	set range [sparetime_searchrange]
	set half [expr {$range*0.5}]
	set found [sparetime this queryrect bath -$range -$half $range $half]
	set result {}
	if {$diagnose} {catch {rm122d_log RM151_BATH_SEARCH "range=$range found=[list $found]"}}
	foreach place $found {
		if {!$place || ![obj_valid $place]} {continue}
		if {![get_buildupstate $place] || [get_prod_pack $place]} {
			if {$diagnose} {catch {rm122d_log RM151_BATH_REJECT "ref=$place reason=unbuilt_or_packed"}}
			continue
		}
		if {[catch {set seat [rm150_bath_first_seat $place]} err]} {
			catch {rm122d_log RM151_BATH_SEARCH_ERROR "ref=$place error=[list $err]"}
			continue
		}
		if {$diagnose} {catch {rm122d_log RM151_BATH_CANDIDATE "ref=$place native=[prod_guest guestfree $place] seat=$seat occupants=[list [prod_guest guestget $place 0] [prod_guest guestget $place 1] [prod_guest guestget $place 2]]"}}
		if {$seat>=0} {lappend result $place}
	}
	return $result
}
proc rm151_bath_available {} {
	global rm151_bath_retry
	if {![info exists rm151_bath_retry]} {set rm151_bath_retry 0}
	if {[gettime]<$rm151_bath_retry} {return 0}
	if {[llength [rm151_bath_candidates 1]]} {return 1}
	set rm151_bath_retry [expr {[gettime]+10.0}]
	return 0
}
proc sparetime_bth_start {} {
	global rm142_bath_action_done_in_visit rm151_bath_retry has_bathed
	global sparetime_current_place sparetime_current_place_ref sparetime_seat reprod_partner civ_state
	global spt_bath_disapp stt_maxsearch_range
	global stt_bthciv_0 stt_bthciv_Mittelalterbad stt_bthciv_Industriebad stt_bthciv_Luxusbad
	rm150_bath_queue_leave
	set rm142_bath_action_done_in_visit 0
	set has_bathed 0
	set plist {}
	foreach place [rm151_bath_candidates 1] {
		if {[vector_dist [get_pos this] [get_pos $place]]<5.0} {
			set pathcosts 0.0
		} else {
			set pathcosts [expr {abs([get_posx this]-[get_posx $place])+abs([get_posy this]-[get_posy $place])*2.0}]
		}
		if {$reprod_partner&&[obj_valid $reprod_partner] && $place==[call_method $reprod_partner get_sparetime_place]} {set pathcosts [expr {$pathcosts*0.5}]}
		set disappointment [hmax 0.0 [expr {$civ_state-[subst \$stt_bthciv_[get_objclass $place]]}]]
		set judgement [expr {$pathcosts/$stt_maxsearch_range + 10*$disappointment}]
		lappend plist [list $place $judgement $disappointment]
	}
	foreach entry [lsort -index 1 -real $plist] {
		set place [lindex $entry 0]
		set seat [rm150_bath_first_seat $place]
		if {$seat<0} {continue}
		if {![rm150_bath_claim $place $seat]} {continue}
		set spt_bath_disapp [lindex $entry 2]
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
		set_objworkicons this [get_objclass $place]
		tasklist_add this "set_objworkicons this"
		return
	}
	set spt_bath_disapp [expr {$civ_state-$stt_bthciv_0}]
	set rm151_bath_retry [expr {[gettime]+10.0}]
	set has_bathed 5
	catch {rm122d_log RM151_BATH_START_FAILED "candidates=[list $plist] retry=$rm151_bath_retry"}
}
$end

$start
$replace
		if {[rm150_bath_seat_free $place $target]} {
			rm150_bath_claim $place $target
			rm150_bath_queue_leave
$with
		if {[rm150_bath_seat_free $place $target] && [rm150_bath_claim $place $target]} {
			rm150_bath_queue_leave
$end

$start
$replace
		sparetime_check_in 0
		set has_bathed 5
		return
	}
	set place $sparetime_current_place_ref
$with
		catch {rm122d_log RM151_BATH_INVALID "ref=$sparetime_current_place_ref seat=$sparetime_seat step=$has_bathed"}
		sparetime_check_in 0
		set has_bathed 5
		return
	}
	set place $sparetime_current_place_ref
$end

$start
$replace
			rm150_bath_claim $place $target
			set has_bathed 2
			walk_dummy $place [prod_guest getlink $place $target]
			catch {rm122d_log RM150_BATH_SECOND_DIRECT "ref=$place target=$target"}
$with
			if {[rm150_bath_claim $place $target]} {
				set has_bathed 2
				walk_dummy $place [prod_guest getlink $place $target]
				catch {rm122d_log RM150_BATH_SECOND_DIRECT "ref=$place target=$target"}
			} else {set has_bathed 5}
$end

$start
$replace
		if {$target>=0} {
			rm150_bath_claim $place $target
			walk_dummy $place [prod_guest getlink $place $target]
$with
		if {$target>=0 && [rm150_bath_claim $place $target]} {
			walk_dummy $place [prod_guest getlink $place $target]
$end

$start
$replace
			set has_bathed 5
			return
		}
		# Preserve original animation sequence
$with
			catch {rm122d_log RM151_BATH_LOST_SEAT "ref=$place seat=$sparetime_seat step=$has_bathed"}
			set has_bathed 5
			return
		}
		# Preserve original animation sequence
$end

$start
$replace
		if {[sparetime_bth_anim $place $sparetime_seat]} {set has_bathed 5; return}
$with
		if {[catch {sparetime_bth_anim $place $sparetime_seat} err] || $err!=0} {
			catch {rm122d_log RM151_BATH_ANIM_FAIL "ref=$place seat=$sparetime_seat error=[list $err]"}
			set has_bathed 5
			return
		}
$end

$start
$replace
	} else {
		catch {rm122d_log RM142_BATH_VISIT_INCOMPLETE "step=$has_bathed action_done=$rm142_bath_action_done_in_visit desire=$spt_bath_desire"}
	}
	set has_bathed 0
$with
	} else {
		global rm151_bath_retry
		if {!$rm142_bath_visit_completed} {
			set rm151_bath_retry [expr {[gettime]+10.0}]
			if {[lsearch -exact $sparetime_future bth]<0} {lappend sparetime_future bth}
		}
		catch {rm122d_log RM142_BATH_VISIT_INCOMPLETE "step=$has_bathed action_done=$rm142_bath_action_done_in_visit desire=$spt_bath_desire"}
	}
	set has_bathed 0
$end

$start
$replace
proc rm150_bath_queue {place seat} {
	set var ::rm150_bath_fifo$seat
	set q {}
	catch {set q [obj_eval $place [list set $var]]}
	set valid {}
	set now [gettime]
	foreach entry $q {
		set who [lindex $entry 0]
		if {$who && [obj_valid $who] && [lindex $entry 1]>$now} {lappend valid $entry}
	}
	obj_eval $place [list set $var $valid]
	return $valid
}
proc rm150_bath_queue_leave {} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until
	if {[info exists rm150_wait_bath] && $rm150_wait_bath && [obj_valid $rm150_wait_bath]} {
		set q [rm150_bath_queue $rm150_wait_bath $rm150_wait_seat]
		set keep {}
		foreach entry $q {if {[lindex $entry 0]!=[get_ref this]} {lappend keep $entry}}
		obj_eval $rm150_wait_bath [list set ::rm150_bath_fifo$rm150_wait_seat $keep]
	}
	set rm150_wait_bath 0
	set rm150_wait_seat -1
	set rm150_wait_until 0
}
proc rm150_bath_seat_free {place seat} {
	if {[prod_guest guestget $place $seat]} {return 0}
	set q [rm150_bath_queue $place $seat]
	return [expr {[llength $q]==0 || [lindex [lindex $q 0] 0]==[get_ref this]}]
}
$with
# RM152: use numeric-returning building methods instead of obj_eval output.
proc rm150_bath_queue_leave {} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until
	if {[info exists rm150_wait_bath] && $rm150_wait_bath && [obj_valid $rm150_wait_bath]} {
		call_method $rm150_wait_bath rm152_bath_fifo_leave $rm150_wait_seat [get_ref this]
	}
	set rm150_wait_bath 0
	set rm150_wait_seat -1
	set rm150_wait_until 0
}
proc rm150_bath_seat_free {place seat} {
	if {[prod_guest guestget $place $seat]} {return 0}
	set head [call_method $place rm152_bath_fifo_head $seat]
	return [expr {$head==0 || $head==[get_ref this]}]
}
$end

$start
$replace
	set q [rm150_bath_queue $place $target]
	lappend q [list [get_ref this] $rm150_wait_until]
	obj_eval $place [list set ::rm150_bath_fifo$target $q]
$with
	call_method $place rm152_bath_fifo_join $target [get_ref this] $rm150_wait_until
$end

$start
$replace
			catch {rm122d_log RM151_BATH_SEARCH_ERROR "ref=$place error=[list $err]"}
$with
			set detail $::errorInfo
			catch {rm122d_log RM151_BATH_SEARCH_ERROR "ref=$place error=[list $err] trace=[list [string map [list "\n" " | " "\r" ""] $detail]]"}
$end

$start
$replace
		catch {rm122d_log RM142_BATH_VISIT_INCOMPLETE "step=$has_bathed action_done=$rm142_bath_action_done_in_visit desire=$spt_bath_desire"}
$with
		rm153_fail bath incomplete_visit
		catch {rm122d_log RM142_BATH_VISIT_INCOMPLETE "step=$has_bathed action_done=$rm142_bath_action_done_in_visit desire=$spt_bath_desire"}
$end

$start
$replace
	if {$has_bathed==0 || $has_bathed==2} {
		if {$has_bathed==0} {set next 1} else {set next 5}
$with
	# A pending animation must have run its completion callback before the next dispatcher loop.
	if {$has_bathed==3 || $has_bathed==4} {
		catch {rm122d_log RM154_BATH_CALLBACK_MISSING "ref=$place seat=$sparetime_seat step=$has_bathed tasks=[tasklist_cnt this]"}
		set has_bathed 5
		return
	}
	if {$has_bathed==0 || $has_bathed==2} {
		if {$has_bathed==0} {set pending 3} else {set pending 4}
$end

$start
$replace
		if {[catch {sparetime_bth_anim $place $sparetime_seat} err] || $err!=0} {
$with
		set has_bathed $pending
		catch {rm122d_log RM154_BATH_ANIM_START "ref=$place seat=$sparetime_seat step=$pending"}
		if {[catch {sparetime_bth_anim $place $sparetime_seat} err] || $err!=0} {
$end

$start
$replace
		set has_bathed $next
	}
}
proc sparetime_bth_anim
$with
	}
}
proc sparetime_bth_anim
$end

$start
$replace
	if {$firstcmd==0} {tasklist_add this "rm142_bath_action_complete $link"}
	return 0
$with
	if {$firstcmd} {return 1}
	tasklist_add this [list rm142_bath_action_complete $link $place]
	return 0
$end

$start
$replace
proc rm142_bath_action_complete {link} {
$with
proc rm142_bath_action_complete {link {expected_place 0}} {
$end

$start
$replace
	global sparetime_current_place
	sparetime_update_quality "bth" $sparetime_current_place
$with
	global sparetime_current_place sparetime_current_place_ref sparetime_seat has_bathed current_occupation
	# Optional expected_place keeps old savegame callbacks callable; new callbacks verify their claim.
	set validsteps {3 4}
	if {!$expected_place} {set expected_place $sparetime_current_place_ref;set validsteps {1 3 4 5}}
	if {$current_occupation!="bth" || !$expected_place || $sparetime_current_place_ref!=$expected_place || ![obj_valid $expected_place] || $sparetime_seat!=$link || [prod_guest guestget $expected_place $link]!=[get_ref this] || [lsearch -exact $validsteps $has_bathed]<0} {
		catch {rm122d_log RM154_BATH_CALLBACK_REJECT "expected=$expected_place ref=$sparetime_current_place_ref seat=$sparetime_seat link=$link step=$has_bathed"}
		return
	}
	set oldstep $has_bathed
	sparetime_update_quality "bth" $sparetime_current_place
$end

$start
$replace
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
$with
	catch {rm122d_log RM142_BATH_ACTION_COMPLETE "kind=$what seat=$link bath=$rm142_bathed_this_shift toilet=$rm142_toilet_this_shift desire=$spt_bath_desire"}
	if {$oldstep==3} {set has_bathed 1}
	if {$oldstep==4} {set has_bathed 5}
	catch {rm122d_log RM154_BATH_ANIM_DONE "ref=$expected_place seat=$link oldstep=$oldstep step=$has_bathed"}
$end

$start
$replace
	set sparetime_reservation 0
	if {$sparetime_current_place_ref} {
		if {[obj_valid $sparetime_current_place_ref]} {
			prod_guest guestremove
$with
	set sparetime_reservation 0
	if {$sparetime_current_place_ref} {
		catch {
			global current_occupation has_bathed
			if {$current_occupation=="bth"} {
				set caller root
				if {[info level]>1} {set caller [info level -1]}
				rm122d_log RM154_BATH_RELEASE "ref=$sparetime_current_place_ref seat=$sparetime_seat step=$has_bathed requested=$placeref caller=[list $caller]"
			}
		}
		if {[obj_valid $sparetime_current_place_ref]} {
			prod_guest guestremove
$end

$start
$replace
	rm150_bath_queue_leave
	# RM142: engine has_bathed is a within-visit step
$with
	catch {rm122d_log RM154_BATH_END "ref=$sparetime_current_place_ref seat=$sparetime_seat step=$has_bathed action_done=$rm142_bath_action_done_in_visit"}
	rm150_bath_queue_leave
	# RM142: engine has_bathed is a within-visit step
$end

$start
$replace
proc rm150_bath_wait_join {place target} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until sparetime_seat myref
	rm150_bath_queue_leave
$with
# RM155: only Mittelalterbad toilet -> shower requires the real waiting seat.
# via state: 1 = wait for physical seat; 2 = walking; 3 = arrived.
proc rm155_bath_via_poll {place} {
	global rm155_bath_via sparetime_current_place_ref sparetime_seat has_bathed
	if {$rm155_bath_via==1} {
		# Only the head of the existing shower FIFO may take the intermediate seat.
		if {[call_method $place rm152_bath_fifo_head 1]!=[get_ref this] || [prod_guest guestget $place 2]} {wait_time 1;return 0}
		if {![rm150_bath_claim $place 2]} {wait_time 1;return 0}
		set rm155_bath_via 2
		set dummy [prod_guest getlink $place 2]
		catch {rm155_bath_walk_diag $place $dummy via_start}
		set result [walk_dummy $place $dummy]
		catch {rm122d_log RM163_BATH_WALK_RESULT "phase=via ref=$place seat=2 result=[list $result]"}
		if {[lsearch -exact {true 1} $result]<0} {
			catch {rm122d_log RM155_BATH_VIA_FAIL "ref=$place reason=walk_start"}
			rm150_bath_queue_leave;set has_bathed 5
		}
		return 0
	}
	if {$sparetime_current_place_ref!=$place || $sparetime_seat!=2 || [prod_guest guestget $place 2]!=[get_ref this] || ($rm155_bath_via==2 && [get_walkresult this]!=4)} {
		catch {rm122d_log RM155_BATH_VIA_FAIL "ref=$place reason=not_arrived_or_lost_seat step=$rm155_bath_via walk=[get_walkresult this]"}
		rm150_bath_queue_leave;set has_bathed 5;return 0
	}
	if {$rm155_bath_via==2} {
		set rm155_bath_via 3
		catch {rm155_bath_walk_diag $place [prod_guest getlink $place 2] via_arrived}
	}
	return 1
}
proc rm155_bath_walk_diag {place dummy phase} {
	catch {rm122d_log RM155_BATH_ROUTE "phase=$phase ref=$place class=[get_objclass $place] dummy=$dummy pos=[list [get_pos this]] dest=[list [vector_add [get_pos $place] [get_linkpos $place $dummy]]] walk=[get_walkresult this]"}
}
proc rm150_bath_wait_join {place target {via 0}} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until sparetime_seat myref rm155_bath_via
	rm150_bath_queue_leave
	set rm155_bath_via $via
$end

$start
$replace
	if {![prod_guest guestget $place 2]} {
		if {[rm150_bath_claim $place 2]} {walk_dummy $place [prod_guest getlink $place 2]}
	}
	catch {rm122d_log RM150_BATH_WAIT_JOIN
$with
	if {!$via && ![prod_guest guestget $place 2]} {
		if {[rm150_bath_claim $place 2]} {walk_dummy $place [prod_guest getlink $place 2]}
	}
	if {$via} {catch {rm122d_log RM155_BATH_VIA_JOIN "ref=$place target=$target until=$rm150_wait_until"}}
	catch {rm122d_log RM150_BATH_WAIT_JOIN
$end

$start
$replace
proc rm150_bath_queue_leave {} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until
	if {[info exists rm150_wait_bath]
$with
proc rm150_bath_queue_leave {} {
	global rm150_wait_bath rm150_wait_seat rm150_wait_until rm155_bath_via
	set rm155_bath_via 0
	if {[info exists rm150_wait_bath]
$end

$start
$replace
	global rm150_wait_bath rm150_wait_seat rm150_wait_until myref
	if {$has_bathed>=5}
$with
	global rm150_wait_bath rm150_wait_seat rm150_wait_until myref rm155_bath_via
	if {$has_bathed>=5}
$end

$start
$replace
		if {[rm150_bath_seat_free $place $target] && [rm150_bath_claim $place $target]} {
			rm150_bath_queue_leave
			set has_bathed 2
			walk_dummy $place [prod_guest getlink $place $target]
$with
		# Existing saves may already be in a middle-bath shower queue.
		if {![info exists rm155_bath_via] || !$rm155_bath_via} {
			if {$target==1 && [get_objclass $place]=="Mittelalterbad"} {
				set rm155_bath_via 1
				if {$sparetime_current_place_ref==$place && $sparetime_seat==2 && [prod_guest guestget $place 2]==[get_ref this]} {set rm155_bath_via 2}
			}
		}
		if {[info exists rm155_bath_via] && $rm155_bath_via && ![rm155_bath_via_poll $place]} {return}
		if {[rm150_bath_seat_free $place $target] && [rm150_bath_claim $place $target]} {
			set via 0
			if {[info exists rm155_bath_via]} {set via $rm155_bath_via}
			rm150_bath_queue_leave
			set has_bathed 2
			if {$via} {catch {rm155_bath_walk_diag $place [prod_guest getlink $place $target] via_shower}}
			walk_dummy $place [prod_guest getlink $place $target]
$end

$start
$replace
		set target [expr {1-$sparetime_seat}]
		if {[rm150_bath_seat_free $place $target]} {
$with
		set target [expr {1-$sparetime_seat}]
		if {$target==1 && [get_objclass $place]=="Mittelalterbad"} {
			rm150_bath_wait_join $place $target 1
			return
		}
		if {[rm150_bath_seat_free $place $target]} {
$end

$start
$replace
	set sparetime_reservation 0
	if {$sparetime_current_place_ref} {
		catch {
			global current_occupation has_bathed
$with
	set sparetime_reservation 0
	if {$sparetime_current_place_ref} {
		catch {global sparetime_fun_mode;if {$sparetime_fun_mode=="home"} {rm155_home_trace release $sparetime_current_place_ref $sparetime_seat "requested=$placeref"}}
		catch {
			global current_occupation has_bathed
$end

$start
$replace
catch {global sparetime_fun_mode;if {$sparetime_fun_mode=="home"} {rm155_home_trace release $sparetime_current_place_ref $sparetime_seat "requested=$placeref"}}
$with
catch {global sparetime_fun_mode;if {$sparetime_fun_mode=="home"} {rm155_home_trace release $sparetime_current_place_ref $sparetime_seat "requested=$placeref";rm156_home_cleanup $sparetime_current_place_ref $sparetime_seat check_in}}
$end

$start
$replace
proc rm150_bath_queue_leave {} {
$with
# RM157: external approaches never reserve one of the three native guest slots.
proc rm157_bath_inbound_leave {} {
	global rm157_bath_inbound_ref rm157_bath_inbound_pos rm157_bath_inbound_arrived
	if {[info exists rm157_bath_inbound_ref] && $rm157_bath_inbound_ref} {
		set place $rm157_bath_inbound_ref
		catch {if {[obj_valid $place]} {call_method $place rm157_bath_inbound leave [get_ref this]}}
		catch {rm122d_log RM157_BATH_EXTERNAL_LEAVE "ref=$place arrived=$rm157_bath_inbound_arrived"}
	}
	set rm157_bath_inbound_ref 0
	set rm157_bath_inbound_pos {}
	set rm157_bath_inbound_arrived 0
}
proc rm157_bath_valid {place} {
	return [expr {$place && [obj_valid $place] && [get_buildupstate $place] && ![get_prod_pack $place]}]
}
proc rm157_bath_external_join {place} {
	global rm157_bath_inbound_ref rm157_bath_inbound_pos rm157_bath_inbound_arrived
	if {![rm157_bath_valid $place] || [call_method $place rm157_bath_inbound count]>=2} {return 0}
	set center [get_pos $place]
	# Native free-floor search, different near points; avoid all three building dummies.
	set nearlist [list [get_pos this]]
	foreach delta {{-5 0 -5} {5 0 -5} {-5 0 5} {5 0 5} {0 0 -7} {0 0 7}} {
		lappend nearlist [vector_add $center $delta]
	}
	foreach near $nearlist {
		if {[catch {set pos [get_place -center $center -rect -6 -8 6 8 -except this -nearpos $near]}]} {continue}
		if {[llength $pos]!=3 || [lindex $pos 0]<=0} {continue}
		set safe 1
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			if {[vector_dist $pos [vector_add $center [get_linkpos $place $dummy]]]<1.0} {set safe 0;break}
		}
		if {!$safe} {continue}
		if {![call_method $place rm157_bath_inbound join [get_ref this] $pos [expr {[gettime]+120.0}]]} {continue}
		set rm157_bath_inbound_ref $place
		set rm157_bath_inbound_pos $pos
		set rm157_bath_inbound_arrived 0
		catch {rm122d_log RM157_BATH_EXTERNAL_JOIN "ref=$place pos=[list $pos] from=[list [get_pos this]]"}
		return 1
	}
	catch {rm122d_log RM157_BATH_EXTERNAL_NO_POSITION "ref=$place"}
	return 0
}
proc rm157_bath_external_walk {place pos} {
	global rm157_bath_inbound_ref has_bathed
	if {$rm157_bath_inbound_ref!=$place || ![rm157_bath_valid $place] || ![call_method $place rm157_bath_inbound has [get_ref this]]} {
		rm157_bath_inbound_leave;set has_bathed 5;return
	}
	walk_pos $pos
}
# Check a resident that completed its first action but has not yet joined its second-action FIFO.
proc rm157_bath_first_external_seat {place} {
	set native [prod_guest guestfree $place]
	foreach seat [list $native 0 1] {
		if {$seat<0 || $seat>1 || ![rm150_bath_seat_free $place $seat]} {continue}
		set resident [prod_guest guestget $place [expr {1-$seat}]]
		if {$resident && [obj_valid $resident]} {
			set ready 0
			catch {set ready [call_method $resident rm157_bath_second_ready $place $seat]}
			if {$ready} {continue}
		}
		return $seat
	}
	return -1
}
proc rm157_bath_external_poll {} {
	global rm157_bath_inbound_ref rm157_bath_inbound_pos rm157_bath_inbound_arrived has_bathed
	if {![info exists rm157_bath_inbound_ref] || !$rm157_bath_inbound_ref} {return 0}
	set place $rm157_bath_inbound_ref
	if {![rm157_bath_valid $place] || ![call_method $place rm157_bath_inbound has [get_ref this]]} {
		catch {rm122d_log RM157_BATH_EXTERNAL_END "ref=$place reason=timeout_or_unavailable arrived=$rm157_bath_inbound_arrived"}
		rm157_bath_inbound_leave;set has_bathed 5;return 1
	}
	if {!$rm157_bath_inbound_arrived} {
		if {[get_walkresult this]!=4 || [vector_dist [get_pos this] $rm157_bath_inbound_pos]>1.2 || ![call_method $place rm157_bath_inbound arrive [get_ref this] {} [expr {[gettime]+30.0}]]} {
			catch {rm122d_log RM157_BATH_EXTERNAL_END "ref=$place reason=not_arrived walk=[get_walkresult this]"}
			rm157_bath_inbound_leave;set has_bathed 5;return 1
		}
		set rm157_bath_inbound_arrived 1
		catch {rm122d_log RM157_BATH_EXTERNAL_ARRIVED "ref=$place pos=[list [get_pos this]]"}
	}
	if {[call_method $place rm157_bath_inbound head]==[get_ref this]} {
		# Internal action FIFOs and a resident already ready to switch take priority.
		set seat [rm157_bath_first_external_seat $place]
		if {$seat>=0 && [rm150_bath_claim $place $seat]} {
			rm157_bath_inbound_leave
			catch {rm122d_log RM157_BATH_EXTERNAL_ADMIT "ref=$place seat=$seat"}
			walk_dummy $place [prod_guest getlink $place $seat]
			return 1
		}
	}
	wait_time 1
	return 1
}
proc rm150_bath_queue_leave {} {
$end

$start
$replace
	set rm155_bath_via 0
	if {[info exists rm150_wait_bath]
$with
	rm157_bath_inbound_leave
	set rm155_bath_via 0
	if {[info exists rm150_wait_bath]
$end

$start
$replace
		if {$seat>=0} {lappend result $place}
$with
		if {[call_method $place rm157_bath_inbound count]<2} {lappend result $place}
$end

$start
$replace
		set seat [rm150_bath_first_seat $place]
		if {$seat<0} {continue}
		if {![rm150_bath_claim $place $seat]} {continue}
		set spt_bath_disapp [lindex $entry 2]
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this "walk_dummy $place $dummy"
$with
		if {![rm157_bath_external_join $place]} {continue}
		set spt_bath_disapp [lindex $entry 2]
		global rm157_bath_inbound_pos
		tasklist_add this [list rm157_bath_external_walk $place $rm157_bath_inbound_pos]
$end

$start
$replace
	if {[info exists rm150_wait_bath] && $rm150_wait_bath} {
		set place $rm150_wait_bath
$with
	if {[rm157_bath_external_poll]} {return}
	if {[info exists rm150_wait_bath] && $rm150_wait_bath} {
		set place $rm150_wait_bath
$end

$start
$replace
		if {[obj_valid $sparetime_current_place_ref]} {
			prod_guest guestremove $sparetime_current_place_ref [get_ref this]
$with
		if {[obj_valid $sparetime_current_place_ref]} {
			catch {rm157_sport_cleanup $sparetime_current_place_ref check_in}
			prod_guest guestremove $sparetime_current_place_ref [get_ref this]
$end

$start
$replace
proc rm157_bath_inbound_leave {} {
$with
# RM158: every engine method invocation uses explicit scalar arguments.
# Return -1 for a technical failure; never mistake it for a successful join.
proc rm158_bath_fault {phase place detail} {
	global rm151_bath_retry
	set retry [expr {[gettime]+20.0}]
	if {![info exists rm151_bath_retry] || $rm151_bath_retry<$retry} {set rm151_bath_retry $retry}
	catch {rm122d_log RM158_BATH_ERROR "phase=$phase ref=$place error=[list [string map [list "\n" " | " "\r" ""] $detail]] retry=$rm151_bath_retry"}
	return -1
}
proc rm158_bath_call {place op who x y z until} {
	if {[catch {set result [call_method $place rm157_bath_inbound $op $who $x $y $z $until]} err]} {
		return [rm158_bath_fault $op $place $err]
	}
	if {![regexp {^[0-9]+$} $result]} {return [rm158_bath_fault $op $place "invalid method result: [list $result]"]}
	if {($op=="count" && $result>2) || ([lsearch -exact {has join leave arrive} $op]>=0 && $result>1)} {
		return [rm158_bath_fault $op $place "out of range result: $result"]
	}
	return $result
}
proc rm158_bath_stop {phase place detail} {
	global has_bathed
	rm158_bath_fault $phase $place $detail
	catch {rm157_bath_inbound_leave}
	set has_bathed 5
}
proc rm157_bath_inbound_leave {} {
$end

$start
$replace
catch {if {[obj_valid $place]} {call_method $place rm157_bath_inbound leave [get_ref this]}}
$with
catch {if {[obj_valid $place]} {rm158_bath_call $place leave [get_ref this] 0 0 0 0}}
$end

$start
$replace
if {![rm157_bath_valid $place] || [call_method $place rm157_bath_inbound count]>=2} {return 0}
$with
if {![rm157_bath_valid $place]} {return 0}
	set count [rm158_bath_call $place count 0 0 0 0 0]
	if {$count<0 || $count>=2} {return 0}
$end

$start
$replace
if {[catch {set pos [get_place -center $center -rect -6 -8 6 8 -except this -nearpos $near]}]} {continue}
$with
if {[catch {set pos [get_place -center $center -rect -6 -8 6 8 -except this -nearpos $near]} err]} {
			rm158_bath_fault get_place $place $err
			return 0
		}
$end

$start
$replace
if {![call_method $place rm157_bath_inbound join [get_ref this] $pos [expr {[gettime]+120.0}]]} {continue}
$with
set joined [rm158_bath_call $place join [get_ref this] [lindex $pos 0] [lindex $pos 1] [lindex $pos 2] [expr {[gettime]+120.0}]]
		if {$joined<0} {return 0}
		if {$joined!=1} {continue}
$end

$start
$replace
	if {$rm157_bath_inbound_ref!=$place || ![rm157_bath_valid $place] || ![call_method $place rm157_bath_inbound has [get_ref this]]} {
		rm157_bath_inbound_leave;set has_bathed 5;return
	}
	walk_pos $pos
$with
	if {[catch {
		if {$rm157_bath_inbound_ref!=$place || ![rm157_bath_valid $place] || [rm158_bath_call $place has [get_ref this] 0 0 0 0]!=1} {
			rm157_bath_inbound_leave;set has_bathed 5
		} else {
			catch {rm122d_log RM158_BATH_WALK_START "ref=$place pos=[list $pos]"}
			set result [walk_pos $pos]
			catch {rm122d_log RM163_BATH_WALK_RESULT "phase=external ref=$place result=[list $result]"}
			if {[lsearch -exact {true 1} $result]<0} {error "walk_pos returned failure: [list $result]"}
		}
	} err]} {rm158_bath_stop walk $place $err}
$end

$start
$replace
			set ready 0
			catch {set ready [call_method $resident rm157_bath_second_ready $place $seat]}
			if {$ready} {continue}
$with
			if {[catch {set ready [call_method $resident rm157_bath_second_ready $place $seat]} err]} {
				rm158_bath_fault second_ready $place $err
				continue
			}
			if {$ready!="0" && $ready!="1"} {rm158_bath_fault second_ready $place "invalid result: [list $ready]";continue}
			if {$ready} {continue}
$end

$start
$replace
if {![rm157_bath_valid $place] || ![call_method $place rm157_bath_inbound has [get_ref this]]} {
$with
if {![rm157_bath_valid $place] || [rm158_bath_call $place has [get_ref this] 0 0 0 0]!=1} {
$end

$start
$replace
![call_method $place rm157_bath_inbound arrive [get_ref this] {} [expr {[gettime]+30.0}]]
$with
[rm158_bath_call $place arrive [get_ref this] 0 0 0 [expr {[gettime]+30.0}]]!=1
$end

$start
$replace
if {[call_method $place rm157_bath_inbound head]==[get_ref this]} {
$with
set head [rm158_bath_call $place head 0 0 0 0 0]
	if {$head<0} {rm157_bath_inbound_leave;set has_bathed 5;return 1}
	if {$head==[get_ref this]} {
$end

$start
$replace
			walk_dummy $place [prod_guest getlink $place $seat]
			return 1
		}
	}
	wait_time 1
$with
			set result [walk_dummy $place [prod_guest getlink $place $seat]]
			catch {rm122d_log RM163_BATH_WALK_RESULT "phase=admit ref=$place seat=$seat result=[list $result]"}
			if {[lsearch -exact {true 1} $result]<0} {rm158_bath_stop admit_walk $place "walk_dummy returned failure: [list $result]"}
			return 1
		}
	}
	wait_time 1
$end

$start
$replace
if {[call_method $place rm157_bath_inbound count]<2} {lappend result $place}
$with
set count [rm158_bath_call $place count 0 0 0 0 0]
		if {$diagnose && $count>=0} {catch {rm122d_log RM158_BATH_INBOUND_COUNT "ref=$place count=$count"}}
		if {$count>=0 && $count<2} {lappend result $place}
$end

$start
$replace
	if {[llength [rm151_bath_candidates 1]]} {return 1}
	set rm151_bath_retry [expr {[gettime]+10.0}]
$with
	if {[catch {set candidates [rm151_bath_candidates 1]} err]} {
		rm158_bath_fault candidates 0 $err
		return 0
	}
	if {[llength $candidates]} {return 1}
	# Do not shorten a technical-error cooldown.
	set retry [expr {[gettime]+10.0}]
	if {$rm151_bath_retry<$retry} {set rm151_bath_retry $retry}
$end

$start
$replace
proc sparetime_bth_start {} {
	global rm142_bath_action_done_in_visit rm151_bath_retry has_bathed
$with
proc sparetime_bth_start {} {
	if {[catch {rm158_bath_start_impl} err]} {
		catch {tasklist_clear this}
		rm158_bath_stop start 0 $err
	}
}
proc rm158_bath_start_impl {} {
	global rm142_bath_action_done_in_visit rm151_bath_retry has_bathed
$end

$start
$replace
	set spt_bath_disapp [expr {$civ_state-$stt_bthciv_0}]
	set rm151_bath_retry [expr {[gettime]+10.0}]
	set has_bathed 5
$with
	set spt_bath_disapp [expr {$civ_state-$stt_bthciv_0}]
	set retry [expr {[gettime]+10.0}]
	if {![info exists rm151_bath_retry] || $rm151_bath_retry<$retry} {set rm151_bath_retry $retry}
	set has_bathed 5
$end

$start
$replace
if {[rm157_bath_external_poll]} {return}
$with
if {[catch {set handled [rm157_bath_external_poll]} err]} {
		rm158_bath_stop poll 0 $err
		return
	}
	if {$handled} {return}
$end

$start
$replace
			set rm151_bath_retry [expr {[gettime]+10.0}]
			if {[lsearch -exact $sparetime_future bth]<0}
$with
			set retry [expr {[gettime]+10.0}]
			if {![info exists rm151_bath_retry] || $rm151_bath_retry<$retry} {set rm151_bath_retry $retry}
			if {[lsearch -exact $sparetime_future bth]<0}
$end

$start
$replace
		if {[llength $pos]!=3 || [lindex $pos 0]<=0} {continue}
		set safe 1
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			if {[vector_dist $pos [vector_add $center [get_linkpos $place $dummy]]]<1.0} {set safe 0;break}
		}
		if {!$safe} {continue}
		set joined [rm158_bath_call $place join [get_ref this] [lindex $pos 0] [lindex $pos 1] [lindex $pos 2] [expr {[gettime]+120.0}]]
		if {$joined<0} {return 0}
		if {$joined!=1} {continue}
$with
		# RM159: same minimum length and positive X test as the Theater.
		# Keep the raw result in the diagnostic, use only XYZ for the scalar queue and distance checks.
		catch {rm122d_log RM159_BATH_POSITION_RAW "ref=$place center=[list $center] near=[list $near] raw=[list [string map [list "\n" " | " "\r" ""] $pos]]"}
		if {!([llength $pos]>=3 && [lindex $pos 0]>0)} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=invalid_position length=[llength $pos]"}
			continue
		}
		set pos [lrange $pos 0 2]
		set safe 1
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			set dest [vector_add $center [get_linkpos $place $dummy]]
			set dist [vector_dist $pos $dest]
			if {$dist<1.0} {
				catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=near_dummy seat=$seat dummy=$dummy pos=[list $pos] dest=[list $dest] distance=$dist"}
				set safe 0;break
			}
		}
		if {!$safe} {continue}
		set joined [rm158_bath_call $place join [get_ref this] [lindex $pos 0] [lindex $pos 1] [lindex $pos 2] [expr {[gettime]+120.0}]]
		if {$joined<0} {return 0}
		if {$joined!=1} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=join_refused pos=[list $pos]"}
			continue
		}
		catch {rm122d_log RM159_BATH_POSITION_ACCEPT "ref=$place pos=[list $pos]"}
$end

$start
$replace
	# Native free-floor search, different near points; avoid all three building dummies.
	set nearlist [list [get_pos this]]
	foreach delta {{-5 0 -5} {5 0 -5} {-5 0 5} {5 0 5} {0 0 -7} {0 0 7}} {
		lappend nearlist [vector_add $center $delta]
	}
	foreach near $nearlist {
		if {[catch {set pos [get_place -center $center -rect -6 -8 6 8 -except this -nearpos $near]} err]} {
			rm158_bath_fault get_place $place $err
			return 0
		}
		# RM159: same minimum length and positive X test as the Theater.
		# Keep the raw result in the diagnostic, use only XYZ for the scalar queue and distance checks.
		catch {rm122d_log RM159_BATH_POSITION_RAW "ref=$place center=[list $center] near=[list $near] raw=[list [string map [list "\n" " | " "\r" ""] $pos]]"}
		if {!([llength $pos]>=3 && [lindex $pos 0]>0)} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=invalid_position length=[llength $pos]"}
			continue
		}
		set pos [lrange $pos 0 2]
$with
	# RM160: disjoint lateral search strips, as in native asymmetric get_place rectangles.
	# X is the horizontal world coordinate; the second coordinate is the floor level.
	# Derive the inner boundaries from all three native dummies, not just the building center.
	if {[catch {
		set cx [lindex $center 0]
		set left 0.0
		set right 0.0
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			set dest [vector_add $center [get_linkpos $place $dummy]]
			set dx [expr {[lindex $dest 0]-$cx}]
			if {$dx<$left} {set left $dx}
			if {$dx>$right} {set right $dx}
		}
		# At least 2 units from center and 1.5 beyond the extreme dummy.
		set left [expr {$left-1.5}]
		if {$left>-2.0} {set left -2.0}
		set right [expr {$right+1.5}]
		if {$right<2.0} {set right 2.0}
		set lnear [list [expr {$left-4.0}] $left]
		set rnear [list $right [expr {$right+4.0}]]
		set lfar [list [expr {$left-8.0}] [expr {$left-4.0}]]
		set rfar [list [expr {$right+4.0}] [expr {$right+8.0}]]
		set near [get_pos this]
		if {[lindex $near 0]<=$cx} {
			set rects [list $lnear $rnear $lfar $rfar]
		} else {
			set rects [list $rnear $lnear $rfar $lfar]
		}
	} err]} {
		rm158_bath_fault search_bounds $place $err
		return 0
	}
	catch {rm122d_log RM160_BATH_SEARCH_BOUNDS "ref=$place center=[list $center] rects=[list $rects]"}
	foreach bounds $rects {
		set xmin [lindex $bounds 0]
		set xmax [lindex $bounds 1]
		set rect [list $xmin -8 $xmax 8]
		if {[catch {set pos [get_place -center $center -rect $xmin -8 $xmax 8 -except this -nearpos $near]} err]} {
			rm158_bath_fault get_place $place $err
			return 0
		}
		# RM159: same minimum length and positive X test as the Theater.
		catch {rm122d_log RM159_BATH_POSITION_RAW "ref=$place center=[list $center] near=[list $near] rect=[list $rect] raw=[list [string map [list "\n" " | " "\r" ""] $pos]]"}
		if {!([llength $pos]>=3 && [lindex $pos 0]>0)} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=invalid_position rect=[list $rect] length=[llength $pos]"}
			continue
		}
		set pos [lrange $pos 0 2]
		# Do not accept an engine result in the central exclusion zone or outside this strip.
		set dx [expr {[lindex $pos 0]-$cx}]
		if {$dx<$xmin || $dx>$xmax} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=outside_rect rect=[list $rect] pos=[list $pos] dx=$dx"}
			continue
		}
$end

$start
$replace
proc rm157_bath_external_join {place} {
	global rm157_bath_inbound_ref rm157_bath_inbound_pos rm157_bath_inbound_arrived
	if {![rm157_bath_valid $place]} {return 0}
	set count [rm158_bath_call $place count 0 0 0 0 0]
	if {$count<0 || $count>=2} {return 0}
	set center [get_pos $place]
	# RM160: disjoint lateral search strips, as in native asymmetric get_place rectangles.
	# X is the horizontal world coordinate; the second coordinate is the floor level.
	# Derive the inner boundaries from all three native dummies, not just the building center.
	if {[catch {
		set cx [lindex $center 0]
		set left 0.0
		set right 0.0
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			set dest [vector_add $center [get_linkpos $place $dummy]]
			set dx [expr {[lindex $dest 0]-$cx}]
			if {$dx<$left} {set left $dx}
			if {$dx>$right} {set right $dx}
		}
		# At least 2 units from center and 1.5 beyond the extreme dummy.
		set left [expr {$left-1.5}]
		if {$left>-2.0} {set left -2.0}
		set right [expr {$right+1.5}]
		if {$right<2.0} {set right 2.0}
		set lnear [list [expr {$left-4.0}] $left]
		set rnear [list $right [expr {$right+4.0}]]
		set lfar [list [expr {$left-8.0}] [expr {$left-4.0}]]
		set rfar [list [expr {$right+4.0}] [expr {$right+8.0}]]
		set near [get_pos this]
		if {[lindex $near 0]<=$cx} {
			set rects [list $lnear $rnear $lfar $rfar]
		} else {
			set rects [list $rnear $lnear $rfar $lfar]
		}
	} err]} {
		rm158_bath_fault search_bounds $place $err
		return 0
	}
	catch {rm122d_log RM160_BATH_SEARCH_BOUNDS "ref=$place center=[list $center] rects=[list $rects]"}
	foreach bounds $rects {
		set xmin [lindex $bounds 0]
		set xmax [lindex $bounds 1]
		set rect [list $xmin -8 $xmax 8]
		if {[catch {set pos [get_place -center $center -rect $xmin -8 $xmax 8 -except this -nearpos $near]} err]} {
			rm158_bath_fault get_place $place $err
			return 0
		}
		# RM159: same minimum length and positive X test as the Theater.
		catch {rm122d_log RM159_BATH_POSITION_RAW "ref=$place center=[list $center] near=[list $near] rect=[list $rect] raw=[list [string map [list "\n" " | " "\r" ""] $pos]]"}
		if {!([llength $pos]>=3 && [lindex $pos 0]>0)} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=invalid_position rect=[list $rect] length=[llength $pos]"}
			continue
		}
		set pos [lrange $pos 0 2]
		# Do not accept an engine result in the central exclusion zone or outside this strip.
		set dx [expr {[lindex $pos 0]-$cx}]
		if {$dx<$xmin || $dx>$xmax} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=outside_rect rect=[list $rect] pos=[list $pos] dx=$dx"}
			continue
		}
		set safe 1
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			set dest [vector_add $center [get_linkpos $place $dummy]]
			set dist [vector_dist $pos $dest]
			if {$dist<1.0} {
				catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=near_dummy seat=$seat dummy=$dummy pos=[list $pos] dest=[list $dest] distance=$dist"}
				set safe 0;break
			}
		}
		if {!$safe} {continue}
		set joined [rm158_bath_call $place join [get_ref this] [lindex $pos 0] [lindex $pos 1] [lindex $pos 2] [expr {[gettime]+120.0}]]
		if {$joined<0} {return 0}
		if {$joined!=1} {
			catch {rm122d_log RM159_BATH_POSITION_REJECT "ref=$place reason=join_refused pos=[list $pos]"}
			continue
		}
		catch {rm122d_log RM159_BATH_POSITION_ACCEPT "ref=$place pos=[list $pos]"}
		set rm157_bath_inbound_ref $place
		set rm157_bath_inbound_pos $pos
		set rm157_bath_inbound_arrived 0
		catch {rm122d_log RM157_BATH_EXTERNAL_JOIN "ref=$place pos=[list $pos] from=[list [get_pos this]]"}
		return 1
	}
	catch {rm122d_log RM157_BATH_EXTERNAL_NO_POSITION "ref=$place"}
	return 0
}
$with
proc rm157_bath_external_join {place} {
	global rm157_bath_inbound_ref rm157_bath_inbound_pos rm157_bath_inbound_arrived
	if {![rm157_bath_valid $place]} {return 0}
	set count [rm158_bath_call $place count 0 0 0 0 0]
	if {$count<0 || $count>=2} {return 0}
	set center [get_pos $place]
	# RM164: compact randomized approach zones. Keep the native A/B query forms.
	# X is the horizontal world coordinate; the second coordinate is the floor level.
	if {[catch {
		set cx [lindex $center 0]
		set left 0.0
		set right 0.0
		foreach seat {0 1 2} {
			set dummy [prod_guest getlink $place $seat]
			set dest [vector_add $center [get_linkpos $place $dummy]]
			set dx [expr {[lindex $dest 0]-$cx}]
			if {$dx<$left} {set left $dx}
			if {$dx>$right} {set right $dx}
		}
		# At least 1.5 from the center, 1.2 beyond the extreme dummy; width 1.2.
		# The actual 1.0 dummy and guest distance checks below remain unchanged.
		set left [expr {$left-1.2}]
		if {$left>-1.5} {set left -1.5}
		set right [expr {$right+1.2}]
		if {$right<1.5} {set right 1.5}
		set lnear [list [expr {$left-1.2}] $left]
		set rnear [list $right [expr {$right+1.2}]]
		set near [get_pos this]
		if {[lindex $near 0]<=$cx} {
			set rects [list $lnear $rnear]
		} else {
			set rects [list $rnear $lnear]
		}
		set probes {}
		foreach bounds $rects {
			set xmin [lindex $bounds 0]
			set xmax [lindex $bounds 1]
			set mid [expr {($xmin+$xmax)/2.0}]
			# One random sample in each half; randomly choose which half is tried first.
			# Use the game's existing random command, not modern Tcl math functions.
			set offsets [list [expr {$xmin+[random 0.0 0.6]}] [expr {$mid+[random 0.0 0.6]}]]
			if {[random 1.0]<0.5} {set offsets [list [lindex $offsets 1] [lindex $offsets 0]]}
			set anchors {}
			foreach offset $offsets {
				set depth [random -0.75 0.75]
				set anchor [vector_add $center [list $offset 0 $depth]]
				lappend anchors $anchor
				lappend probes [list A $anchor $anchor 0 0.8 $xmin $xmax]
			}
			# B: same compact side band, no remote fallback. Prefer the approach side.
			if {$mid<0} {set radius [expr {-$left}]} else {set radius $right}
			lappend probes [list B $center [lindex $anchors 0] $radius [expr {$radius+1.2}] $xmin $xmax]
		}
	} err]} {
		rm158_bath_fault search_bounds $place $err
		return 0
	}
	catch {rm122d_log RM160_BATH_SEARCH_BOUNDS "ref=$place center=[list $center] rects=[list $rects] width=1.2 mode=random_close"}
	set candidates {}
	set failures {}
	set probeid 0
	# Execute ALL probes before changing any guest reservation or inbound list.
	foreach probe $probes {
		incr probeid
		foreach {method searchcenter nearpoint radius outer xmin xmax} $probe break
		if {[catch {
			if {$method=="A"} {
				set pos [get_place -center $searchcenter -circle $outer -except this -nearpos $nearpoint]
			} else {
				set pos [get_place -center $searchcenter -nearpos $nearpoint -mindist $radius -circle $outer -except this]
			}
		} err]} {
			lappend failures $err
			catch {rm122d_log RM162_BATH_PROBE_ERROR "ref=$place method=$method probe=$probeid center=[list $searchcenter] near=[list $nearpoint] mindist=$radius circle=$outer error=[list [string map [list "\n" " | " "\r" ""] $err]]"}
			continue
		}
		catch {rm122d_log RM162_BATH_PROBE_RAW "ref=$place method=$method probe=$probeid center=[list $searchcenter] near=[list $nearpoint] mindist=$radius circle=$outer xrange=[list [list $xmin $xmax]] raw=[list [string map [list "\n" " | " "\r" ""] $pos]]"}
		set reason {}
		# Theater's length/positive-X check; guard malformed engine results per probe.
		if {[catch {
			if {[llength $pos]<3} {
				set reason invalid_position
			} else {
				set pos [lrange $pos 0 2]
				foreach coord $pos {set numeric [expr {$coord+0.0}]}
				if {[lindex $pos 0]<=0} {
					set reason invalid_position
				} else {
					set dx [expr {[lindex $pos 0]-$cx}]
					set radial [vector_dist $pos $searchcenter]
					if {$dx<$xmin || $dx>$xmax} {
						set reason outside_xrange
					} elseif {$radial<$radius || $radial>$outer} {
						set reason outside_circle
					} else {
						foreach seat {0 1 2} {
							set dummy [prod_guest getlink $place $seat]
							set dest [vector_add $center [get_linkpos $place $dummy]]
							set dist [vector_dist $pos $dest]
							if {$dist<1.0} {set reason "near_dummy seat=$seat dummy=$dummy distance=$dist";break}
						}
					}
				}
			}
		} err]} {set reason "invalid_position error=[list $err]"}
		if {$reason!=""} {
			catch {rm122d_log RM162_BATH_PROBE_REJECT "ref=$place method=$method probe=$probeid reason=$reason pos=[list $pos]"}
			continue
		}
		lappend candidates [list $method $probeid $pos]
		catch {rm122d_log RM162_BATH_PROBE_CANDIDATE "ref=$place method=$method probe=$probeid pos=[list $pos]"}
	}
	# First geometry-valid, queue-compatible candidate wins: random A samples, then B on each side.
	# Queue join still performs the unchanged distance/capacity check against other guests.
	foreach candidate $candidates {
		foreach {method probeid pos} $candidate break
		set joined [rm158_bath_call $place join [get_ref this] [lindex $pos 0] [lindex $pos 1] [lindex $pos 2] [expr {[gettime]+120.0}]]
		if {$joined<0} {return 0}
		if {$joined!=1} {
			catch {rm122d_log RM162_BATH_PROBE_REJECT "ref=$place method=$method probe=$probeid reason=join_refused pos=[list $pos]"}
			continue
		}
		catch {rm122d_log RM159_BATH_POSITION_ACCEPT "ref=$place method=$method probe=$probeid pos=[list $pos]"}
		set rm157_bath_inbound_ref $place
		set rm157_bath_inbound_pos $pos
		set rm157_bath_inbound_arrived 0
		catch {rm122d_log RM157_BATH_EXTERNAL_JOIN "ref=$place pos=[list $pos] from=[list [get_pos this]]"}
		return 1
	}
	if {[llength $failures]} {rm158_bath_fault get_place $place [lindex $failures 0]}
	catch {rm122d_log RM157_BATH_EXTERNAL_NO_POSITION "ref=$place candidates=[llength $candidates] errors=[llength $failures]"}
	return 0
}
$end

$start
$replace
proc sparetime_eat_start {} {
$with
# RM 1.0.2: trace eating, without changing nutrition or leisure priorities.
proc rm102_food_trace {event {detail {}}} {
    # RM104: disabled in this long-running pannier test; no gameplay changes.
    return
    global rm102_food_recent rm102_food_icon
    if {[catch {
        set now [gettime]
        if {$event == "EAT_START"} {set rm102_food_recent $now}
        set active 0
        catch {set active [expr {$::current_occupation == "eat" || $::current_wish_occupation == "eat"}]}
        if {$event != "SATIATED_SKIP" && !$active && (![info exists rm102_food_recent] || $now < $rm102_food_recent || $now-$rm102_food_recent > 180) && (![info exists rm102_food_icon] || !$rm102_food_icon)} {return}
        set fields {}
        foreach var {current_plan current_occupation current_wish_occupation sparetime_is_on sparetime_initialize sparetime_goal sparetime_mingoal sparetime_goal_reached sparetime_first_option sparetime_future sparetime_emergency sparetime_eat_item sparetime_eat_mode sparetime_eat_count sparetime_current_place sparetime_current_place_ref sparetime_seat sparetime_reservation current_lock_obj current_tool_item current_workplace current_worktask current_workclass sparetime_fun_mode idletimeout rm102_food_icon} {
            set value ?
            catch {set value [uplevel #0 [list set $var]]}
            lappend fields $var $value
        }
        foreach {key cmd} {state {state_get this} nutrition {get_attrib this atr_Nutrition} alertness {get_attrib this atr_Alertness} mood {get_attrib this atr_Mood} remaining {get_remaining_sparetime this} walk {get_walkresult this} pos {get_pos this} autoschedule {get_prodautoschedule this} tasks {tasklist_cnt this} native_disabled {get_disable_old_autoprod}} {
            set value ?
            catch {set value [eval $cmd]}
            lappend fields $key $value
        }
        set queue {}
        catch {for {set i 0} {$i < [tasklist_cnt this] && $i < 20} {incr i} {lappend queue [tasklist_get this $i]}}
        lappend fields queue $queue
        set inv {}
        catch {foreach item [inv_list this] {if {[obj_valid $item]} {lappend inv [list $item [get_objclass $item]]}}}
        lappend fields inventory $inv
        set itemfields {}
        catch {if {[obj_valid $::sparetime_eat_item]} {set itemfields [list ref $::sparetime_eat_item class [get_objclass $::sparetime_eat_item] locked [get_lock $::sparetime_eat_item] in_inventory [inv_find_obj this $::sparetime_eat_item]]}}
        lappend fields food_item $itemfields
        set seatowner ?
        catch {if {[obj_valid $::sparetime_current_place_ref] && $::sparetime_seat>=0} {set seatowner [prod_guest guestget $::sparetime_current_place_ref $::sparetime_seat]}}
        lappend fields seatowner $seatowner
        if {$event == "SPARE_TICK" || $event == "WORK_IDLE" || $event == "EAT_LOOP" || $event == "SATIATED_SKIP"} {
            # Ignore continuously changing nutrition/position for rate limiting.
            set sig [list $event $detail]
            foreach var {current_occupation current_wish_occupation sparetime_goal sparetime_eat_item sparetime_current_place_ref current_workplace rm102_food_icon} {catch {lappend sig [uplevel #0 [list set $var]]}}
            set sigvar rm102_food_sig_$event
            set timevar rm102_food_lastlog_$event
            global $sigvar $timevar
            if {[info exists $sigvar] && [info exists $timevar] && [set $sigvar]==$sig && $now >= [set $timevar] && $now-[set $timevar]<15} {return}
            set $sigvar $sig
            set $timevar $now
        }
        set line [list RM103E t $now gnome [get_ref this] name [get_objname this] event $event detail $detail fields $fields]
    }]} {return}
    foreach path {RevisedMorale_1.0_DIAG.txt} {
        if {![catch {set fd [open $path a]; puts $fd $line; close $fd}]} {return}
    }
}
# Clear the icon synchronously on exit, even if the queued reset was cancelled.
proc rm102_food_clear {reason {force 0}} {
    global rm102_food_icon
    if {!$force && (![info exists rm102_food_icon] || !$rm102_food_icon)} {return}
    catch {rm102_food_trace ICON_CLEAR [list reason $reason]}
    if {![catch {set_objworkicons this}]} {set rm102_food_icon 0}
}

proc sparetime_eat_start {} {
$end

$start
$replace
proc sparetime_eat_start {} {
$with
proc sparetime_eat_start {} {
	catch {rm102_food_trace EAT_START}
$end

$start
$replace
		set_objworkicons this [get_objclass $eat_item]
		tasklist_add this "tasklist_add this {set_objworkicons this}"
$with
		set_objworkicons this [get_objclass $eat_item]
		set ::rm102_food_icon 1
		tasklist_add this "tasklist_add this {rm102_food_clear queued}"
$end

$start
$replace
		set sparetime_eat_item $eat_item
		lock_item $sparetime_eat_item
$with
		set sparetime_eat_item $eat_item
		lock_item $sparetime_eat_item
		catch {rm102_food_trace FOOD_SELECTED [list item $eat_item mode $eat_mode]}
$end

$start
$replace
proc sparetime_eat_loop {} {
$with
proc sparetime_eat_loop {} {
	catch {rm102_food_trace EAT_LOOP}
$end

$start
$replace
proc sparetime_eat_end {} {
	global sparetime_disappointment sparetime_eat_item
$with
proc sparetime_eat_end {} {
	global sparetime_disappointment sparetime_eat_item
	catch {rm102_food_trace EAT_END}
	catch {rm102_food_clear eat_end 1}
$end

$start
$replace
proc sparetime_consume {item itemtype} {
$with
proc sparetime_consume {item itemtype} {
	catch {rm102_food_trace CONSUME [list item $item type $itemtype]}
$end

$start
$replace
proc sparetime_eat {item mode} {
$with
proc sparetime_eat {item mode} {
	catch {rm102_food_trace MEAL_QUEUE [list item $item mode $mode]}
$end

$start
$replace
		log "eatcheck!=eatstart (ende)";return false
$with
		catch {rm102_food_trace NO_FOOD}
		log "eatcheck!=eatstart (ende)";return false
$end

$start
$replace
set rm142_bath_visit_completed 1
	set rm142_bath_priority 0
	# Keep bth in future
$with
set rm142_bath_visit_completed 1
	rm182_success bath
	set rm142_bath_priority 0
	# Keep bth in future
$end

$start
$replace
proc rm151_bath_available {} {
$with
proc rm151_bath_available {} {
    if {[rm182_blocked bath]} {return 0}
$end

$start
$replace
proc sparetime_eat_start {} {
$with
# RM189: finish one already committed unit; never select another unit here.
proc rm189_owned_meal {} {
    global current_occupation sparetime_eat_item sparetime_eatclasses
    if {$current_occupation!="eat" || !$sparetime_eat_item} {return 0}
    if {![obj_valid $sparetime_eat_item]} {return 0}
    if {[lsearch -exact $sparetime_eatclasses [get_objclass $sparetime_eat_item]]<0} {return 0}
    return [expr {[inv_find_obj this $sparetime_eat_item]>=0}]
}
proc rm189_pending_kind {} {
    global current_occupation sparetime_fun_mode sparetime_current_place_ref
    # Apply only to the local player, preserve the AI's original scheduling.
    if {[get_owner this]!=[get_local_player]} {return ""}
    if {[rm189_owned_meal]} {return food}
    if {$current_occupation!="fun" || $sparetime_fun_mode!="place"} {return ""}
    set place $sparetime_current_place_ref
    if {!$place || ![obj_valid $place]} {return ""}
    if {![get_buildupstate $place] || [get_prod_pack $place]} {return ""}
    set cls [get_objclass $place]
    if {$cls!="Bar" && $cls!="Theater"} {return ""}
    if {$cls=="Theater" && [call_method $place get_inactive]} {return ""}
    set kind ""
    if {[catch {set kind [call_method $place rm189_pending [get_ref this]]}]} {return ""}
    return $kind
}
proc rm189_task_protected {} {
    global rm189_unit current_occupation sparetime_fun_mode sparetime_current_place_ref
    if {[get_owner this]!=[get_local_player]} {return 0}
    if {[info exists rm189_unit] && [llength $rm189_unit]==4 && $current_occupation=="fun" && $sparetime_fun_mode=="place"} {
        set kind [lindex $rm189_unit 0]
        set ref [lindex $rm189_unit 1]
        if {($kind=="beer" || $kind=="theater") && $ref==$sparetime_current_place_ref && [obj_valid $ref] && [get_buildupstate $ref] && ![get_prod_pack $ref]} {return 1}
    }
    set pending [rm189_pending_kind]
    return [expr {$pending=="beer" || $pending=="theater_cheer"}]
}
proc rm189_continue_unit {} {
    set kind [rm189_pending_kind]
    switch -- $kind {
        food {sparetime_eat_loop;return 1}
        beer - theater_cheer {sparetime_fun_loop;return 1}
        theater_watch {
            # Critical hunger may interrupt WATCHING, not a started applause batch.
            if {[get_attrib this atr_Nutrition]<0.20 && [sparetime_eat_check]} {return 0}
            sparetime_fun_loop
            return 1
        }
    }
    return 0
}
# Compact completion trace, not the old Bar/meal diagnostics. A step is counted
# only on the following task, after the native animation returned control.
proc rm189_log {event kind ref count expected} {
    catch {
        if {[get_owner this]==[get_local_player]} {
            set fd [open RevisedMorale_1.0_DIAG.txt a]
            set line [list RM10L t [gettime] actor [get_ref this] name [get_objname this] event $event kind $kind ref $ref completed $count expected $expected mood [get_attrib this atr_Mood] food [get_attrib this atr_Nutrition]]
            catch {puts $fd $line}
            catch {close $fd}
        }
    }
}
proc rm189_unit_abort {kind} {
    global rm189_unit
    if {![info exists rm189_unit] || [llength $rm189_unit]!=4} {return}
    if {$kind!="any" && [lindex $rm189_unit 0]!=$kind} {return}
    catch {rm189_log UNIT_INTERRUPTED [lindex $rm189_unit 0] [lindex $rm189_unit 1] [lindex $rm189_unit 2] [lindex $rm189_unit 3]}
    set rm189_unit {}
}
proc rm189_unit_begin {kind ref expected} {
    global rm189_unit
    rm189_unit_abort any
    set rm189_unit [list $kind $ref 0 $expected]
}
proc rm189_unit_step {kind ref} {
    global rm189_unit
    if {![info exists rm189_unit] || [llength $rm189_unit]!=4} {return}
    if {[lindex $rm189_unit 0]!=$kind || [lindex $rm189_unit 1]!=$ref} {return}
    set count [expr {[lindex $rm189_unit 2]+1}]
    set rm189_unit [lreplace $rm189_unit 2 2 $count]
}
proc rm189_unit_done {kind ref} {
    global rm189_unit
    if {![info exists rm189_unit] || [llength $rm189_unit]!=4} {return}
    if {[lindex $rm189_unit 0]!=$kind || [lindex $rm189_unit 1]!=$ref} {return}
    set event UNIT_INCOMPLETE
    if {[lindex $rm189_unit 2]==[lindex $rm189_unit 3]} {set event UNIT_COMPLETED}
    rm189_log $event $kind $ref [lindex $rm189_unit 2] [lindex $rm189_unit 3]
    set rm189_unit {}
}

proc sparetime_eat_start {} {
$end

$start
$replace
	if {[lsearch [inv_list this] $sparetime_eat_item]!=-1} {
		if {$sparetime_current_place_ref} {
$with
	if {[lsearch [inv_list this] $sparetime_eat_item]!=-1} {
        set rm189_ground_meal 0
		if {$sparetime_current_place_ref} {
$end

$start
$replace
		if {$sparetime_reservation} {
			if {[call_method $sparetime_current_place_ref ask_for_seat]} {
$with
		if {$sparetime_reservation && $sparetime_current_place_ref} {
			if {[call_method $sparetime_current_place_ref ask_for_seat]} {
$end

$start
$replace
				if {[get_attrib this atr_Nutrition]<0.2} {
					sparetime_check_in 0
					fincr sparetime_disappointment $stt_dst_eatplace
				} else {
					sparetime_eat_wait
					return
				}
			}
		}
		if {!$sparetime_current_place_ref} {
$with
                if {[get_owner this]==[get_local_player] && [rm189_owned_meal]} {
                    # No seat: eat the acquired portion on the ground instead
                    # of holding the occupation indefinitely while waiting.
                    sparetime_check_in 0
                    fincr sparetime_disappointment $stt_dst_eatplace
                    set rm189_ground_meal 1
                } elseif {[get_attrib this atr_Nutrition]<0.2} {
					sparetime_check_in 0
					fincr sparetime_disappointment $stt_dst_eatplace
				} else {
					sparetime_eat_wait
					return
				}
			}
		}
		if {!$sparetime_current_place_ref && !$rm189_ground_meal} {
$end

$start
$replace
proc sparetime_eat_end {} {
	global sparetime_disappointment sparetime_eat_item
$with
proc sparetime_eat_end {} {
    catch {rm189_unit_abort food}
	global sparetime_disappointment sparetime_eat_item
$end

$start
$replace
	set food [get_objclass $item]
	sparetime_check_prtn
	global stt_eatgain_$food
$with
	set food [get_objclass $item]
	sparetime_check_prtn
    rm189_unit_begin food $item 4
	global stt_eatgain_$food
$end

$start
$replace
				tasklist_add this "add_attrib this atr_Nutrition $affect;add_attrib this atr_Mood $maffect"
			}
			tasklist_add this "change_tool 0;play_anim standup"
$with
				tasklist_add this "add_attrib this atr_Nutrition $affect;add_attrib this atr_Mood $maffect;rm189_unit_step food $item"
			}
			tasklist_add this "change_tool 0;play_anim standup"
$end

$start
$replace
				tasklist_add this "add_attrib this atr_Nutrition $affect;add_attrib this atr_Mood $maffect"
			}
			tasklist_add this "change_tool 0;play_anim standup_chair;set sparetime_disappointment 0.0"
$with
				tasklist_add this "add_attrib this atr_Nutrition $affect;add_attrib this atr_Mood $maffect;rm189_unit_step food $item"
			}
			tasklist_add this "change_tool 0;play_anim standup_chair;set sparetime_disappointment 0.0"
$end

$start
$replace
			tasklist_add this "play_anim cleanfloorstop;set sparetime_disappointment 0.0"
		}
		"table" {
$with
			tasklist_add this "play_anim cleanfloorstop;set sparetime_disappointment 0.0"
            tasklist_add this "rm189_unit_done food $item"
		}
		"table" {
$end

$start
$replace
			tasklist_add this "change_tool 0;play_anim standup_chair;set sparetime_disappointment 0.0"
		}
	}
}
proc sparetime_consume
$with
			tasklist_add this "change_tool 0;play_anim standup_chair;set sparetime_disappointment 0.0"
            tasklist_add this "rm189_unit_done food $item"
		}
	}
}
proc sparetime_consume
$end

$start
$replace
proc rm189_continue_unit {} {
    set kind [rm189_pending_kind]
    switch -- $kind {
$with
proc rm189_continue_unit {} {
    global at_Hi at_Nu at_Al at_Mo
    set kind [rm189_pending_kind]
    if {$kind==""} {return 0}
    set at_Hi [get_attrib this atr_Hitpoints]
    set at_Nu [get_attrib this atr_Nutrition]
    set at_Al [get_attrib this atr_Alertness]
    set at_Mo [get_attrib this atr_Mood]
    prod_gnome_state this sparetime
    switch -- $kind {
$end

$start
$replace
proc rm189_pending_kind {} {
$with
proc rm189_meal_active {} {
    global rm189_unit current_occupation
    if {$current_occupation!="eat"} {return 0}
    if {[rm189_owned_meal]} {return 1}
    return [expr {[info exists rm189_unit] && [llength $rm189_unit]==4 && [lindex $rm189_unit 0]=="food" && [tasklist_cnt this]>0}]
}
proc rm189_pending_kind {} {
$end

$start
$replace
    if {$cls=="Theater" && [call_method $place get_inactive]} {return ""}
    set kind ""
    if {[catch {set kind [call_method $place rm189_pending [get_ref this]]}]} {return ""}
    return $kind
$with
    set kind ""
    if {[catch {set kind [call_method $place rm189_pending [get_ref this]]}]} {return ""}
    if {$cls=="Theater" && [call_method $place get_inactive] && $kind!="theater_cheer"} {return ""}
    return $kind
$end

$start
$replace
proc rm189_log {event kind ref count expected} {
$with
proc rm190_trace {event ref detail} {
    catch {
        if {[get_owner this]==[get_local_player]} {
            set fd [open RevisedMorale_1.0_DIAG.txt a]
            catch {puts $fd [list RM10T t [gettime] actor [get_ref this] name [get_objname this] event $event ref $ref detail $detail mood [get_attrib this atr_Mood] food [get_attrib this atr_Nutrition]]}
            catch {close $fd}
        }
    }
}
proc rm190_visit_begin {ref} {
    global rm190_visit
    if {[get_owner this]!=[get_local_player]} {return}
    if {[info exists rm190_visit] && [llength $rm190_visit]==3 && [lindex $rm190_visit 0]==$ref} {return}
    set rm190_visit [list $ref [gettime] 0]
    rm190_trace THEATER_VISIT_BEGIN $ref [list visit [lindex $rm190_visit 1]]
}
proc rm190_batch_begin {ref cycle show anim gain} {
    global rm190_visit
    rm190_visit_begin $ref
    if {![info exists rm190_visit] || [llength $rm190_visit]!=3} {return}
    rm190_trace THEATER_BATCH_BEGIN $ref [list visit [lindex $rm190_visit 1] cheercnt $cycle show $show animation $anim gain $gain]
}
proc rm190_batch_done {ref} {
    global rm190_visit
    if {[get_owner this]!=[get_local_player]} {return}
    rm190_visit_begin $ref
    set n [expr {[lindex $rm190_visit 2]+1}]
    set rm190_visit [lreplace $rm190_visit 2 2 $n]
    rm190_trace THEATER_BATCH_DONE $ref [list visit [lindex $rm190_visit 1] completed_cycles $n expected_cycles 3]
}
proc rm190_visit_end {ref reason snapshot} {
    global rm190_visit
    if {![info exists rm190_visit] || [llength $rm190_visit]!=3 || [lindex $rm190_visit 0]!=$ref} {return}
    rm190_trace THEATER_VISIT_END $ref [list visit [lindex $rm190_visit 1] completed_cycles [lindex $rm190_visit 2] expected_cycles 3 reason $reason venue $snapshot]
    set rm190_visit {}
}
proc rm189_log {event kind ref count expected} {
    if {$kind!="theater"} {return}
$end

$start
$replace
    rm189_log $event $kind $ref [lindex $rm189_unit 2] [lindex $rm189_unit 3]
    set rm189_unit {}
$with
    rm189_log $event $kind $ref [lindex $rm189_unit 2] [lindex $rm189_unit 3]
    if {$kind=="theater" && $event=="UNIT_COMPLETED"} {catch {rm190_batch_done $ref}}
    set rm189_unit {}
$end

$start
$replace
proc rm189_continue_unit {} {
    global at_Hi at_Nu at_Al at_Mo
    set kind [rm189_pending_kind]
$with
# RM194: protect actual sleep below 60% only while regular leisure remains.
proc rm192_sleep_pending {} {
    global current_occupation is_sleeping
    if {[get_owner this]!=[get_local_player]} {return 0}
    if {$current_occupation!="slp" || ![info exists is_sleeping] || !$is_sleeping} {return 0}
    # Match the native sparetime_dispatch shift-end condition.
    if {[get_remaining_sparetime this]==0.0} {return 0}
    return [expr {[get_attrib this atr_Alertness]<0.60}]
}
proc rm192_sleep_trace {event reason} {
    global sparetime_current_place sparetime_current_place_ref
    catch {
        set fd [open RevisedMorale_1.0_DIAG.txt a]
        catch {puts $fd [list RM10S t [gettime] actor [get_ref this] name [get_objname this] event $event reason $reason alert [get_attrib this atr_Alertness] mood [get_attrib this atr_Mood] food [get_attrib this atr_Nutrition] health [get_attrib this atr_Hitpoints] place $sparetime_current_place ref $sparetime_current_place_ref remaining [get_remaining_sparetime this]]}
        catch {close $fd}
    }
}
proc rm192_sleep_release {reason} {
    global rm192_sleep_hold
    if {[info exists rm192_sleep_hold] && $rm192_sleep_hold==1} {
        catch {rm192_sleep_trace SLEEP_MIN_RELEASE $reason}
    }
    set rm192_sleep_hold 0
}
# RM193: a starving sleeper must actually switch to the native food path,
# not merely release the sleep minimum and fall back to the old planner.
proc rm193_food_rescue_active {} {
    global rm193_food_rescue current_occupation
    return [expr {[get_owner this]==[get_local_player] && [info exists rm193_food_rescue] && $rm193_food_rescue && $current_occupation=="eat"}]
}
proc rm193_food_rescue_finish {reason} {
    global rm193_food_rescue rm193_food_retry_after sparetime_goal sparetime_mingoal sparetime_goal_reached sparetime_emergency
    if {![info exists rm193_food_rescue] || !$rm193_food_rescue} {return}
    set rm193_food_rescue 0
    catch {rm192_sleep_trace SLEEP_HUNGER_RESULT $reason}
    if {$reason=="context_changed"} {return}
    if {$reason!="acquired"} {
        set rm193_food_retry_after [expr {[gettime]+30.0}]
        set sparetime_goal ""
        set sparetime_mingoal ""
        set sparetime_goal_reached 2
        set sparetime_emergency 0
    } else {
        set rm193_food_retry_after 0
    }
}
proc rm193_food_rescue_start {} {
    if {![rm193_food_rescue_active]} {return}
    # Do not synthesize food, change capacity, or bypass native pathfinding.
    if {[catch {sparetime_eat_start} result]} {
        rm193_food_rescue_finish [list start_error $result]
    }
}
proc rm193_food_rescue_boundary {} {
    global rm193_food_rescue
    if {![info exists rm193_food_rescue] || !$rm193_food_rescue} {return}
    if {![rm193_food_rescue_active]} {
        rm193_food_rescue_finish context_changed
    } elseif {[rm189_owned_meal]} {
        # The established meal-completion protection takes over immediately.
        rm193_food_rescue_finish acquired
    } else {
        # Native selection/pickup finished without a meal. Do not loop here.
        rm193_food_rescue_finish no_meal_acquired
    }
}
proc rm193_sleep_to_food {detected life} {
    global rm193_food_rescue rm193_food_retry_after current_occupation current_wish_occupation
    global sparetime_goal sparetime_mingoal sparetime_goal_reached sparetime_emergency sparetime_emchange_initial sparetime_eat_item at_Nu
    catch {rm192_sleep_trace SLEEP_HUNGER_WAKE [list detected $detected life_threat $life]}
    rm192_sleep_release critical_food
    prod_gnome_state this sparetime
    sparetime_slp_end
    set current_occupation eat
    set current_wish_occupation eat
    set sparetime_eat_item 0
    set sparetime_goal "\$at_Nu- $at_Nu >=(0.20-$at_Nu)"
    set sparetime_mingoal ""
    set sparetime_goal_reached 0
    set sparetime_emergency 1
    set sparetime_emchange_initial 1
    set rm193_food_rescue 1
    # Native sleep-end animation runs first; the existing task dispatcher
    # then executes the food start/pickup even if regular leisure has ended.
    tasklist_add this "rm193_food_rescue_start"
    return 1
}
proc rm192_continue_sleep {} {
    global rm192_sleep_hold at_Hi at_Nu at_Al at_Mo rm193_food_retry_after current_occupation
    # Do not enqueue another sleep cycle or new sleep-to-food rescue after shift end.
    # Returning 0 leaves native sparetime_state_end in charge of waking the gnome.
    if {$current_occupation=="slp" && [get_remaining_sparetime this]==0.0} {
        rm192_sleep_release leisure_end
        return 0
    }
    if {![rm192_sleep_pending]} {
        if {[info exists rm192_sleep_hold] && $rm192_sleep_hold==1} {
            if {[get_attrib this atr_Alertness]>=0.60} {
                rm192_sleep_release reached
            } else {
                rm192_sleep_release context_changed
            }
        }
        return 0
    }
    # Let the existing emergency/illness logic decide if treatment or food is needed.
    set at_Hi [get_attrib this atr_Hitpoints]
    set at_Nu [get_attrib this atr_Nutrition]
    set at_Al [get_attrib this atr_Alertness]
    set at_Mo [get_attrib this atr_Mood]
    # Zero nutrition or very low nutrition plus poor health is life-threatening.
    # For that case, try native food selection once even if the quick query
    # found nothing: the selection routine can inspect kitchen offerings too.
    set life [expr {$at_Nu<=0.0 || ($at_Nu<=0.05 && $at_Hi<=0.25)}]
    set detected 0
    if {$at_Nu<0.20} {set detected [sparetime_eat_check]}
    set retry 1
    if {[info exists rm193_food_retry_after] && [gettime]<$rm193_food_retry_after && $rm193_food_retry_after-[gettime]<=30.0} {set retry 0}
    if {$life && $retry} {return [rm193_sleep_to_food $detected 1]}
    if {$at_Hi<0.97 && [sparetime_ill_check]} {
        rm192_sleep_release illness
        return 0
    }
    if {$detected} {
        if {$retry} {return [rm193_sleep_to_food 1 0]}
        # Recent failed pickup: permit ordinary decisions, no forced retry.
        rm192_sleep_release critical_food
        return 0
    }
    if {![info exists rm192_sleep_hold] || !$rm192_sleep_hold} {
        set rm192_sleep_hold 1
        catch {rm192_sleep_trace SLEEP_MIN_BEGIN below_minimum}
    }
    prod_gnome_state this sparetime
    # Native sleep loop retains bed validation, water checks and original gain.
    sparetime_slp_loop
    return 1
}
proc rm189_continue_unit {} {
    global at_Hi at_Nu at_Al at_Mo
    rm193_food_rescue_boundary
    if {[rm192_continue_sleep]} {return 1}
    set kind [rm189_pending_kind]
$end

$start
$replace
proc sparetime_slp_end {{finally 1}} {
	global sparetime_disapp_slp is_sleeping sparetime_disappointment sparetime_current_place
	global sparetime_seat
$with
proc sparetime_slp_end {{finally 1}} {
	global sparetime_disapp_slp is_sleeping sparetime_disappointment sparetime_current_place
	global sparetime_seat
    catch {rm192_sleep_release sleep_end}
$end

$start
$replace
    if {[rm192_continue_sleep]} {return 1}
    set kind [rm189_pending_kind]
$with
    if {[rm192_continue_sleep]} {return 1}
    if {[rm198_disco_continue]} {return 1}
    set kind [rm189_pending_kind]
$end

$start
$replace
    set pending [rm189_pending_kind]
    return [expr {$pending=="beer" || $pending=="theater_cheer"}]
$with
    if {[rm198_disco_min_active] && [rm198_disco_emergency]==""} {return 1}
    set pending [rm189_pending_kind]
    return [expr {$pending=="beer" || $pending=="theater_cheer"}]
$end

$start
$replace
proc sparetime_slp_start {} {
$with
proc rm199_sleep_entry_blocked {} {
    global current_occupation is_sleeping
    if {[get_owner this]!=[get_local_player]} {return 0}
    if {$current_occupation=="slp" && [info exists is_sleeping] && $is_sleeping} {return 0}
    return [expr {[get_attrib this atr_Alertness]>0.92}]
}
proc rm199_sleep_skip {reason} {
    global rm199_sleep_last_skip current_occupation current_wish_occupation
    set now [gettime]
    if {![info exists rm199_sleep_last_skip] || $now<$rm199_sleep_last_skip || $now-$rm199_sleep_last_skip>=30.0} {
        set rm199_sleep_last_skip $now
        rm198_trace RM10S SLEEP_ENTRY_BLOCKED [list reason $reason occupation $current_occupation wish $current_wish_occupation threshold 0.92]
    }
}
proc sparetime_slp_start {} {
$end

$start
$replace
	global sparetime_disapp_slp sparetime_disapp_rates stt_maxsearch_range sparetime_slp_mode
	set max_search_range [sparetime_searchrange]
$with
	global sparetime_disapp_slp sparetime_disapp_rates stt_maxsearch_range sparetime_slp_mode
    if {[rm199_sleep_entry_blocked]} {
        global current_occupation current_wish_occupation sparetime_goal sparetime_mingoal sparetime_goal_reached sparetime_emergency
        catch {rm199_sleep_skip direct_start}
        set current_occupation idle
        set current_wish_occupation fun
        set sparetime_goal ""
        set sparetime_mingoal ""
        set sparetime_goal_reached 2
        set sparetime_emergency 0
        return
    }
	set max_search_range [sparetime_searchrange]
$end

$start
$replace
proc rm192_sleep_trace {event reason} {
$with
proc rm192_sleep_trace {event reason} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm190_trace {event ref detail} {
$with
proc rm190_trace {event ref detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm189_log {event kind ref count expected} {
$with
proc rm189_log {event kind ref count expected} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm102_food_trace {event {detail {}}} {
$with
proc rm102_food_trace {event {detail {}}} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end
