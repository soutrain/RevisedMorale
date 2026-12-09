$start
$replace
						set moodgain [hmax [expr {$quality*0.1+0.02}] 0.12]
$with
						set moodgain [hmax [expr {$quality*0.1+0.02}] 0.14]
$end

$start
$replace
	method remove_from_guestlist {gnome} {
$with
	# RM141 read-only state at the exact moment a guest leaves (no mutation).
	method rm141_guest_snapshot {gnome} {
		global guests gueststates guesttimer
		set idx [lsearch -exact $guests $gnome]
		set state -1
		set timer -1
		if {$idx>=0} {
			set state [lindex $gueststates $idx]
			set timer [lindex $guesttimer $idx]
		}
		set fields "idx=$idx state=$state timer=$timer slots=[list $guests] states=[list $gueststates]"
		foreach field {guestbeers wincount cheercnt current_worker current_bowler performed} {
			if {[info exists $field]} {
				append fields " $field=[list [set $field]]"
			}
		}
		return $fields
	}
	method remove_from_guestlist {gnome} {
$end

$start
$replace
		set cheercnt {0 0 0 0 0 0 0}

		proc ask_for_free_seat
$with
		set cheercnt {0 0 0 0 0 0 0}
		# RM143: one no-show clock per registered guest slot; -1 = not waiting.
		set rm143_no_show_since {-1 -1 -1 -1 -1 -1 -1}

		proc ask_for_free_seat
$end

$start
$replace
		proc add_guest {ref} {
			global guests prod_guest_waits prod_guest_seats
$with
		proc add_guest {ref} {
			global guests prod_guest_waits prod_guest_seats rm143_no_show_since
$end

$start
$replace
			lrep guests $i $ref
			return $i
		}
		proc remove_guest
$with
			lrep guests $i $ref
			lrep rm143_no_show_since $i -1
			return $i
		}
		proc remove_guest
$end

$start
$replace
		proc remove_guest {id} {
			global guests gueststates guesttimer cheercnt
$with
		proc remove_guest {id} {
			global guests gueststates guesttimer cheercnt rm143_no_show_since
$end

$start
$replace
			lrep cheercnt $id 0
		}
		proc get_remaining_prodsteps
$with
			lrep cheercnt $id 0
			lrep rm143_no_show_since $id -1
		}
		proc get_remaining_prodsteps
$end

$start
$replace
		proc get_next_action {gnome} {
			global guests gueststates guesttimer myref performed cheercnt
$with
		proc get_next_action {gnome} {
			global guests gueststates guesttimer myref performed cheercnt rm143_no_show_since
$end

$start
$replace
			set gst [lindex $gueststates $gid]
			set gti [lindex $guesttimer $gid]
			if {$gti>20} {return {{sparetime_place_end}}}
$with
			set gst [lindex $gueststates $gid]
			set gti [lindex $guesttimer $gid]
			# RM143: stop a no-show attempt after 60 actual game seconds.
			# Do not count travel, and reset as soon as any production/show appears.
			if {$current_worker || $performed || [lindex $cheercnt $gid]>0} {
				if {[lindex $rm143_no_show_since $gid]>=0} {reset_guest_timer $gid; set gti 0}
				lrep rm143_no_show_since $gid -1
			} else {
				set rm143_start [lindex $rm143_no_show_since $gid]
				if {$rm143_start<0} {
					lrep rm143_no_show_since $gid [gettime]
					catch {call_method $gnome rm143_theater_diag RM143_THEATER_NO_SHOW_WAIT "ref=$myref slot=$gid max=60"}
				} elseif {[gettime]-$rm143_start>=60.0} {
					catch {call_method $gnome rm143_theater_diag RM143_THEATER_NO_SHOW_TIMEOUT "ref=$myref slot=$gid elapsed=[expr {[gettime]-$rm143_start}]"}
					return {{sparetime_place_end theater_no_show}}
				}
			}
			if {$gti>20 && ($current_worker || $performed || [lindex $cheercnt $gid]>0)} {return {{sparetime_place_end}}}
$end

$start
$replace
		global guests gueststates guesttimer cheercnt current_worker
		log "leaving Theater:
$with
		global guests gueststates guesttimer cheercnt current_worker performed rm143_no_show_since
		log "leaving Theater:
$end

$start
$replace
		} elseif {[lindex $guesttimer $id]>20} {
			if {!$current_worker} {
$with
		} elseif {([lindex $guesttimer $id]>20 && ($current_worker || $performed || [lindex $cheercnt $id]>0)) || (!$current_worker && !$performed && [lindex $rm143_no_show_since $id]>=0 && [gettime]-[lindex $rm143_no_show_since $id]>=60.0)} {
			if {!$current_worker} {
$end

$start
$replace
		set fields "idx=$idx state=$state timer=$timer slots=[list $guests] states=[list $gueststates]"
$with
		set fields "idx=$idx state=$state timer=$timer slots=[list $guests] states=[list $gueststates]"
		# RM143: distinguish active show from no-show waiting.
		global rm143_no_show_since
		if {$idx>=0} {append fields " no_show_since=[lindex $rm143_no_show_since $idx]"}
$end

$start
$replace
	method ask_for_reserve {} {
		for {set i $prod_guest_seats} {$i<$prod_guest_waits} {incr i} {
			if {[prod_guest guestget this $i]==0} {
				return $i
			}
		}
		return 0
	}
	method reserve_seat {ref} {
$with
	# RM144: Two additional *virtual* waiting positions per theater.
	# No engine prod_guest slot or model dummy is synthesized.
	# Lazily initialized: works for theaters already placed in a save.
	method rm144_wait_room {} {
		global rm144_virtual_waiters
		if {![info exists rm144_virtual_waiters]} {set rm144_virtual_waiters {}}
		set valid {}
		foreach who $rm144_virtual_waiters {
			if {![obj_valid $who]} {continue}
			set at 0
			if {[catch {set at [call_method $who get_sparetime_place]}]} {continue}
			if {$at==[get_ref this] && [lsearch -exact $valid $who]<0} {
				lappend valid $who
			}
		}
		set rm144_virtual_waiters $valid
		return [expr {[llength $rm144_virtual_waiters]<2}]
	}
	method rm144_wait_join {who} {
		global rm144_virtual_waiters
		call_method this rm144_wait_room
		if {[lsearch -exact $rm144_virtual_waiters $who]>=0} {return 1}
		if {[llength $rm144_virtual_waiters]>=2} {return 0}
		lappend rm144_virtual_waiters $who
		return 1
	}
	method rm144_wait_is_first {who} {
		global rm144_virtual_waiters
		call_method this rm144_wait_room
		return [expr {[llength $rm144_virtual_waiters]>0 && [lindex $rm144_virtual_waiters 0]==$who}]
	}
	method rm144_wait_leave {who} {
		global rm144_virtual_waiters
		if {![info exists rm144_virtual_waiters]} {return 0}
		set i [lsearch -exact $rm144_virtual_waiters $who]
		if {$i<0} {return 0}
		set rm144_virtual_waiters [lreplace $rm144_virtual_waiters $i $i]
		return 1
	}
	method rm144_wait_state {} {
		global rm144_virtual_waiters
		call_method this rm144_wait_room
		return [list $rm144_virtual_waiters]
	}
	# RM145: actual spectator seats can be used even when both waiting
	# positions are reserved by dwarves still travelling to the theater.
	# A guest physically waiting in 5/6 retains priority over newcomers.
	method rm145_free_audience_seat {} {
		global prod_guest_seats prod_guest_waits gueststates
		for {set i $prod_guest_seats} {$i<$prod_guest_waits} {incr i} {
			if {[lindex $gueststates $i]!=0} {return -1}
		}
		for {set i 0} {$i<$prod_guest_seats} {incr i} {
			if {[prod_guest guestget this $i]==0} {return $i}
		}
		return -1
	}
	method ask_for_reserve {} {
		# Keep direct real reservations when possible; if all are occupied,
		# return a truthy selection signal only while a virtual space exists.
		for {set i $prod_guest_seats} {$i<$prod_guest_waits} {incr i} {
			if {[prod_guest guestget this $i]==0} {return $i}
		}
		if {[call_method this rm144_wait_room]} {return 1}
		return 0
	}
	method reserve_seat {ref} {
$end

$start
$replace
	method get_next_action {gnome} {
		return [get_next_action $gnome]
	}
$with
	# RM146: old saves do not execute obj_init again when installing a mod.
	# rm143_no_show_since was previously created only by obj_init.
	# Make the no-show clock available for any previously constructed Theater.
	method rm146_ensure_no_show_clock {} {
		global rm143_no_show_since prod_guest_waits
		if {![info exists rm143_no_show_since] || [llength $rm143_no_show_since]!=$prod_guest_waits} {
			set rm143_no_show_since {-1 -1 -1 -1 -1 -1 -1}
			return 1
		}
		return 0
	}
	method get_next_action {gnome} {
		return [get_next_action $gnome]
	}
$end

$start
$replace
		proc get_next_action {gnome} {
			global guests gueststates guesttimer myref performed cheercnt rm143_no_show_since
			global prod_guest_seats prod_guest_waits current_worker
			set rlst [list]
$with
		proc get_next_action {gnome} {
			global guests gueststates guesttimer myref performed cheercnt rm143_no_show_since
			global prod_guest_seats prod_guest_waits current_worker
			# RM146: repair missing beta1.43 variable before add_guest uses lrep.
			if {[call_method this rm146_ensure_no_show_clock]} {
				catch {call_method $gnome rm143_theater_diag RM146_THEATER_CLOCK_REPAIRED "ref=$myref slots=$prod_guest_waits"}
			}
			set rlst [list]
$end

$start
$replace
			set gst [lindex $gueststates $gid]
			set gti [lindex $guesttimer $gid]
			# RM143: stop a no-show attempt after 60 actual game seconds.
$with
			set gst [lindex $gueststates $gid]
			set gti [lindex $guesttimer $gid]
			# RM146: one initial trace confirms the audience state machine runs.
			if {$gst==0 && $gti==0} {
				catch {call_method $gnome rm143_theater_diag RM146_THEATER_FIRST_ACTION "ref=$myref slot=$gid worker=$current_worker"}
			}
			# RM143: stop a no-show attempt after 60 actual game seconds.
$end

$start
$replace
	method remove_from_guestlist {gnome} {
		global guests gueststates guesttimer cheercnt current_worker performed rm143_no_show_since
		log "leaving Theater:
$with
	method remove_from_guestlist {gnome} {
		global guests gueststates guesttimer cheercnt current_worker performed rm143_no_show_since
		# A direct cancellation may happen before get_next_action has run.
		call_method this rm146_ensure_no_show_clock
		log "leaving Theater:
$end

$start
$replace
	method rm141_guest_snapshot {gnome} {
		global guests gueststates guesttimer
		set idx [lsearch -exact $guests $gnome]
$with
	method rm141_guest_snapshot {gnome} {
		global guests gueststates guesttimer
		call_method this rm146_ensure_no_show_clock
		set idx [lsearch $guests $gnome]
$end

$start
$replace
			# RM146: one initial trace confirms the audience state machine runs.
			if {$gst==0 && $gti==0} {
				catch {call_method $gnome rm143_theater_diag RM146_THEATER_FIRST_ACTION "ref=$myref slot=$gid worker=$current_worker"}
			}
$with
			# RM147: A newly registered guest must never inherit the previous
			# occupant's no-show clock, even when an old theater has retained
			# an older remove_guest procedure in a saved game.
			# gst=0 && gti=0 is the first ever get_next_action of this visit.
			if {$gst==0 && $gti==0} {
				set rm147_old_start [lindex $rm143_no_show_since $gid]
				if {$rm147_old_start>=0} {
					catch {call_method $gnome rm143_theater_diag RM147_THEATER_STALE_CLOCK_RESET "ref=$myref slot=$gid old=$rm147_old_start age=[expr {[gettime]-$rm147_old_start}]"}
				}
				lrep rm143_no_show_since $gid -1
				catch {call_method $gnome rm143_theater_diag RM146_THEATER_FIRST_ACTION "ref=$myref slot=$gid worker=$current_worker"}
			}
$end

$start
$replace
		if {[lindex $gueststates $id]==2} {lappend ret "play_anim couchstop"}
		remove_guest $id
		return $ret
$with
		if {[lindex $gueststates $id]==2} {lappend ret "play_anim couchstop"}
		# RM147: clear the clock in the live method too.  Existing
		# theaters may still have an older per-object remove_guest proc.
		lrep rm143_no_show_since $id -1
		remove_guest $id
		return $ret
$end

$start
$replace
	method get_next_action {gnome} {
$with
    # RM189: only a delivered drink or an actual performance can hold a guest.
    method rm189_pending {gnome} {
        global guests gueststates prod_guest_seats
        set idx [lsearch -exact $guests $gnome]
        if {$idx<0 || $idx>=$prod_guest_seats} {return ""}
        if {[prod_guest guestget this $idx]!=$gnome} {return ""}
        set gst [lindex $gueststates $idx]
        global current_worker performed
        if {$gst==3 && ($current_worker || $performed)} {return theater_cheer}
        if {$gst==2 && ($current_worker || $performed)} {return theater_watch}
        return ""
    }
	method get_next_action {gnome} {
$end

$start
$replace
					} else {
						set_guest_state $gid 1
						lappend rlst "play_anim couchstop"
					}
				}
				3 {
$with
					} elseif {$performed} {
                        # RM189: the show finished while the spectator was seated.
                        lappend rlst "play_anim couchstop"
                        set_guest_state $gid 3
                    } else {
						set_guest_state $gid 1
						lappend rlst "play_anim couchstop"
					}
				}
				3 {
$end

$start
$replace
						lappend rlst "sparetime_place_relief $ranim $moodgain"
						lappend rlst "sparetime_place_relief $ranim $moodgain"
						lappend rlst "sparetime_place_relief $ranim $moodgain"
						incr_cheer_count $gid
$with
                        lappend rlst "rm189_unit_begin theater $myref 3;sparetime_place_relief $ranim $moodgain"
                        lappend rlst "rm189_unit_step theater $myref"
                        lappend rlst "sparetime_place_relief $ranim $moodgain"
                        lappend rlst "rm189_unit_step theater $myref"
                        lappend rlst "sparetime_place_relief $ranim $moodgain"
                        lappend rlst "rm189_unit_step theater $myref"
                        lappend rlst "rm189_unit_done theater $myref"
						incr_cheer_count $gid
$end

$start
$replace
} elseif {$performed} {
                        # RM189: the show finished while the spectator was seated.
$with
} elseif {$performed && [get_owner $gnome]==[get_local_player]} {
                        # RM189: the show finished while the spectator was seated.
$end

$start
$replace
        global current_worker performed
        if {$gst==3 && ($current_worker || $performed)} {return theater_cheer}
$with
        global current_worker performed cheercnt
        set cheers [lindex $cheercnt $idx]
        # RM190: finish an already started applause phase, not a new show.
        if {$gst==3 && ($current_worker || $performed || $cheers>0)} {return theater_cheer}
$end

$start
$replace
					if {$current_worker||$performed} {
						global quality
$with
                    set rm190_local [expr {[get_owner $gnome]==[get_local_player]}]
                    set rm190_count [lindex $cheercnt $gid]
                    if {$rm190_local && $rm190_count>=3} {return {{sparetime_place_end theater_cheers_complete}}}
					if {$current_worker||$performed||($rm190_local && $rm190_count>0)} {
						global quality
$end

$start
$replace
                        lappend rlst "rm189_unit_begin theater $myref 3;sparetime_place_relief $ranim $moodgain"
$with
                        if {$rm190_local} {
                            global rm190_show_time
                            set rm190_show -1
                            if {[info exists rm190_show_time]} {set rm190_show $rm190_show_time}
                            lappend rlst "rm190_batch_begin $myref [expr {$rm190_count+1}] $rm190_show $ranim $moodgain"
                        }
                        lappend rlst "rm189_unit_begin theater $myref 3;sparetime_place_relief $ranim $moodgain"
$end

$start
$replace
						if {[lindex $cheercnt $gid]>2} {
							lappend rlst "sparetime_place_end"
						} else {
							set_guest_state $gid 1
						}
$with
						if {[lindex $cheercnt $gid]>2} {
                            if {$rm190_local} {
                                lappend rlst "sparetime_place_end theater_cheers_complete"
                            } else {
                                lappend rlst "sparetime_place_end"
                            }
						} elseif {$rm190_local} {
                            set_guest_state $gid 3
                        } else {
							set_guest_state $gid 1
						}
$end

$start
$replace
					if {$gid<5} {
						set_guest_state $gid 1
$with
					if {$gid<5} {
                        if {[get_owner $gnome]==[get_local_player]} {lappend rlst "rm190_visit_begin $myref"}
						set_guest_state $gid 1
$end

$start
$replace
lappend rlst "prod_anim stagestart"
$with
lappend rlst "prod_call_method rm190_show_start;prod_anim stagestart"
$end

$start
$replace
	method perform_finish {} {
		set performed 1
$with
    method rm190_show_start {} {
        global rm190_show_time
        set rm190_show_time [gettime]
        catch {call_method this rm190_show_log THEATER_SHOW_START}
    }
    method rm190_show_log {event} {
        global rm190_show_time current_worker
        if {[get_owner this]!=[get_local_player]} {return}
        set stamp -1
        if {[info exists rm190_show_time]} {set stamp $rm190_show_time}
        set fd [open RevisedMorale_1.0_DIAG.txt a]
        catch {puts $fd [list RM10T t [gettime] event $event ref [get_ref this] show $stamp worker $current_worker]}
        catch {close $fd}
    }
	method perform_finish {} {
        catch {call_method this rm190_show_log THEATER_SHOW_END}
		set performed 1
$end

$start
$replace
method rm190_show_log {event} {
$with
method rm190_show_log {event} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end
