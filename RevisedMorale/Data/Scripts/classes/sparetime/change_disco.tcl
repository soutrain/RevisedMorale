
$start
$replace
		global guests gueststates guesttimer dancecount
		log "leaving Disco: [get_objname $gnome] ($gnome) ($guests) ($gueststates)"
		if {[set id [lsearch $guests $gnome]]==-1} {return ""}
		set gst [lindex $gueststates $id]
		set ret ""
$with
		global guests gueststates guesttimer dancecount current_worker
		log "leaving Disco: [get_objname $gnome] ($gnome) ($guests) ($gueststates)"
		if {[set id [lsearch $guests $gnome]]==-1} {
			rm132_disco_log DISCO_EXIT "gnome=$gnome slot=-1 dances=0 state=0 eligible=0"
			return ""
		}
		set gst [lindex $gueststates $id]
		rm132_disco_log DISCO_EXIT "gnome=$gnome slot=$id dances=[lindex $dancecount $id] state=$gst timer=[lindex $guesttimer $id] eligible=[expr {[lindex $dancecount $id]>1}]"
		set ret ""
$end

$start
$replace
		if {$gst==3} {lappend ret {"play_anim lean_stop"}}
$with
		if {$gst==3} {lappend ret {"play_anim leanstop"}}
$end

$start
$replace
			lrep guests $i $ref
			return $i
$with
			# New visit: never inherit the previous occupant's counters or positions.
			remove_guest $i
			lrep guests $i $ref
			return $i
$end

$start
$replace
		proc remove_guest {id} {
			global guests gueststates guesttimer dancecount
			global dancers useddance leaners usedlean
			set ddx [lsearch $dancers $id]
			if {$ddx!=-1} {
				lrem dancers $ddx
				lrem useddance $ddx
			}
			set ldx [lsearch $leaners $id]
			if {$ldx!=-1} {
				lrem leaners $ldx
				lrem usedlean $ldx
			}
			lrep guests $id 0
			lrep gueststates $id 0
			lrep guesttimer $id 0
			lrep dancecount $id 0
		}
		proc decide_dance {current gid} {
			global current_worker music
			global leandummies usedlean dancedummies useddance leaners dancers
			if {$current==3} {
				set leanpossible 1
				set ldx [lsearch $leaners $gid]
				set ld [lindex $leaners $ldx]
			} elseif {$current==5} {
				set leanpossible 1
				set ddx [lsearch $dancers $gid]
				set ld [lindex $dancers $ddx]
			} else {
				set lds [lnand $usedlean $leandummies]
				if {$lds==""} {set leanpossible 0} {set leanpossible 1}
				set ldx [irandom [llength $lds]]
				set ld [lindex $lds $ldx]
			}
			if {$current_worker&&rand()<0.4} {
				set lc 1.11
				set dc 1.11
			} elseif {$leanpossible} {
				set lc [lindex {0.6 0.3 0.1} $music]
				set dc [lindex {0.8 0.5 0.2} $music]
			} else {
				set lc 1.11
				set dc [lindex {0.7 0.5 0.3} $music]
			}
			if {$current==2} {fincr dc 0.1}
			if {$current==3} {fincr lc -0.1;fincr dc -0.1}
			if {$current>3} {fincr lc 0.1}
			set rnd [expr {rand()}]
			if {$rnd>$dc} {
				if {$current>3} {return $current}
				if {$current==3} {
					lrem leaners $ldx
					lrem usedlean $ldx
					set dd $ld
					set nw 5
				} else {
					set dds [lnand $useddance $dancedummies]
					set ddx [irandom [llength $lds]]
					set dd [lindex $dds $ddx]
					set nw 4
				}
				lappend dancers $gid
				lappend useddance $dd
				return [list $nw $dd]
			} elseif {$rnd>$lc} {
				if {$current==3} {return 3}
				if {$current>3} {
					if {$current==4} {
						set ddx [lsearch $dancers $gid]
					}
					lrem dancers $ddx
					lrem useddance $ddx
				}
				lappend leaners $gid
				lappend usedlean $ld
				set ldx [lsearch $leaners $gid]
				return [list 3 $ldx]
			} else {
				if {$current==2} {return 2}
				if {$current==3} {
					lrem leaners $ldx
					lrem usedlean $ldx
				} elseif {$current>3} {
					if {$current==4} {
						set ddx [lsearch $dancers $gid]
					}
					lrem dancers $ddx
					lrem useddance $ddx
				}
				return 2
			}
		}
$with
		# Diagnostics only; never let a failed file write affect gameplay.
		proc rm132_disco_log {event fields} {
		    if {[catch {expr {0}} rm_diag_on] || !$rm_diag_on} {return}
			if {[catch {set line "RM10D t=[gettime] event=$event disco=[get_ref this] $fields"}]} {return}
			foreach path {RevisedMorale_1.0_DIAG.txt} {
				if {![catch {set fd [open $path a]; puts $fd $line; close $fd}]} {return}
			}
		}
		# Guest-slot IDs and model dummy IDs are different namespaces.
		# Remove all entries belonging to this slot, keeping the paired lists aligned.
		proc rm132_release_positions {gid} {
			global dancers useddance leaners usedlean
			while {[set idx [lsearch -exact $dancers $gid]]!=-1} {
				lrem dancers $idx
				lrem useddance $idx
			}
			while {[set idx [lsearch -exact $leaners $gid]]!=-1} {
				lrem leaners $idx
				lrem usedlean $idx
			}
		}
		proc remove_guest {id} {
			global guests gueststates guesttimer dancecount
			rm132_release_positions $id
			lrep guests $id 0
			lrep gueststates $id 0
			lrep guesttimer $id 0
			lrep dancecount $id 0
		}
		# Both position types can use the same model dummy. Exclude other guests
		# in both lists, while allowing a guest to retain its own position.
		proc rm132_free_dummies {pool gid} {
			global dancers useddance leaners usedlean
			set occupied {}
			for {set i 0} {$i<[llength $dancers]} {incr i} {
				if {[lindex $dancers $i]!=$gid} {lappend occupied [lindex $useddance $i]}
			}
			for {set i 0} {$i<[llength $leaners]} {incr i} {
				if {[lindex $leaners $i]!=$gid} {lappend occupied [lindex $usedlean $i]}
			}
			set free {}
			foreach dummy $pool {
				if {[lsearch -exact $occupied $dummy]==-1} {lappend free $dummy}
			}
			return $free
		}
		proc decide_dance {current gid} {
			global current_worker music
			global leandummies usedlean dancedummies useddance leaners dancers
			set lds [rm132_free_dummies $leandummies $gid]
			set ld ""
			set leanpossible 0
			if {$current==3||$current==5} {
				if {$current==3} {
					set idx [lsearch -exact $leaners $gid]
					if {$idx!=-1} {set ld [lindex $usedlean $idx]}
				} else {
					set idx [lsearch -exact $dancers $gid]
					if {$idx!=-1} {set ld [lindex $useddance $idx]}
				}
				# Invalid legacy mapping: safely return to the assigned chair.
				if {[lsearch -exact $lds $ld]==-1} {
					rm132_release_positions $gid
					return 2
				}
				set leanpossible 1
			} elseif {[llength $lds]>0} {
				set leanpossible 1
				set ld [lindex $lds [irandom [llength $lds]]]
			}
			if {$current==4} {
				set idx [lsearch -exact $dancers $gid]
				set dd ""
				if {$idx!=-1} {set dd [lindex $useddance $idx]}
				if {[lsearch -exact [rm132_free_dummies $dancedummies $gid] $dd]==-1} {
					rm132_release_positions $gid
					return 2
				}
			}
			# Original probabilities, music and DJ checks unchanged.
			if {$current_worker&&rand()<0.4} {
				set lc 1.11
				set dc 1.11
			} elseif {$leanpossible} {
				set lc [lindex {0.6 0.3 0.1} $music]
				set dc [lindex {0.8 0.5 0.2} $music]
			} else {
				set lc 1.11
				set dc [lindex {0.7 0.5 0.3} $music]
			}
			if {$current==2} {fincr dc 0.1}
			if {$current==3} {fincr lc -0.1;fincr dc -0.1}
			if {$current>3} {fincr lc 0.1}
			set rnd [expr {rand()}]
			if {$rnd>$dc} {
				if {$current>3} {return $current}
				set dds [rm132_free_dummies $dancedummies $gid]
				if {$current==3&&[lsearch -exact $dds $ld]!=-1} {
					set dd $ld
					set nw 5
				} elseif {[llength $dds]>0} {
					set dd [lindex $dds [irandom [llength $dds]]]
					set nw 4
				} else {
					# No free dance dummy: stay where we are (or sit if standing).
					if {$current==1} {return 2}
					return $current
				}
				rm132_release_positions $gid
				lappend dancers $gid
				lappend useddance $dd
				return [list $nw $dd]
			} elseif {$rnd>$lc&&$leanpossible} {
				if {$current==3} {return 3}
				rm132_release_positions $gid
				lappend leaners $gid
				lappend usedlean $ld
				# get_next_action expects the index in leandummies/leanangles.
				return [list 3 [lsearch -exact $leandummies $ld]]
			} else {
				rm132_release_positions $gid
				return 2
			}
		}
$end

$start
$replace
							incr_dance_count $gid
						}
$with
							incr_dance_count $gid
							rm132_disco_log DISCO_DANCE "gnome=$gnome slot=$gid dances=[lindex $dancecount $gid] state=$gst phase=queued"
						}
$end

$start
$replace
			set gid [lsearch $guests $gnome]
			if {$gid==-1} {set gid [add_guest $gnome]}
			if {$gid==-1} {return "sparetime_place_end"}
$with
			set gid [lsearch $guests $gnome]
			if {$gid==-1} {set gid [add_guest $gnome]}
			catch {
				global dancers useddance leaners usedlean
				set rm133_engine {}
				for {set rm133_i 0} {$rm133_i<$prod_guest_seats} {incr rm133_i} {lappend rm133_engine [prod_guest guestget this $rm133_i]}
				rm132_disco_log DISCO_STATE "gnome=$gnome name=[list [get_objname $gnome]] slot=$gid engine=[list $rm133_engine] guests=[list $guests] states=[list $gueststates] timers=[list $guesttimer] counts=[list $dancecount] dancers=[list $dancers] useddance=[list $useddance] leaners=[list $leaners] usedlean=[list $usedlean] worker=$current_worker music=$music mood=[get_attrib $gnome atr_Mood] pos=[list [get_pos $gnome]]"
			}
			if {$gid==-1} {return "sparetime_place_end"}
$end

$start
$replace
			if {$gti>15||$gdc>5} {return {"sparetime_place_end"}}
$with
			if {$gti>15||$gdc>5} {
				catch {rm132_disco_log DISCO_STOP "gnome=$gnome slot=$gid timer=$gti dances=$gdc"}
				return {"sparetime_place_end"}
			}
$end

$start
$replace
			incr_guest_timer $gid
			return $rlst
$with
			incr_guest_timer $gid
			catch {rm132_disco_log DISCO_ACTION "gnome=$gnome slot=$gid state=[lindex $gueststates $gid] tasks=[list $rlst]"}
			return $rlst
$end

$start
$replace
							set moodgain [expr {0.2/($stepcnt+1)}]
$with
							set moodgain [expr {0.24/($stepcnt+1)}]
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
			# Original probabilities, music and DJ checks unchanged.
			if {$current_worker&&rand()<0.4} {
				set lc 1.11
				set dc 1.11
			} elseif {$leanpossible} {
$with
			# RM197: DJ presence must not suppress dancing or leaning.
			if {$leanpossible} {
$end

$start
$replace
			set rnd [expr {rand()}]
			if {$rnd>$dc} {
$with
			set rnd [expr {rand()}]
            catch {
                if {$current_worker && [get_owner this]==[get_local_player]} {
                    set fd [open RevisedMorale_1.0_DIAG.txt a]
                    catch {puts $fd [list RM10D t [gettime] ref [get_ref this] event DJ_DANCE_DECISION worker $current_worker music $music slot $gid state $current random $rnd dance_threshold $dc lean_threshold $lc leanpossible $leanpossible]}
                    catch {close $fd}
                }
            }
			if {$rnd>$dc} {
$end

$start
$replace
	method remove_from_guestlist {gnome} {
$with
    method rm198_disco_active {gnome} {
        global guests gueststates prod_guest_seats
        set slot [lsearch -exact $guests $gnome]
        if {$slot<0 || $slot>=$prod_guest_seats || [prod_guest guestget this $slot]!=$gnome} {return 0}
        return [expr {[lsearch -exact {4 5} [lindex $gueststates $slot]]>=0}]
    }
	method remove_from_guestlist {gnome} {
$end

$start
$replace
		if {[lindex $dancecount $id]>1} {
			lappend ret "sparetime_place_finished"
$with
		set rm198_count [lindex $dancecount $id]
        if {[get_owner $gnome]==[get_local_player]} {
            catch {set actual [call_method $gnome rm198_disco_completed [get_ref this]];if {$actual>=0} {set rm198_count $actual}}
        }
		if {$rm198_count>1} {
			lappend ret "sparetime_place_finished"
$end

$start
$replace
				if {$gst==1||$gti>3&&rand()<0.5} {
$with
                set rm198_keep 0
                if {$gdc==1 && [lsearch -exact {4 5} $gst]>=0 && [get_owner $gnome]==[get_local_player]} {
                    catch {set rm198_keep [call_method $gnome rm198_disco_minimum]}
                }
				if {!$rm198_keep && ($gst==1||$gti>3&&rand()<0.5)} {
$end

$start
$replace
				return {"sparetime_place_end"}
			}
			if {$gst==0} {
$with
				if {$gdc>5} {return {"sparetime_place_end disco_dance_limit"}}
                return {"sparetime_place_end disco_guest_timer"}
			}
			if {$gst==0} {
$end

$start
$replace
			if {$gti>15||$gdc>5} {
$with
            set rm198_keep 0
            if {[lsearch -exact {4 5} $gst]>=0 && [get_owner $gnome]==[get_local_player]} {
                catch {set rm198_keep [call_method $gnome rm198_disco_minimum]}
            }
			if {(!$rm198_keep && $gti>15)||$gdc>5} {
$end

$start
$replace
                set rm198_keep 0
                if {$gdc==1 && [lsearch -exact {4 5} $gst]>=0 && [get_owner $gnome]==[get_local_player]} {
                    catch {set rm198_keep [call_method $gnome rm198_disco_minimum]}
                }
				if {!$rm198_keep && ($gst==1||$gti>3&&rand()<0.5)} {
$with
				if {!$rm198_keep && ($gst==1||$gti>3&&rand()<0.5)} {
$end

$start
$replace
		    if {[catch {expr {0}} rm_diag_on] || !$rm_diag_on} {return}
$with
		    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_diag_on] || !$rm_diag_on} {return}
$end

$start
$replace
if {$current_worker && [get_owner this]==[get_local_player]} {
                    set fd [open RevisedMorale_1.0_DIAG.txt a]
$with
if {$current_worker && [get_owner this]==[get_local_player] && ![catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] && $rm_release_diag} {
                    set fd [open RevisedMorale_1.0_DIAG.txt a]
$end
