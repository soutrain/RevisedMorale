$start
$replace
		set_prod_switchmode this 1
$with
		set_prod_switchmode this 1
		# The native engine still controls every other building.
		# For this Bar only, RevisedPlanner owns work and beer transport.
		if {[get_owner this] == [get_local_player] && ![get_disable_old_autoprod] && [get_buildupstate this] && ![get_prod_buildup this] && ![get_prod_unpack this] && ![get_prod_pack this]} {
			set_prodautoschedule this 0
		}
$end
$start
$replace
	handle_event evt_timer0 {
		if { ![get_boxed this] } {
			bar_betrieb
		}
	}
$with
	handle_event evt_timer0 {
		# RevisedMoral beta1.30 – EXPERIMENTAL one-time legacy Bar upgrade.
		# The original Bar has four seats and only three engine waiting links.
		# IMPORTANT: adding a Tcl list element alone CANNOT add an engine slot.
		# Work only on a fully built, unpacked and unboxed Bar. Once an engine
		# addlink was attempted, never repeat it on a later timer tick.
		if {[info exists prod_guest_waits] && $prod_guest_waits==7 \
			&& ![get_boxed this] && [get_buildupstate this] \
			&& ![get_prod_buildup this] && ![get_prod_unpack this] && ![get_prod_pack this]} {
			if {![info exists rm_bar_legacy_upgrade_attempted]} {
				set rm_bar_legacy_upgrade_attempted 1
				set rm130_upgrade_result "SKIPPED_LIST_MISMATCH"
				set rm130_upgrade_expected 1
				# Do not reset any occupied seat or saved reservation. Migrate
				# ONLY an unmodified seven-entry set of Bar state arrays.
				foreach rm130_list {guests gueststates guesttimer guestbeers rm_bar_empty_since} {
					if {![info exists $rm130_list] || [llength [set $rm130_list]]!=7} {
						set rm130_upgrade_expected 0
					}
				}
				if {$rm130_upgrade_expected} {
					# This C++/engine operation is normally called only in obj_init.
					# Runtime support is NOT documented; catch engine Tcl errors.
					# If validation fails after the attempt, leave all Tcl arrays
					# and prod_guest_waits at seven; never add a second engine link.
					if {[catch {prod_guest addlink this 10} rm130_add_result]} {
						set rm130_upgrade_result "ENGINE_ADDLINK_ERROR"
					} else {
						set rm130_link_ok [expr {![catch {prod_guest getlink this 7} rm130_link]}]
						set rm130_guest_ok [expr {![catch {prod_guest guestget this 7} rm130_guest]}]
						if {$rm130_link_ok && $rm130_guest_ok \
							&& [string equal $rm130_link 10] && [string equal $rm130_guest 0]} {
							lappend guests 0
							lappend gueststates 0
							lappend guesttimer 0
							lappend guestbeers 0
							lappend rm_bar_empty_since -1
							set prod_guest_waits 8
							set rm130_upgrade_result "SUCCESS"
						} else {
							set rm130_upgrade_result "ENGINE_SLOT7_NOT_CONFIRMED"
						}
					}
				}
				# Log only the one migration attempt, including a failure reason.
				if {![catch {expr {0}} rm_diag_on] && $rm_diag_on} {
					foreach rm130_path {RevisedMorale_1.0_DIAG.txt} {
						if {![catch {
							set rm130_fd [open $rm130_path a]
							puts $rm130_fd "RM10D t=[gettime] event=LEGACY_BAR_UPGRADE bar=[get_ref this] result=$rm130_upgrade_result slots=$prod_guest_waits guests=$guests states=$gueststates timers=$guesttimer beers=$guestbeers"
							close $rm130_fd
						}]} {break}
					}
				}
			}
		}
		if { ![get_boxed this] } {
			bar_betrieb
		}
		# Reassert on loaded saves, also while the Bar is boxed.
		# Does NOT plan work or assign gnomes.
		if {[get_owner this] == [get_local_player] && ![get_disable_old_autoprod]} {
			if {[get_buildupstate this] && ![get_boxed this] && ![get_prod_buildup this] && ![get_prod_unpack this] && ![get_prod_pack this]} {
				if {[get_prodautoschedule this]} {set_prodautoschedule this 0}
			} else {
				# Packing, unpacking, construction: NATIVE engine owns these.
				if {![get_prodautoschedule this]} {set_prodautoschedule this 1}
			}
		}
	}
$end

$start
$replace
					set mostbeercnt [hmin 2.99 [expr 2*$exper-1+$orderheight*0.05+$beer*0.05+rand()*0.5]]
$with
					# RevisedMoral beta1.15: compatibility fix for the game's older Tcl.
					# Start from the known native formula as a failsafe: if querying
					# Service XP fails, serving can still proceed as in the original Bar.
					set mostbeercnt [hmin 2.99 [expr {2*$exper-1+$orderheight*0.05+$beer*0.05+rand()*0.5}]]
					# Only the second-table batch-size choice uses direct Service XP.
					# Game helpers hmin/hmax avoid unsupported expr max()/min().
					# 0 XP => 0%, 10 XP => 50%, >=20 XP => 100%.
					if {![catch {
						set service_xp [get_attrib $current_worker exp_Service]
						set service_progress [hmin 1.0 [hmax 0.0 [expr {$service_xp / 0.20}]]]
					}]} {
						set mostbeercnt 1.5
						# 2.99 is an entry threshold for the opposite table, not a
						# strict cap of three portions: the loop can add both seats.
						if {[expr {rand() < $service_progress}]} {set mostbeercnt 2.99}
					}
$end
$start
$replace
					lappend rlst "change_tool Halbzeug_tablett 0 0;prod_changetoollook [tablett_look $beercnt]"
$with
					# The vanilla tray visual function has looks for up to three beers.
					# Preserve the three-beer visual for a four-order serving round.
					# Log the selected seats and current orders for the next Bar test.
					if {![catch {expr {0}} rm_diag_on] && $rm_diag_on} {
						foreach rm30_path {RevisedMorale_1.0_DIAG.txt} {
							if {![catch {
								set rm30_fd [open $rm30_path a]
								puts $rm30_fd "RM10D t=[gettime] gnome=$current_worker event=BAR_BATCH bar=[get_ref this] orders=$orderlist states=$gueststates timers=$guesttimer pending=$rm_pending chosen=$mostorder batch=$beercnt limit=$mostbeercnt beer=$beer"
								close $rm30_fd
							}]} {break}
						}
					}
					lappend rlst "change_tool Halbzeug_tablett 0 0;prod_changetoollook [tablett_look [hmin 3 $beercnt]]"
$end
$start
$replace
						lappend rlst "change_tool_look [tablett_look $beercnt];prod_anim trayserveb"
$with
						lappend rlst "change_tool_look [tablett_look [hmin 3 $beercnt]];prod_anim trayserveb"
$end

$start
$replace
		prod_guest addlink this 1
		set prod_guest_waits 7
$with
		# beta1.27: fourth waiting-slot using existing model link 10.
		# Link 0 is the barkeeper workstation; 8 and 9 are serving workpoints.
		# Link 10 is present in vanilla as a gaze point, but pathing must be tested.
		prod_guest addlink this 1
		prod_guest addlink this 10
		set prod_guest_waits 8
$end

$start
$replace
		set guests {0 0 0 0 0 0 0}
		set gueststates {0 0 0 0 0 0 0}
		set guesttimer {0 0 0 0 0 0 0}
$with
		# beta1.27: 4 chairs + 4 waiting reservations = eight slots.
		set guests {0 0 0 0 0 0 0 0}
		set gueststates {0 0 0 0 0 0 0 0}
		set guesttimer {0 0 0 0 0 0 0 0}
$end

$start
$replace
		set guestbeers {0 0 0 0 0 0 0}
$with
		set guestbeers {0 0 0 0 0 0 0 0}
		# beta1.19: per-slot no-beer timestamp (eight seats/reservations).
		set rm_bar_empty_since {-1 -1 -1 -1 -1 -1 -1 -1}
		# beta1.27: start of the short admission collection window.
		set rm_bar_collect_since -1
		# RevisedMoral beta1.16: first seated guest of the current serving batch.
		# Reset when a beer round is dispatched or the Bar becomes empty.
		set rm_bar_batch_since -1
		# beta1.27: observational diagnosis of seat reservations and admission.
		# Never reads or modifies order/timing decisions: only opens the log file.
		proc rm130_bar_slots {} {
			global prod_guest_waits
			set rm130_refs [list]
			for {set rm130_i 0} {$rm130_i<$prod_guest_waits} {incr rm130_i} {
				lappend rm130_refs [prod_guest guestget this $rm130_i]
			}
			return $rm130_refs
		}
		proc rm130_bar_diag {event fields} {
		    if {[catch {expr {0}} rm_diag_on] || !$rm_diag_on} {return}
			foreach rm130_path {RevisedMorale_1.0_DIAG.txt} {
				if {![catch {
					set rm130_fd [open $rm130_path a]
					puts $rm130_fd "RM10D t=[gettime] event=$event bar=[get_ref this] $fields"
					close $rm130_fd
				}]} {break}
			}
		}
$end

$start
$replace
			global guesttimer
			set rlst [list]
$with
			global guesttimer rm_bar_batch_since rm_bar_collect_since guestbeers
			set rlst [list]
$end

$start
$replace
			log "Deciding what to do: ($orderheight,$longestwait,$freetables,($beam),$rnd/$beamlen,$exper)->$act"
			switch $act {
$with
			# RevisedMoral beta1.16 + beta1.27 (4B): ready group always
			# gets assigned BEFORE pouring beer. While a near-complete group
			# is being collected, do not start a long beer-serving animation.
			if {$rm_hold_release} {
				set act "laze"
			} elseif {$next_guest_toplace} {
				set act "place"
				set rm_bar_collect_since -1
			}

			# First seat (or first recorded order) starts the collection window.
			# No search of nearby unrelated gnomes: rely on Bar reservations.
			set rm_seated 0
			set rm_pending 0
			for {set rm_i 0} {$rm_i<$prod_guest_waits} {incr rm_i} {
				set rm_guest [prod_guest guestget this $rm_i]
				if {!$rm_guest} {continue}
				set rm_state [lindex $gueststates $rm_i]
				if {$rm_i<$prod_guest_seats && $rm_state>=9 && $rm_state<=12} {incr rm_seated}
				if {$rm_i>=$prod_guest_seats} {
					# Assigned to a Bar waiting slot; not yet sitting.
					if {$rm_state<=3} {incr rm_pending}
				} elseif {$rm_state<10} {
					# Assigned seat / walking to seat / sitting down.
					incr rm_pending
				} elseif {$rm_state==10 && [prod_guest getorder this $rm_i]==0 && ![rm11_second_blocked $rm_guest [lindex $guestbeers $rm_i]]} {
					# Seated, about to place an order.
					incr rm_pending
				} elseif {$rm_state==12} {
					# beta1.24: a seated drinker can order again only AFTER
					# transitioning 12 -> 10. Treat that transition as
					# pending when collecting a new batch. The existing 18s
					# ceiling still prevents indefinite waiting for a
					# drinker who never makes another order.
					incr rm_pending
				}
			}
			if {!$rm_seated && !$orderheight} {
				set rm_bar_batch_since -1
			} elseif {$rm_bar_batch_since<0} {
				set rm_bar_batch_since [gettime]
			}

			# RevisedMoral beta1.29: a fourth guest is known to the Bar,
			# but may still be travelling, awaiting admission or ordering.
			# Count DISTINCT seated customers with a pending order, NOT the
			# orderheight (which sums multiple beers per customer).
			set rm_ordered_seats 0
			set rm_fourth_unordered 0
			set rm_waiting_fourth 0
			for {set rm_i 0} {$rm_i<$prod_guest_waits} {incr rm_i} {
				set rm_guest [prod_guest guestget this $rm_i]
				if {!$rm_guest} {continue}
				set rm_state [lindex $gueststates $rm_i]
				if {$rm_i<$prod_guest_seats} {
					set rm_order [prod_guest getorder this $rm_i]
					if {$rm_order>0} {incr rm_ordered_seats}
					if {$rm_order==0 && $rm_state<10} {incr rm_fourth_unordered}
					if {$rm_order==0 && $rm_state==10 && ![rm11_second_blocked $rm_guest [lindex $guestbeers $rm_i]]} {incr rm_fourth_unordered}
				} elseif {$rm_state<=3} {
					incr rm_waiting_fourth
				}
			}
			# Keep this exception strictly limited to a genuinely pending
			# fourth seat. A released (state-3) waiting guest still counts.
			set rm_wait4 0
			if {$rm_ordered_seats==3} {
				if {$rm_free_chairs==1 && $rm_waiting_fourth>0} {
					set rm_wait4 1
				} elseif {$rm_free_chairs==0 && $rm_fourth_unordered>0} {
					set rm_wait4 1
				}
			}

			# Normal collection remains at 18 game seconds. Only the
			# above fourth-guest case gets at most 30 additional seconds,
			# measured from the ORIGINAL collection start; never restart it.
			# Immediate serving with all orders and placement priority stay.
			if {!$rm_hold_release && $act!="place" && $orderheight>0 && $beer>0} {
				if {$rm_pending==0} {
					set act "beer"
				} elseif {$rm_bar_batch_since>=0} {
					set rm_elapsed [expr {[gettime]-$rm_bar_batch_since}]
					if {$rm_elapsed<18.0} {
						set act "laze"
					} elseif {$rm_wait4 && $rm_elapsed<48.0} {
						set act "laze"
						rm130_bar_diag FOURTH_WAIT "worker=$current_worker elapsed=$rm_elapsed ordered_seats=$rm_ordered_seats free_chairs=$rm_free_chairs waiters=$rm_waiting_fourth seated_unordered=$rm_fourth_unordered pending=$rm_pending slots=[rm130_bar_slots] states=$gueststates orders=$orderlist"
					} else {
						set act "beer"
						if {$rm_wait4 && $rm_elapsed>=48.0} {
							rm130_bar_diag FOURTH_TIMEOUT "worker=$current_worker elapsed=$rm_elapsed ordered_seats=$rm_ordered_seats free_chairs=$rm_free_chairs waiters=$rm_waiting_fourth seated_unordered=$rm_fourth_unordered pending=$rm_pending slots=[rm130_bar_slots] states=$gueststates orders=$orderlist"
						}
					}
				}
			}
				# Diagnose: selected seats, reserved-but-not-seated candidates and actual action.
				if {[llength $rm_waiting_candidates] || $rm_already_released || $rm_unready_reservations} {
					rm130_bar_diag CHIEF_DECISION "worker=$current_worker action=$act slots=[rm130_bar_slots] states=$gueststates timers=$guesttimer free_chairs=$rm_free_chairs released=$rm_already_released capacity=$rm_capacity candidates=$rm_waiting_candidates chosen=$rm_guests_toplace unready=$rm_unready_reservations hold=$rm_hold_release elapsed=$rm_collect_elapsed orderheight=$orderheight pending=$rm_pending guestfree=[prod_guest guestfree this]"
					if {$rm_hold_release} {rm130_bar_diag GROUP_HOLD "worker=$current_worker ready=$rm_guests_toplace unready=$rm_unready_reservations elapsed=$rm_collect_elapsed slots=[rm130_bar_slots] states=$gueststates"}
				}
			log "Deciding what to do: ($orderheight,$longestwait,$freetables,($beam),$rnd/$beamlen,$exper)->$act"
			switch $act {
$end

$start
$replace
				"beer" {
					global dummyposlist
					set cpos 0
$with
				"beer" {
					global dummyposlist
					set rm_bar_batch_since -1
					set cpos 0
$end

$start
$replace
			set next_guest_toplace 0
			set longestwait -1
			if {[ask_for_free_seat 1]} {
				for {} {$i<$prod_guest_waits} {incr i} {
					if {[lindex $gueststates $i]} {incr guestcnt}
					set istate [lindex $gueststates $i]
					if {$istate==2} {
						set gti [lindex $guesttimer $i]
						if {$gti>$longestwait} {
							set next_guest_toplace $i
							set longestwait $gti
						}
					} elseif {$istate==3} {
						set next_guest_toplace 0
						break
					}
				}
			}
$with
			# RevisedMoral beta1.18: release all eligible waiting guests as one
			# group, but only as many as physically unoccupied chairs allow.
			# Pending state-3 guests have not occupied a chair yet: reserve a
			# capacity unit for each until sparetime_take_seat checks them in.
			set next_guest_toplace 0
			set rm_guests_toplace [list]
			set longestwait -1
			set rm_free_chairs 0
			for {set rm_i 0} {$rm_i<$prod_guest_seats} {incr rm_i} {
				if {![prod_guest guestget this $rm_i]} {incr rm_free_chairs}
			}
			set rm_already_released 0
			set rm_waiting_candidates [list]
			for {set rm_i $prod_guest_seats} {$rm_i<$prod_guest_waits} {incr rm_i} {
				if {[lindex $gueststates $rm_i]} {incr guestcnt}
				if {![prod_guest guestget this $rm_i]} {continue}
				set rm_state [lindex $gueststates $rm_i]
				if {$rm_state==3} {
					incr rm_already_released
				} elseif {$rm_state==2} {
					lappend rm_waiting_candidates [list [lindex $guesttimer $rm_i] $rm_i]
				}
			}
			set rm_capacity [expr {$rm_free_chairs-$rm_already_released}]
			if {$rm_capacity>0 && [ask_for_free_seat 1]} {
				# As in the original, give the longest-waiting guests priority.
				set rm_waiting_candidates [lsort -integer -decreasing -index 0 $rm_waiting_candidates]
				foreach rm_candidate $rm_waiting_candidates {
					if {[llength $rm_guests_toplace]>=$rm_capacity} {break}
					lappend rm_guests_toplace [lindex $rm_candidate 1]
				}
				if {[llength $rm_guests_toplace]} {
					set next_guest_toplace [lindex $rm_guests_toplace 0]
					set longestwait [lindex [lindex $rm_waiting_candidates 0] 0]
				}
			}
			# beta1.27 (4A): a reservation in state 0/1 may still be
			# arriving or waiting for the worker. Hold a ready group briefly
			# while another registered guest can complete its arrival.
			# The deadline begins only once at least one state-2 guest is ready,
			# and is NOT restarted when more guests join.
			set rm_unready_reservations 0
			for {set rm_i $prod_guest_seats} {$rm_i<$prod_guest_waits} {incr rm_i} {
				if {![prod_guest guestget this $rm_i]} {continue}
				set rm_state [lindex $gueststates $rm_i]
				if {$rm_state==0 || $rm_state==1} {incr rm_unready_reservations}
			}
			set rm_hold_release 0
			set rm_collect_elapsed 0
			if {[llength $rm_guests_toplace] && $rm_capacity>[llength $rm_guests_toplace] && $rm_unready_reservations>0} {
				if {$rm_bar_collect_since<0} {set rm_bar_collect_since [gettime]}
				set rm_collect_elapsed [expr {[gettime]-$rm_bar_collect_since}]
				if {$rm_collect_elapsed<16.0} {
					set rm_hold_release 1
					# Do not dispatch the partial group until ready or timed out.
					set next_guest_toplace 0
				}
			} else {
				set rm_bar_collect_since -1
			}
$end

$start
$replace
					lappend rlst "prod_anim showleft"
					lappend rlst "prod_anim showright"
					lappend rlst "prod_call_method guest_stateset $next_guest_toplace 3"
					lappend rlst "prod_exp $exp_incrs 0.2"
$with
					# Preserve both original pointing gestures (left, then right)
					# before starting any guest movement. Group gets one briefing.
					lappend rlst "prod_anim showleft"
					lappend rlst "prod_anim showright"
					rm130_bar_diag GROUP_RELEASE "worker=$current_worker chosen=$rm_guests_toplace free_chairs=$rm_free_chairs released=$rm_already_released capacity=$rm_capacity slots=[rm130_bar_slots] states=$gueststates"
					foreach rm_guest_slot $rm_guests_toplace {
						lappend rlst "prod_call_method guest_stateset $rm_guest_slot 3"
					}
					lappend rlst "prod_exp $exp_incrs 0.2"
$end

$start
$replace
		proc set_guest_state {id state} {
			global gueststates
			lrep gueststates $id $state
			reset_guest_timer $id
		}
$with
		proc set_guest_state {id state} {
			global gueststates rm_bar_empty_since
			set rm130_old_state [lindex $gueststates $id]
			lrep gueststates $id $state
			if {$state!=$rm130_old_state} {
				rm130_bar_diag STATE "slot=$id old=$rm130_old_state new=$state slots=[rm130_bar_slots] states=$gueststates"
			}
			# A newly seated guest or a new round must not inherit an old
			# empty-stock timer from a previous guest / beer round.
			if {$state==9 || $state==10 || $state==0} {
				lrep rm_bar_empty_since $id -1
			}
			reset_guest_timer $id
		}
$end

$start
$replace
		proc remove_guest {id} {
			global guests gueststates guesttimer guestbeers
			lrep guests $id 0
			lrep gueststates $id 0
			lrep guesttimer $id 0
			lrep guestbeers $id 0
		}
$with
		proc remove_guest {id} {
			global guests gueststates guesttimer guestbeers rm_bar_empty_since
			rm130_bar_diag RELEASE "slot=$id gnome=[lindex $guests $id] state=[lindex $gueststates $id] slots=[rm130_bar_slots]"
			lrep guests $id 0
			lrep gueststates $id 0
			lrep guesttimer $id 0
			lrep guestbeers $id 0
			lrep rm_bar_empty_since $id -1
		}
$end

$start
$replace
		proc get_next_guest_action {gnome} {
			global guests gueststates guesttimer myref guestbeers
$with
		proc rm11_second_blocked {who count} {
			if {[get_owner this]!=[get_local_player] || $count<3 || ![obj_valid $who]} {return 0}
			return [expr {[get_attrib $who atr_Mood]>=0.90}]
		}
		proc get_next_guest_action {gnome} {
			global guests gueststates guesttimer myref guestbeers rm_bar_empty_since
$end

$start
$replace
				10 { ;# Bier bestellen
					if {[lindex $guestbeers $gid]>5||$gti>30} {
						lappend rlst "sparetime_place_end"
					} else {
$with
				10 { ;# Bier bestellen
					set rm11_high [rm11_second_blocked $gnome [lindex $guestbeers $gid]]
					if {$rm11_high && [prod_guest getorder this $gid]==0} {
						catch {rm130_bar_diag SECOND_BEER_BLOCKED "gnome=$gnome slot=$gid mood=[get_attrib $gnome atr_Mood] cycles=[lindex $guestbeers $gid]"}
						return [list "sparetime_place_end second_beer_mood_limit"]
					}
					# beta1.19: when truly out of beer, don't keep seated guests
					# indefinitely. A partly poured/served tray (Halbzeug_bier)
					# counts as available beer so guests don't leave mid-service.
					set rm_has_barrel [expr {[inv_find this Bier]!=-1}]
					set rm_has_portion [expr {[inv_find this Halbzeug_bier]!=-1}]
					set rm_empty_since [lindex $rm_bar_empty_since $gid]
					set rm_empty_too_long 0
					if {$rm_has_barrel || $rm_has_portion} {
						if {$rm_empty_since>=0} {lrep rm_bar_empty_since $gid -1}
					} else {
						if {$rm_empty_since<0} {
							set rm_empty_since [gettime]
							lrep rm_bar_empty_since $gid $rm_empty_since
						}
						if {[gettime]-$rm_empty_since>=32} {set rm_empty_too_long 1}
					}
					# Vanilla guesttimer counts action cycles, not game seconds.
					# An already placed order needs more patience for grouping (18s)
					# and the actual pouring/serving animation. Never extend the
					# ordinary 30-cycle visit if no order is pending.
					set rm_max_guest_cycles 30
					if {[prod_guest getorder this $gid]>0} {set rm_max_guest_cycles 80}
					if {[lindex $guestbeers $gid]>5 || $rm_empty_too_long || $gti>$rm_max_guest_cycles} {
						lappend rlst "sparetime_place_end"
					} elseif {$rm11_high} {
						# Keep existing orders; do not add a new order at or above 90%.
						lappend rlst "play_anim sitchairloop"
					} else {
$end



$start
$replace
				prod_guest guestset this $i $ref
				return $i
$with
				prod_guest guestset this $i $ref
				rm130_bar_diag RESERVE "gnome=$ref wait_slot=$i slots=[rm130_bar_slots]"
				return $i
$end


$start
$replace
				2 { ;# wartet auf Platzanweisung
					if {$gti>30} {
$with
				2 { ;# wartet auf Platzanweisung
					if {$gti==1 || $gti==10 || $gti==20 || $gti==29} {
						rm130_bar_diag WAIT "gnome=$gnome slot=$gid timer=$gti worker=$current_worker slots=[rm130_bar_slots] states=$gueststates"
					}
					if {$gti>30} {
$end
$start
$replace
				3 { ;# Platz suchen und hinsetzen
					if {$gti>10} {
$with
				3 { ;# Platz suchen und hinsetzen
					rm130_bar_diag SEAT_ATTEMPT "gnome=$gnome slot=$gid timer=$gti guestfree=[prod_guest guestfree this] slots=[rm130_bar_slots] states=$gueststates"
					if {$gti>10} {
$end

$start
$replace
				1 { ;# wartet auf Barkeeper
					if {$gti>10} {
						lappend rlst "sparetime_place_end"
					} elseif {$current_worker} {
						set_guest_state $gid 2
						lappend rlst "sparetime_idle_loop"
					} else {
						lappend rlst "sparetime_idle_loop"
						lappend rlst "sparetime_idle_loop"
						lappend rlst "sparetime_idle_loop"
						lappend rlst "sparetime_idle_loop"
					}
				}
$with
				1 { ;# wartet auf Barkeeper
					# beta1.28: recheck current_worker after ONE idle action, not four.
					# Guesttimer counts checks, so 40 checks keep roughly the
					# old limit of 10 checks * 4 idle actions without a worker.
					if {$gti>40} {
						lappend rlst "sparetime_place_end"
					} elseif {$current_worker} {
						set_guest_state $gid 2
						lappend rlst "sparetime_idle_loop"
					} else {
						lappend rlst "sparetime_idle_loop"
					}
				}
$end

$start
$replace
						lappend rlst "call_method $myref incr_beer_count $gid;sparetime_place_relief sitchairbeerdrink 0.3"
$with
						lappend rlst "call_method $myref incr_beer_count $gid;sparetime_place_relief sitchairbeerdrink 0.225"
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
		# Reassert on loaded saves, also while the Bar is boxed.
$with
		catch {rm112_bar_tick}
		# Reassert on loaded saves, also while the Bar is boxed.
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
        if {$gst==11 || $gst==12} {return beer}
        return ""
    }
	method get_next_action {gnome} {
$end

$start
$replace
					lappend rlst "play_anim sitchairbeerstart"
					set_guest_state $gid 12
$with
					lappend rlst "rm189_unit_begin beer $myref 3;play_anim sitchairbeerstart"
					set_guest_state $gid 12
$end

$start
$replace
						lappend rlst "play_anim sitchairbeerstop"
						set_guest_state $gid 10
$with
						lappend rlst "play_anim sitchairbeerstop"
						lappend rlst "rm189_unit_done beer $myref"
						set_guest_state $gid 10
$end

$start
$replace
						lappend rlst "call_method $myref incr_beer_count $gid;sparetime_place_relief sitchairbeerdrink 0.225"
$with
						lappend rlst "call_method $myref incr_beer_count $gid;sparetime_place_relief sitchairbeerdrink 0.225"
						lappend rlst "rm189_unit_step beer $myref"
$end

$start
$replace
				if {![catch {expr {0}} rm_diag_on] && $rm_diag_on} {
					foreach rm130_path {RevisedMorale_1.0_DIAG.txt} {
$with
				if {![catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_diag_on] && $rm_diag_on} {
					foreach rm130_path {RevisedMorale_1.0_DIAG.txt} {
$end

$start
$replace
		    if {[catch {expr {0}} rm_diag_on] || !$rm_diag_on} {return}
$with
		    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_diag_on] || !$rm_diag_on} {return}
$end

$start
$replace
					if {![catch {expr {0}} rm_diag_on] && $rm_diag_on} {
$with
					if {![catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_diag_on] && $rm_diag_on} {
$end
