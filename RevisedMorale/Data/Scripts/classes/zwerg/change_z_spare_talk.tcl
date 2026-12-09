$start
$replace
				set zp [expr {15-$myz}]
				set pos [get_place -center $mypos -rect -6 $zn 6 $zp -rimdist 2.5 -walldist 1 -except this -nearpos $mypos]
				tasklist_add this "walk_pos \{$pos\}"
				tasklist_add this "rotate_towards $talk_listener"
				incr talk_step
			} else {
$with
				set zp [expr {15-$myz}]
				set pos [get_place -center $mypos -rect -6 $zn 6 $zp -rimdist 2.5 -walldist 1 -except this -nearpos $mypos]
				tasklist_add this "walk_pos \{$pos\}"
				set_objworkicons this Zipfelmuetze
				tasklist_add this "set_objworkicons this"
				tasklist_add this "rotate_towards $talk_listener"
				incr talk_step
			} else {
$end
$start
$replace
				}
				// log "[get_objname this]: goes to \{$pos\} ([get_pos $talk_leader]) ($i)"
				tasklist_add this "walk_pos \{$pos\}"
			}
		}
		1 { ;# auf Gesprächspartner warten
$with
				}
				// log "[get_objname this]: goes to \{$pos\} ([get_pos $talk_leader]) ($i)"
				tasklist_add this "walk_pos \{$pos\}"
				set_objworkicons this Zipfelmuetze
				tasklist_add this "set_objworkicons this"
			}
		}
		1 { ;# auf Gesprächspartner warten
$end

$start
$replace
	if {!$self} {
		switch $sparetime_fun_mode {
			"place" {sparetime_place_end}
			"home" {sparetime_home_end}
$with
	if {!$self} {
		switch $sparetime_fun_mode {
			"place" {sparetime_place_end talk}
			"home" {sparetime_home_end}
$end

$start
$replace
	set glist [obj_query this -class Zwerg -owner own -range 10]
$with
	set glist [obj_query this -class Zwerg -owner own -range 30]
$end
$start
$replace
	global sparetime_fun_log
	//fun_log " spare_talk_find"
$with
	global sparetime_fun_log rm139_wait_for_ug
	if {$rm139_wait_for_ug} {return ""}
	//fun_log " spare_talk_find"
$end
$start
$replace
	global spt_talkfind_counter spt_talk_fail
	set spt_talk_urge "undef"
$with
	global spt_talkfind_counter spt_talk_fail rm139_talk_exchanged
	set rm139_talk_exchanged 0
	set spt_talk_urge "undef"
$end
$start
$replace
	global partner_preference_list reprod_partner talk_issue_history is_talking spt_talk_count
	set implant_issues [list]
	if {$spt_talk_count} {
		sparetime_fun_entry "talk"
	}
$with
	global partner_preference_list reprod_partner talk_issue_history is_talking spt_talk_count
	global rm139_talk_exchanged rm139_wait_for_ug spt_fun_stations
	set implant_issues [list]
	# RM139: at least one actual spoken turn by self OR a nearby partner.
	# Mere contact, approach or greeting is not credited.
	if {$spt_talk_count || $rm139_talk_exchanged} {
		sparetime_fun_entry "talk"
		set rm139_wait_for_ug 1
		catch {rm122d_log RM139_TALK_COMPLETE "spoken=$spt_talk_count listened=$rm139_talk_exchanged stations=$spt_fun_stations"}
	}
$end
$start
$replace
		incr spt_talk_count
		if {$spt_talk_count>3} {
$with
		incr spt_talk_count
		# Credit listeners only after real dialogue (not the approach/greeting).
		global rm139_talk_exchanged talk_partner
		set rm139_talk_exchanged 1
		foreach rm139_listener $talk_partner {
			if {[obj_valid $rm139_listener] && [get_objclass $rm139_listener]=="Zwerg" && [dist_between this $rm139_listener]<3.0} {
				call_method $rm139_listener rm139_mark_talk_heard
			}
		}
		if {$spt_talk_count>3} {
$end
$start
$replace
proc sparetime_talk_find {} {
$with
proc sparetime_talk_find {{searchrange 30}} {
$end
$start
$replace
	set glist [obj_query this -class Zwerg -owner own -range 30]
$with
	set glist [obj_query this -class Zwerg -owner own -range $searchrange]
$end

$start
$replace
		sparetime_fun_entry "talk"
		set rm139_wait_for_ug 1
		catch {rm122d_log RM139_TALK_COMPLETE "spoken=$spt_talk_count listened=$rm139_talk_exchanged stations=$spt_fun_stations"}
$with
		sparetime_fun_entry "talk"
		global rm141_talk_seen
		if {![info exists rm141_talk_seen]} {set rm141_talk_seen 0}
		if {!$rm141_talk_seen} {
			set rm141_talk_seen 1
			set rm139_wait_for_ug 1
			catch {rm122d_log RM141_TALK_LOCK "type=first_success"}
		} else {
			catch {rm122d_log RM141_TALK_LOCK "type=later_success_no_relock active=$rm139_wait_for_ug"}
		}
		catch {rm122d_log RM139_TALK_COMPLETE "spoken=$spt_talk_count listened=$rm139_talk_exchanged stations=$spt_fun_stations"}
$end

$start
$replace
	if {!$self} {
		switch $sparetime_fun_mode {
			"place" {sparetime_place_end talk}
$with
	if {!$self} {
		if {$sparetime_fun_mode=="place"} {
			catch {rm122d_log RM141_TALK_BYPASS "from=$starter lock=$rm139_wait_for_ug ref=$sparetime_current_place_ref"}
		}
		switch $sparetime_fun_mode {
			"place" {sparetime_place_end talk}
$end

$start
$replace
proc sparetime_talk_start {starter self} {
	global sparetime_fun_mode sparetime_talkanswer is_talking myref spt_talk_count
$with
proc sparetime_talk_start {starter self} {
	global sparetime_fun_mode sparetime_talkanswer is_talking myref spt_talk_count
	global sparetime_current_place_ref rm139_wait_for_ug
$end

$start
$replace
		catch {rm122d_log RM139_TALK_COMPLETE "spoken=$spt_talk_count listened=$rm139_talk_exchanged stations=$spt_fun_stations"}
	}
	foreach issue
$with
		catch {rm122d_log RM139_TALK_COMPLETE "spoken=$spt_talk_count listened=$rm139_talk_exchanged stations=$spt_fun_stations"}
	} else {
		rm153_fail talk incomplete_conversation
	}
	foreach issue
$end

$start
$replace
if {$rm139_wait_for_ug} {return ""}
	//fun_log " spare_talk_find"
	if {[lindex $sparetime_fun_history end]=="talk"} {return ""}
$with
if {$rm139_wait_for_ug && ![rm182_recovery_active]} {return ""}
	//fun_log " spare_talk_find"
	if {[lindex $sparetime_fun_history end]=="talk" && ![rm182_recovery_active]} {return ""}
$end

$start
$replace
	global spt_talkfind_counter spt_talk_fail rm139_talk_exchanged
	set rm139_talk_exchanged 0
$with
	global spt_talkfind_counter spt_talk_fail rm139_talk_exchanged
	set rm139_talk_exchanged 0
	rm195_talk_timer_clear
$end

$start
$replace
	global rm139_talk_exchanged rm139_wait_for_ug spt_fun_stations
	set implant_issues [list]
$with
	global rm139_talk_exchanged rm139_wait_for_ug spt_fun_stations
	rm195_talk_timer_clear
	set implant_issues [list]
$end

$start
$replace
proc sparetime_talk_loop {} {
$with
# RM195: limit only the first actual conversation in a leisure shift.
# Count from greeting/active dialogue, not the approach or waiting for a partner.
proc rm195_talk_shift_reset {} {
    global rm195_first_used rm195_talk_started
    set rm195_first_used 0
    set rm195_talk_started -1.0
}
proc rm195_talk_timer_clear {} {
    global rm195_talk_started
    set rm195_talk_started -1.0
}
proc rm195_talk_trace {event started} {
    catch {
        set fd [open RevisedMorale_1.0_DIAG.txt a]
        catch {puts $fd [list RM10C t [gettime] actor [get_ref this] name [get_objname this] event $event started $started elapsed [expr {[gettime]-$started}] mood [get_attrib this atr_Mood] remaining [get_remaining_sparetime this]]}
        close $fd
    }
}
proc rm195_talk_boundary {} {
    global current_occupation sparetime_fun_mode is_talking talk_step talk_partner
    global rm195_first_used rm195_talk_started rm141_talk_seen
    if {[get_owner this]!=[get_local_player] || $current_occupation!="fun" || $sparetime_fun_mode!="talk" || !$is_talking || $talk_partner==""} {return 0}
    if {$talk_step<2} {return 0}
    if {![info exists rm195_first_used]} {set rm195_first_used 0}
    if {![info exists rm195_talk_started]} {set rm195_talk_started -1.0}
    set now [gettime]
    if {$rm195_talk_started<0.0} {
        if {$rm195_first_used || ([info exists rm141_talk_seen] && $rm141_talk_seen)} {return 0}
        set rm195_first_used 1
        set rm195_talk_started $now
        rm195_talk_trace FIRST_TALK_BEGIN $now
        return 0
    }
    if {$now<$rm195_talk_started} {set rm195_talk_started $now; return 0}
    if {$now-$rm195_talk_started<30.0} {return 0}
    # Called only at action boundaries. Do not discard the relief of a phrase
    # whose last animation has already finished.
    if {[tasklist_cnt this] && [string match "sparetime_talk_relief *" [tasklist_get this 0]]} {return 0}
    rm195_talk_trace FIRST_TALK_LIMIT $rm195_talk_started
    tasklist_clear this
    speechicon this clear
    sparetime_talk_end
    return 1
}
proc sparetime_talk_loop {} {
$end

$start
$replace
	global myref willing_to_reprod reprod_partner spt_talk_count
	sparetime_check_prtn
$with
	global myref willing_to_reprod reprod_partner spt_talk_count
	if {[rm195_talk_boundary]} {return}
	sparetime_check_prtn
$end

$start
$replace
proc rm195_talk_shift_reset {} {
$with
# RM198: observational talk trace, including later conversations and peer endings.
proc rm198_leisure_phase {} {
    global rm198_shift_start rm198_shift_budget
    set rem [get_remaining_sparetime this]
    if {![info exists rm198_shift_start] || ![info exists rm198_shift_budget] || $rm198_shift_budget<=0} {return [list shift unknown remaining $rem fraction unknown third unknown]}
    set frac [expr {1.0-$rem/$rm198_shift_budget}]
    if {$frac<0} {set frac 0}
    set third [expr {int($frac*3)+1}]
    if {$third>3} {set third 3}
    return [list shift $rm198_shift_start budget $rm198_shift_budget remaining $rem fraction $frac third $third]
}
proc rm198_trace {tag event detail} {
    catch {
        if {[get_owner this]!=[get_local_player]} {return}
        set fd [open RevisedMorale_1.0_DIAG.txt a]
        catch {puts $fd [concat [list $tag t [gettime] actor [get_ref this] name [get_objname this] event $event detail $detail mood [get_attrib this atr_Mood] alert [get_attrib this atr_Alertness] food [get_attrib this atr_Nutrition] health [get_attrib this atr_Hitpoints]] [rm198_leisure_phase]]}
        catch {close $fd}
    }
}
proc rm198_talk_open {} {
    global rm198_talk_session rm198_talk_number rm198_talk_reason rm198_talk_peers
    global rm195_first_used rm195_talk_started rm141_talk_seen talk_partner
    if {[get_owner this]!=[get_local_player]} {return}
    if {[info exists rm198_talk_session] && [llength $rm198_talk_session]==5} {return}
    if {![info exists rm198_talk_number]} {set rm198_talk_number 0}
    incr rm198_talk_number
    set limit 1
    if {[info exists rm195_first_used] && $rm195_first_used} {set limit 0}
    if {[info exists rm141_talk_seen] && $rm141_talk_seen} {set limit 0}
    if {[info exists rm195_talk_started] && $rm195_talk_started>=0.0} {set limit 1}
    set rm198_talk_session [list [gettime] $rm198_talk_number $limit [get_attrib this atr_Mood] [get_remaining_sparetime this]]
    set rm198_talk_reason native_or_other
    set rm198_talk_peers $talk_partner
    rm198_trace RM10C TALK_BEGIN [list number $rm198_talk_number limit_eligible $limit partners $talk_partner start [lindex $rm198_talk_session 0]]
}
proc rm198_talk_cause {reason} {
    global rm198_talk_reason
    set rm198_talk_reason $reason
}
proc rm198_talk_peer {who cause action} {
    global rm198_talk_session rm198_talk_reason talk_partner
    if {![info exists rm198_talk_session] || [llength $rm198_talk_session]!=5} {return}
    set n [lindex $rm198_talk_session 1]
    rm198_trace RM10C TALK_PEER_END [list number $n limit_eligible [lindex $rm198_talk_session 2] peer $who cause $cause action $action partners $talk_partner elapsed [expr {[gettime]-[lindex $rm198_talk_session 0]}]]
    if {$action=="end_all" || ([llength $talk_partner]==1 && [lindex $talk_partner 0]==$who)} {set rm198_talk_reason [list peer $who $cause $action]}
}
proc rm198_talk_close {reason} {
    global rm198_talk_session rm198_talk_reason rm198_talk_peers talk_partner spt_talk_count rm139_talk_exchanged rm195_talk_started
    if {![info exists rm198_talk_session] || [llength $rm198_talk_session]!=5} {return}
    foreach {start n limit oldmood startrem} $rm198_talk_session break
    if {$reason=="native_or_other" && [info exists rm198_talk_reason]} {set reason $rm198_talk_reason}
    set own_timer 0
    if {[info exists rm195_talk_started] && $rm195_talk_started>=0.0} {set own_timer 1}
    rm198_trace RM10C TALK_END [list number $n limit_eligible $limit own_timer $own_timer start $start elapsed [expr {[gettime]-$start}] reason $reason partners_begin $rm198_talk_peers partners_end $talk_partner spoken $spt_talk_count exchanged $rm139_talk_exchanged mood_before $oldmood mood_delta [expr {[get_attrib this atr_Mood]-$oldmood}] remaining_begin $startrem]
    set rm198_talk_session {}
}
proc rm198_talk_shift_reset {} {
    global rm198_talk_session rm198_talk_number rm198_talk_reason rm198_shift_start rm198_shift_budget
    catch {rm198_talk_close shift_reset}
    set rm198_talk_session {};set rm198_talk_number 0;set rm198_talk_reason native_or_other
    set rm198_shift_start [gettime];set rm198_shift_budget [get_remaining_sparetime this]
    rm198_trace RM10C TALK_SHIFT_BEGIN [list budget $rm198_shift_budget]
}
proc rm195_talk_shift_reset {} {
$end

$start
$replace
	set rm139_talk_exchanged 0
	rm195_talk_timer_clear
$with
	catch {rm198_talk_close new_conversation}
	set rm139_talk_exchanged 0
	rm195_talk_timer_clear
$end

$start
$replace
    if {$talk_step<2} {return 0}
    if {![info exists rm195_first_used]}
$with
    if {$talk_step<2} {return 0}
    catch {rm198_talk_open}
    if {![info exists rm195_first_used]}
$end

$start
$replace
    rm195_talk_trace FIRST_TALK_LIMIT $rm195_talk_started
    tasklist_clear this
$with
    catch {rm198_talk_cause first_limit}
    rm195_talk_trace FIRST_TALK_LIMIT $rm195_talk_started
    tasklist_clear this
$end

$start
$replace
	global rm139_talk_exchanged rm139_wait_for_ug spt_fun_stations
	rm195_talk_timer_clear
$with
	global rm139_talk_exchanged rm139_wait_for_ug spt_fun_stations
    global rm198_talk_reason
    set rm198_exit_reason native_or_other
    if {[info exists rm198_talk_reason]} {set rm198_exit_reason $rm198_talk_reason}
    catch {rm198_talk_close native_or_other}
	rm195_talk_timer_clear
$end

$start
$replace
				if {$erg==1} {
					call_method $partner finish_talk [get_ref this]
				} else {
					call_method $partner end_talk_too
$with
				if {$erg==1} {
                    catch {call_method $partner rm198_talk_peer_notice [get_ref this] $rm198_exit_reason remove_peer}
					call_method $partner finish_talk [get_ref this]
				} else {
                    catch {call_method $partner rm198_talk_peer_notice [get_ref this] $rm198_exit_reason end_all}
					call_method $partner end_talk_too
$end

$start
$replace
		log "talk_end;($talk_partner) $talk_listener-$myref $spt_talk_desire"
		sparetime_talk_end
$with
		log "talk_end;($talk_partner) $talk_listener-$myref $spt_talk_desire"
        catch {if {$talk_partner!=""} {rm198_talk_cause native_needs_or_invalid_partner}}
		sparetime_talk_end
$end

$start
$replace
if {$change_result==2} {sparetime_talk_end}
$with
if {$change_result==2} {catch {rm198_talk_cause native_dialogue_decision};sparetime_talk_end}
$end

$start
$replace
proc rm198_talk_shift_reset {} {
$with
proc rm198_talk_context_end {} {
    global current_occupation current_wish_occupation rm198_talk_reason
    if {[info exists rm198_talk_reason] && $rm198_talk_reason!="native_or_other"} {return}
    if {[get_remaining_sparetime this]<=0} {rm198_talk_cause leisure_end} elseif {$current_occupation!=$current_wish_occupation} {rm198_talk_cause [list occupation_change $current_wish_occupation]} else {rm198_talk_cause fun_end}
}
proc rm198_talk_shift_reset {} {
$end

$start
$replace
	lappend talk_partner $ref
}
$with
	lappend talk_partner $ref
    catch {rm198_trace RM10C TALK_PEER_JOIN [list peer $ref partners $talk_partner]}
}
$end

$start
$replace
				if {[sparetime_talk_change]==2} {
					sparetime_talk_end
$with
				if {[sparetime_talk_change]==2} {
                    catch {rm198_talk_cause native_greeting_decision}
					sparetime_talk_end
$end

$start
$replace
	catch {rm198_talk_close new_conversation}
	set rm139_talk_exchanged 0
$with
	catch {rm198_talk_close new_conversation}
    catch {rm199_talk_new $starter}
	set rm139_talk_exchanged 0
$end

$start
$replace
proc rm198_talk_shift_reset {} {
$with
# RM199: separate diagnostics for a new joining attempt and actual talk ending.
proc rm199_talk_new {starter} {
    global rm198_talk_reason rm199_talk_last_end
    set rm198_talk_reason native_or_other
    if {[get_owner this]!=[get_local_player]} {return}
    if {[info exists rm199_talk_last_end] && [llength $rm199_talk_last_end]==3} {
        foreach {when cause peers} $rm199_talk_last_end break
        set elapsed [expr {[gettime]-$when}]
        if {$elapsed>=0 && $elapsed<=30.0} {
            rm198_trace RM10C TALK_REJOIN [list starter $starter elapsed $elapsed previous_cause $cause previous_partners $peers same_partner [expr {[lsearch -exact $peers $starter]>=0}]]
        }
    }
}
proc rm199_talk_departure {reason} {
    global rm199_talk_last_end talk_partner rm198_talk_reason
    set rm199_talk_last_end [list [gettime] $reason $talk_partner]
    set rm198_talk_reason native_or_other
}
proc rm198_talk_shift_reset {} {
$end

$start
$replace
	if {$byself} {
		if {$talk_leader==$myref} {set erg [sparetime_talk_change 1]} {set erg 1}
$with
	if {$byself} {
        if {[get_owner this]==[get_local_player]} {
            # A departure is not a group-wide decision to stop. If the speaker
            # leaves, reassign the roles first, then remove only this actor.
            if {$talk_leader==$myref} {sparetime_talk_change 1}
            set erg 1
        } else {
		    if {$talk_leader==$myref} {set erg [sparetime_talk_change 1]} {set erg 1}
        }
$end

$start
$replace
	set sparetime_talkanswer 0
	set sparetime_fun_mode ""
	set talk_step 0
$with
    catch {rm199_talk_departure $rm198_exit_reason}
	set sparetime_talkanswer 0
	set sparetime_fun_mode ""
	set talk_step 0
$end

$start
$replace
	foreach g $talk_partner {
		if {[dist_between this $g]>2} {
$with
    set rm199_seen {}
    set rm199_handoff [expr {$leave && [get_owner this]==[get_local_player]}]
	foreach g $talk_partner {
        if {$rm199_handoff} {
            if {$g==$myref || ![obj_valid $g] || [get_objclass $g]!="Zwerg"} {continue}
            if {![call_method $g check_is_talking] || [lsearch -exact [call_method $g get_talk_partner] $myref]<0} {continue}
            if {[lsearch -exact $rm199_seen $g]>=0} {continue}
            lappend rm199_seen $g
        }
		if {[dist_between this $g]>2} {
$end

$start
$replace
	if {[lindex [lindex $qlist 0] 1]<1.0} {return 2}
$with
    if {$rm199_handoff} {
        if {[llength $qlist]<2} {return 1}
        # Let the remaining group decide its own needs on the next normal turn.
    } elseif {[lindex [lindex $qlist 0] 1]<1.0} {return 2}
$end

$start
$replace
	if {$talk_step==4} {return 0} {return 1}
$with
    if {$rm199_handoff} {
        catch {rm198_trace RM10C TALK_HANDOFF [list remaining $rm199_seen leader $talk_leader listener $talk_listener]}
        return 1
    }
	if {$talk_step==4} {return 0} {return 1}
$end

$start
$replace
	lappend talk_partner $ref
    catch {rm198_trace RM10C TALK_PEER_JOIN [list peer $ref partners $talk_partner]}
$with
	lappend talk_partner $ref
    global rm198_talk_reason
    if {[info exists rm198_talk_reason] && [lindex $rm198_talk_reason 0]=="peer"} {set rm198_talk_reason native_or_other}
    catch {rm198_trace RM10C TALK_PEER_JOIN [list peer $ref partners $talk_partner]}
$end

$start
$replace
proc rm198_trace {tag event detail} {
$with
proc rm198_trace {tag event detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm195_talk_trace {event started} {
$with
proc rm195_talk_trace {event started} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end
