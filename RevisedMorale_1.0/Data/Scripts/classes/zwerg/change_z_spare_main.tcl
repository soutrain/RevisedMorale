$start
$replace
						set funposs 1.0
						if {$at_Mo>0.5} {
							if {$funlack+$spt_fun_needs>5} {
								set sparetime_goal "$at_Mo- $at_Mo >(\$funlack-$funlack)"
								set funposs [hmax 1.0 [expr {$funlack-1.0}]]
								set take 0
							} elseif {$at_Mo<0.95} {
								set sparetime_goal "\$at_Mo- $at_Mo >(0.98-$at_Mo)"
								set take 1
							} else {
								set sparetime_goal "$at_Mo- $at_Mo >(-1)"
								set take 2
							}
						} else {
$with
						set funposs 1.0
						# Notfall: keine Ausnahme bei at_Mo<=0.5; nur Maximalwert 4 auf 3 begrenzen.
						if {$funlack+$spt_fun_needs>5} {
							set funposs [hmin 3.0 [hmax 1.0 [expr {$funlack-1.0}]]]
						}
						if {$at_Mo>0.5} {
							if {$funlack+$spt_fun_needs>5} {
								set sparetime_goal "\$at_Mo- $at_Mo >(\$funlack-$funlack)"
								set take 0
							} elseif {$at_Mo<0.95} {
								set sparetime_goal "\$at_Mo- $at_Mo >(0.98-$at_Mo)"
								set take 1
							} else {
								set sparetime_goal "\$at_Mo- $at_Mo >(-1)"
								set take 2
							}
						} else {
$end
$start
$replace
					"fun" {
						set funposs 1.0
						if {$funlack+$spt_fun_needs>5} {
							set sparetime_goal "$at_Mo- $at_Mo >(\$funlack-$funlack)"
							set funposs [hmax 1.0 [expr {$funlack-1.0}]]
							set take 4
						} elseif {$at_Mo<0.95} {
							set sparetime_goal "\$at_Mo- $at_Mo >(0.98-$at_Mo)"
							set take 5
						} else {
							set sparetime_goal "$at_Mo- $at_Mo >(-1)"
							set take 6
						}
						if {[lindex $sparetime_goal 1]>[get_attrib this atr_Mood]+0.01} {
$with
					"fun" {
						set funposs 1.0
						if {$funlack+$spt_fun_needs>5} {
							set sparetime_goal "\$at_Mo- $at_Mo >(\$funlack-$funlack)"
							set funposs [hmax 1.0 [expr {$funlack-1.0}]]
							set take 4
						} elseif {$at_Mo<0.95} {
							set sparetime_goal "\$at_Mo- $at_Mo >(0.98-$at_Mo)"
							set take 5
						} else {
							set sparetime_goal "\$at_Mo- $at_Mo >(-1)"
							set take 6
						}
						if {[lindex $sparetime_goal 1]>[get_attrib this atr_Mood]+0.01} {
$end
$start
$replace
			if {$maxstriker>$cstriker} {set work_strike 1} {set work_strike 0}
		}
		set civ_state [hmax $civ_state 0.05]
		set spt_fun_needs [hmax [expr {int($civ_state*10)}] 2]
		set imode 1
		foreach mode {place home sex prtn} {
			set timedist [expr {$ctime-[subst \$spt_last_$mode]}]
$with
			if {$maxstriker>$cstriker} {set work_strike 1} {set work_strike 0}
		}
		set civ_state [hmax $civ_state 0.05]
		set spt_fun_needs [hmin [hmax [expr {int($civ_state*10)}] 2] 5]
		set imode 1
		foreach mode {place home sex prtn} {
			set timedist [expr {$ctime-[subst \$spt_last_$mode]}]
$end
$start
$replace
		global $change_var
		global stt_${name}civ_$place
		set $change_var [expr {[subst \$$change_var]*0.3+([subst \$stt_${name}civ_$place]+0.2)*0.7}]
	}	
	proc sparetime_eat_variety {} {
		global funloss_eatvariety
		global sparetime_recent_food sparetime_eatclasses
		set val [expr {(10-[llength $sparetime_recent_food])*0.04+0.1}]
		foreach item $sparetime_eatclasses {
			set cnt [lcount $sparetime_recent_food $item]
			if {$cnt} {
				fincr val [expr {(15-$cnt)*0.01}]
			}
		}
		set funloss_eatvariety $val
	}
	proc sparetime_place_variety {} {
		global funloss_placevariety spt_favplaces sparetime_recent_fun
		set val [expr {(10-[llength $sparetime_recent_fun])*0.01+0.2}]
		set places {pub tht dsc fit bwl}
		foreach item [concat $places $spt_favplaces] {
			set cnt [lcount $sparetime_recent_fun $item]
			if {$cnt} {
				fincr val [expr {(15-$cnt)*0.008}]
			}
		}
		set funloss_placevariety $val
$with
		global $change_var
		global stt_${name}civ_$place
		set $change_var [expr {[subst \$$change_var]*0.3+([subst \$stt_${name}civ_$place]+0.2)*0.7}]
	}
	proc sparetime_eat_variety {} {
		global funloss_eatvariety
		global sparetime_recent_food sparetime_eatclasses
		set num_unique [llength [lsort -unique $sparetime_recent_food]]
		set empty_slots [expr {[llength $sparetime_eatclasses] - [llength $sparetime_recent_food]}]
		set val [expr {(2+$num_unique+[hmax 0 $empty_slots]) * 0.1}]
		
		set funloss_eatvariety $val
	}
	proc sparetime_place_variety {} {
		global funloss_placevariety spt_favplaces sparetime_recent_fun
		# Always keep the actual variety score, including during protection.
		set val [expr {(10-[llength $sparetime_recent_fun])*0.01+0.2}]
		set places {pub tht dsc fit bwl}
		foreach item [concat $places $spt_favplaces] {
			set cnt [lcount $sparetime_recent_fun $item]
			if {$cnt} {
				fincr val [expr {(15-$cnt)*0.008}]
			}
		}
		set funloss_placevariety $val
$end
$start
$replace
		global tll_fl_funstations
		set sumloss 0.0
		set moodfactor 0.003
		if {$civ_state>$funloss_eatvariety} {
			set moodloss [expr {$civ_state-$funloss_eatvariety}]
			sparetime_talkissue_entry "eat" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatvariety $moodloss
			fincr sumloss $moodloss
		}
		if {$civ_state>$funloss_placevariety} {
			set moodloss [expr {$civ_state-$funloss_placevariety}]
			sparetime_talkissue_entry "fun" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_placevariety $moodloss
			fincr sumloss $moodloss
		}
		if {$civ_state>$funloss_eatquality} {
			set moodloss [expr {($civ_state-$funloss_eatquality)*0.5}]
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatquality $moodloss
			fincr sumloss $moodloss
		}
		if {$civ_state>$funloss_slpquality} {
			set moodloss [expr {$civ_state-$funloss_slpquality}]
			sparetime_talkissue_entry "slp" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_slpquality $moodloss
			fincr sumloss $moodloss
		}
		if {$civ_state>$funloss_homequality} {
			set moodloss [expr {($civ_state-$funloss_homequality)*0.5}]
			sparetime_talkissue_entry "fun" [expr {$moodloss*0.4}] 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_homequality $moodloss
			fincr sumloss $moodloss
		}
		if {$civ_state>$funloss_bthquality} {
			set moodloss [expr {$civ_state-$funloss_bthquality}]
			sparetime_talkissue_entry "bth" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_bthquality $moodloss
			fincr sumloss $moodloss
		}
		if {$civ_state>$funloss_slpquality} {
			set moodloss [expr {$civ_state-$funloss_slpquality}]
			sparetime_talkissue_entry "slp" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_slpquality $moodloss
			fincr sumloss $moodloss
		}
		set funstations 0
		for {set i 1} {$i<17} {set i [expr {$i<<1}]} {
			if {$i&$spt_fun_stations} {
$with
		global tll_fl_funstations
		set sumloss 0.0
		set moodfactor 0.003
		# RM beta1.31: adult age, not birth age. Existing saves use the
		# original 1200-second grow-up interval if no exact timestamp exists.
		set rm131_now [gettime]
		set rm131_adult_start [expr {$::birthtime+1200}]
		set rm131_age_source estimated
		if {[info exists ::rm131_adult_since] && $::rm131_adult_since >= $::birthtime && $::rm131_adult_since <= $rm131_now} {
			set rm131_adult_start $::rm131_adult_since
			set rm131_age_source actual
		}
		set rm131_adult_age [expr {[hmax 0 [expr {$rm131_now-$rm131_adult_start}]]}]
		set rm131_protect1 [expr {$rm131_adult_age < 1800}]
		set rm131_protect2 [expr {$rm131_adult_age < 3600}]
		# Store actual qualities and variety; only skip the corresponding losses.
		set rm131_phase [list $rm131_protect1 $rm131_protect2 $rm131_age_source]
		if {![info exists ::rm131_last_protection] || $::rm131_last_protection != $rm131_phase} {
			set ::rm131_last_protection $rm131_phase
			catch {rm122d_log YOUNG_PROTECTION "adult_age=$rm131_adult_age source=$rm131_age_source quality1=$rm131_protect1 quality2_variety=$rm131_protect2"}
		}
		# Home quality decays once per complete day since the last successful
		# home activity. Catch up missed days on old saves; never apply twice.
		global spt_last_home rm131_home_decay_until
		if {![info exists rm131_home_decay_until] || $rm131_home_decay_until < $spt_last_home} {
			set rm131_home_decay_until $spt_last_home
		}
		set rm131_days [expr {int(($rm131_now-$rm131_home_decay_until)/1800.0)}]
		if {$rm131_days > 0} {
			set rm131_old_home $funloss_homequality
			set funloss_homequality [expr {0.2+($funloss_homequality-0.2)*pow(0.3,$rm131_days)}]
			set rm131_home_decay_until [expr {$rm131_home_decay_until+1800*$rm131_days}]
			catch {rm122d_log HOME_QUALITY_DECAY "days=$rm131_days last_home=$spt_last_home until=$rm131_home_decay_until old=$rm131_old_home new=$funloss_homequality"}
		}
		set civ_require [hmin $civ_state [expr {[llength $::sparetime_eatclasses]*0.1}]]
		if {!$rm131_protect2 && $civ_require>$funloss_eatvariety} {
			set moodloss [expr {$civ_require-$funloss_eatvariety}]
			sparetime_talkissue_entry "eat" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatvariety $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr {([llength $::spt_favplaces]+[llength {pub dsc tht fit bwl}])*0.1}]]
		if {!$rm131_protect2 && $civ_require>$funloss_placevariety} {
			set moodloss [expr {$civ_require-$funloss_placevariety}]
			sparetime_talkissue_entry "fun" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_placevariety $moodloss
			fincr sumloss $moodloss
		}
		# RM beta1.1: an additional civic requirement for *different* entertainment
		# types actually used in the last 10 successful entertainment visits.
		# Keep the original frequency/favourite-based variety score untouched.
		global sparetime_recent_fun
		set rm11_fun_types 0
		foreach rm11_type {pub tht dsc fit bwl} {
			if {[lsearch -exact $sparetime_recent_fun $rm11_type] != -1} {
				incr rm11_fun_types
			}
		}
		# A more advanced civilization expects more types, up to five.
		set rm11_fun_target [hmin 5 [hmax 2 [expr {int($civ_state*10)}]]]
		set rm11_fun_missing [hmax 0 [expr {$rm11_fun_target-$rm11_fun_types}]]
		set rm11_fun_extra_raw 0.0
		# Respect the two complete adult-game-day variety protection.
		if {!$rm131_protect2 && $rm11_fun_missing > 0} {
			set rm11_fun_extra_raw [expr {$rm11_fun_missing*0.08}]
			if {$rm11_fun_types == 2 || $rm11_fun_types == 3} {
				set rm11_fun_extra_raw [expr {$rm11_fun_extra_raw*0.9}]
			}
			set moodloss [expr {$moodfactor*$rm11_fun_extra_raw}]
			fincr tll_fl_placevariety $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr $::stt_eatciv_Luxuskueche+0.19]]
		if {!$rm131_protect2 && $civ_require>$funloss_eatquality} {
			set moodloss [expr {($civ_require-$funloss_eatquality)*0.5}]
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatquality $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr $::stt_slpciv_Luxusschlafzimmer+0.19]]
		if {!$rm131_protect1 && $civ_require>$funloss_slpquality} {
			set moodloss [expr {$civ_require-$funloss_slpquality}]
			sparetime_talkissue_entry "slp" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_slpquality $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr $::stt_homeciv_Luxuswohnzimmer+0.19]]
		if {!$rm131_protect1 && $civ_require>$funloss_homequality} {
			set moodloss [expr {($civ_require-$funloss_homequality)*1.0}]
			sparetime_talkissue_entry "fun" [expr {$moodloss*0.4}] 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_homequality $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr $::stt_bthciv_Luxusbad+0.19]]
		if {!$rm131_protect1 && $civ_require>$funloss_bthquality} {
			set moodloss [expr {($civ_require-$funloss_bthquality)*1.4}]
			sparetime_talkissue_entry "bth" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_bthquality $moodloss
			fincr sumloss $moodloss
		}
		set funstations 0
		for {set i 1} {$i<17} {set i [expr {$i<<1}]} {
			if {$i&$spt_fun_stations} {
$end

$start
$replace
				set spt_talkfind_counter 0
			}
	//		log "[get_objname this]: $sparetime_future"
			set own [get_owner this]
			set sparetime_is_on 1
$with
				set spt_talkfind_counter 0
			}
	//		log "[get_objname this]: $sparetime_future"
			# RM beta1.2: Prioritize a bath once per free shift when the gnome is
			# dirty or has not yet experienced useful bath quality. Only when a
			# completed, available bath actually exists. Normal urgent food and
			# sleep decisions are still handled by sparetime_decide_occup.
			set ::rm12_bath_priority 0
			set rm12_bath_reason none
			if {$spt_bath_desire>=3.0} {
				set rm12_bath_reason dirty
			} elseif {$civ_state>=0.35 && $funloss_bthquality<0.30} {
				set rm12_bath_reason quality
			}
			set rm12_bath_available 0
			if {$rm12_bath_reason!="none" && [get_remaining_sparetime this]>=3.0} {
				set rm12_range [sparetime_searchrange]
				set rm12_halfrange [expr {$rm12_range*0.5}]
				set rm12_baths [sparetime this queryrect bath -$rm12_range -$rm12_halfrange $rm12_range $rm12_halfrange]
				if {$rm12_baths!=0} {
					foreach rm12_bath $rm12_baths {
						if {![get_prod_pack $rm12_bath] && [get_buildupstate $rm12_bath] && [prod_guest guestfree $rm12_bath]!=-1} {
							set rm12_bath_available 1
							break
						}
					}
				}
			}
			if {$rm12_bath_available} {
				set rm12_bath_idx [lsearch -exact $sparetime_future bth]
				if {$rm12_bath_idx>=0} {
					set sparetime_future [lreplace $sparetime_future $rm12_bath_idx $rm12_bath_idx]
				}
				if {[lindex $sparetime_future 0]=="eat"} {
					set sparetime_future [linsert $sparetime_future 1 bth]
				} else {
					set sparetime_future [linsert $sparetime_future 0 bth]
				}
				set ::rm12_bath_priority 1
			}
			set own [get_owner this]
			set sparetime_is_on 1
$end

$start
$replace
							"bth" {set spt_sc_value [expr {1.0-$spt_bath_desire*0.01}]}
$with
							"bth" {
								set rm12_bath_urge $spt_bath_desire
								if {[info exists ::rm12_bath_priority] && $::rm12_bath_priority} {
									set rm12_bath_urge [hmax $rm12_bath_urge 5.0]
								}
								set spt_sc_value [expr {1.0-$rm12_bath_urge*0.04}]
							}
$end
$start
$replace
		set bestexp [get_bestexp this]
$with
		# RevisedMoral 1.7: Weights affect leisure favourites only, not the real XP.
		set bestexp ""
		set rm17_bestscore 0.0
		foreach {rm17_exp rm17_weight} {
			exp_Stein 0.5
			exp_Holz 0.7
			exp_Nahrung 0.8
			exp_Transport 1.0
			exp_Metall 1.4
			exp_Kampf 1.2
			exp_Service 2.0
			exp_Energie 2.5
		} {
			set rm17_score [expr {[get_attrib this $rm17_exp]*$rm17_weight}]
			if {$rm17_score > $rm17_bestscore} {
				set rm17_bestscore $rm17_score
				set bestexp $rm17_exp
			}
		}
$end

$start
$replace
		set at_Mo [get_attrib this atr_Mood]
		if { [sparetime_decide_occup] } {
$with
		set at_Mo [get_attrib this atr_Mood]
		catch {rm133_spare_snapshot}
		if { [sparetime_decide_occup] } {
$end

$start
$replace
			log "[get_objname this] $current_occupation -> $current_wish_occupation"
$with
			log "[get_objname this] $current_occupation -> $current_wish_occupation"
			catch {if {[string match -nocase *Peder* [get_objname this]]||$sparetime_current_place=="Disco"} {rm122d_log OCC_CHANGE "from=$current_occupation to=$current_wish_occupation mood=$at_Mo alert=$at_Al food=$at_Nu goal=[list $sparetime_goal] remaining=[get_remaining_sparetime this]"}}
$end

$start
$replace
						set spt_fun_portion [expr {(1.0-$at_Mo)/$funposs}]
						if {[lindex $sparetime_goal 1]>[get_attrib this atr_Mood]+0.01} {
$with
						set spt_fun_portion [expr {((1.0-0.667*$at_Mo)*0.667)*2.0/($funposs+1.0)}]
						if {[lindex $sparetime_goal 1]>[get_attrib this atr_Mood]+0.01} {
$end

$start
$replace
						}
						if {[is_selected this]} {log $sparetime_goal}
						set spt_fun_portion [expr {(1.0-$at_Mo)/$funposs}]
$with
						}
						if {[is_selected this]} {log $sparetime_goal}
						set spt_fun_portion [expr {((1.0-0.667*$at_Mo)*0.667)*2.0/($funposs+1.0)}]
$end
$start
$replace
			set sparetime_history {}
			set sparetime_goal_reached 2
$with
			set sparetime_history {}
			# RM139: next talk invitation only after a completed/failed entertainment visit.
			set rm139_wait_for_ug 0
			set rm139_talk_exchanged 0
			set sparetime_goal_reached 2
$end
$start
$replace
	set spt_talk_count 0
	set talk_history {4}
$with
	set spt_talk_count 0
	set rm139_talk_exchanged 0
	set rm139_wait_for_ug 0
	set talk_history {4}
$end
$start
$replace
	method ask_for_talk {} {
		if {[llength $talk_partner]>2} {return 0}
$with
	method rm139_mark_talk_heard {} {set rm139_talk_exchanged 1}
	method ask_for_talk {} {
		if {$rm139_wait_for_ug} {return 0}
		if {[llength $talk_partner]>2} {return 0}
$end
$start
$replace
		if { [tasklist_cnt this] } {
			set command [tasklist_get this 0]
			tasklist_rem this 0
	//		log "spare:$command"
			eval $command
			return
		}
$with
		if { [tasklist_cnt this] } {
			# RM139: pending leisure tasks must not indefinitely delay food below 20%.
			if {$current_occupation=="fun" && [get_attrib this atr_Nutrition]<0.20 && [sparetime_eat_check]} {
				tasklist_clear this
				catch {rm122d_log RM139_FOOD_PREEMPT "food=[get_attrib this atr_Nutrition] mode=$sparetime_fun_mode"}
			} else {
				set command [tasklist_get this 0]
				tasklist_rem this 0
		//		log "spare:$command"
				eval $command
				return
			}
		}
$end
$start
$replace
		set eat_check0 [sparetime_eat_check]
		set maychange 0
$with
		set eat_check0 [sparetime_eat_check]
		set rm139_food_critical [expr {$at_Nu<0.20 && $eat_check0}]
		set maychange 0
$end
$start
$replace
		if {$is_emergency} {set sparetime_emergency 1} {set sparetime_emergency 0}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
$with
		if {$is_emergency} {set sparetime_emergency 1} {set sparetime_emergency 0}
		# RM139: food takes precedence even over a mood minimum goal.
		# Bath with valid beta1.2 priority also bypasses the mood lock,
		# but NEVER competes with critical food or severe exhaustion.
		set rm139_bath_override 0
		if {$rm139_food_critical} {
			set sparetime_first_option "eat"
			set sparetime_emergency 1
			catch {rm122d_log RM139_FOOD_PRIORITY "food=$at_Nu mood=$at_Mo alert=$at_Al"}
		} elseif {$sparetime_first_option=="fun" && [info exists ::rm12_bath_priority] && $::rm12_bath_priority && !$has_bathed && $spt_bath_desire>=3.0 && [lsearch -exact $sparetime_future bth]>=0 && $at_Nu>=0.30 && $at_Al>=0.30} {
			set rm139_bath_override 1
			set sparetime_first_option "bth"
			set sparetime_emergency 0
			catch {rm122d_log RM139_BATH_PRIORITY "bath_desire=$spt_bath_desire food=$at_Nu mood=$at_Mo alert=$at_Al"}
		}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
$end
$start
$replace
			if {$sparetime_mingoal!=""} {
				if "$sparetime_mingoal" {
$with
			if {$sparetime_mingoal!="" && !$rm139_food_critical && !$rm139_bath_override} {
				if "$sparetime_mingoal" {
$end
$start
$replace
		set sparetime_fun_history {}
//		log "change to work"
$with
		set sparetime_fun_history {}
		set rm139_wait_for_ug 0
		set rm139_talk_exchanged 0
//		log "change to work"
$end
$start
$replace
			set rm139_talk_exchanged 0
			set sparetime_goal_reached 2
$with
			set rm139_talk_exchanged 0
			# RM140: initial talk phase, 10->30 search, retries in game seconds.
			set rm140_talk_attempts 0
			set rm140_talk_next 0.0
			set rm140_talk_done 0
			set sparetime_goal_reached 2
$end
$start
$replace
	set rm139_wait_for_ug 0
	set talk_history {4}
$with
	set rm139_wait_for_ug 0
	set rm140_talk_attempts 0
	set rm140_talk_next 0.0
	set rm140_talk_done 0
	set talk_history {4}
$end
$start
$replace
		set rm139_wait_for_ug 0
		set rm139_talk_exchanged 0
//		log "change to work"
$with
		set rm139_wait_for_ug 0
		set rm139_talk_exchanged 0
		set rm140_talk_attempts 0
		set rm140_talk_next 0.0
		set rm140_talk_done 0
//		log "change to work"
$end
$start
$replace
						if {$at_Mo<0.5&&[hmin $at_Al $at_Nu]<$at_Mo+0.2} {
							set sparetime_mingoal "\$at_Mo<$at_Mo+0.2"
						}
$with
						# RM140: no fixed mood regeneration minimum before other needs.
$end
$start
$replace
		if {$sparetime_goal_reached==2} {
			set sparetime_mingoal ""
		}
$with
		if {$sparetime_goal_reached==2} {
			set sparetime_mingoal ""
		}
		# RM140: never enforce an inherited mood minimum goal (e.g. old save).
		if {[string first "at_Mo" $sparetime_mingoal]>=0} {set sparetime_mingoal ""}
$end
$start
$replace
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
$with
		# RM140: initial talk window; a missed talk search cannot suppress urgent hunger/sleep.
		# A pending bath/eat may resume after three unsuccessful 10->30 attempts.
		global rm140_talk_done rm140_talk_attempts
		if {!$rm140_talk_done && $rm140_talk_attempts<3 && !$rm139_food_critical && ($sparetime_first_option=="eat" || $sparetime_first_option=="bth")} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM140_DEFER_NEED "attempts=$rm140_talk_attempts until=3 food=$at_Nu"}
		}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
$end
$start
$replace
				if {$sparetime_goal_reached<2&&($current_wish_occupation!="eat"||$eat_check)} {
$with
				# RM140: no mood-target lock holding FUN against newly prioritised needs.
				if {$sparetime_goal_reached<2 && $current_wish_occupation!="fun" && ($current_wish_occupation!="eat"||$eat_check)} {
$end

$start
$replace
			set rm139_wait_for_ug 0
			set rm139_talk_exchanged 0
			# RM140: initial talk phase, 10->30 search, retries in game seconds.
$with
			set rm139_wait_for_ug 0
			set rm139_talk_exchanged 0
			set rm141_talk_seen 0
			catch {rm122d_log RM141_SHIFT_RESET "first_talk=0"}
			# RM140: initial talk phase, 10->30 search, retries in game seconds.
$end

$start
$replace
	set rm139_wait_for_ug 0
	set rm140_talk_attempts 0
	set rm140_talk_next 0.0
$with
	set rm139_wait_for_ug 0
	set rm141_talk_seen 0
	set rm140_talk_attempts 0
	set rm140_talk_next 0.0
$end

$start
$replace
		set rm139_wait_for_ug 0
		set rm139_talk_exchanged 0
		set rm140_talk_attempts 0
$with
		set rm139_wait_for_ug 0
		set rm139_talk_exchanged 0
		set rm141_talk_seen 0
		set rm140_talk_attempts 0
$end

$start
$replace
	method ask_for_talk {} {
		if {$rm139_wait_for_ug} {return 0}
		if {[llength $talk_partner]>2} {return 0}
$with
	method ask_for_talk {} {
		if {$rm139_wait_for_ug} {return 0}
		# RM141: do not interrupt active UG approach/service even after an earlier UG failed.
		if {$sparetime_fun_mode=="place"} {
			catch {rm122d_log RM141_TALK_REJECT "reason=active_ug ref=$sparetime_current_place_ref place=$sparetime_current_place"}
			return 0
		}
		if {[llength $talk_partner]>2} {return 0}
$end

$start
$replace
	method start_talk {ref} {
		if {$talk_partner==""} {
$with
	method start_talk {ref} {
		catch {rm122d_log RM141_INCOMING_TALK "from=$ref mode=$sparetime_fun_mode lock=$rm139_wait_for_ug first_seen=$rm141_talk_seen ref=$sparetime_current_place_ref"}
		if {$talk_partner==""} {
$end

$start
$replace
			set rm141_talk_seen 0
			catch {rm122d_log RM141_SHIFT_RESET "first_talk=0"}
$with
			set rm141_talk_seen 0
			set rm142_bath_priority 0
			set rm142_bath_visit_completed 0
			set rm142_bathed_this_shift 0
			set rm142_toilet_this_shift 0
			set rm142_bath_action_done_in_visit 0
			set rm142_bar_wait_pending 0
			set rm142_bar_wait_deadline 0.0
			set rm142_bar_retry_next 0.0
			catch {rm122d_log RM141_SHIFT_RESET "first_talk=0"}
$end

$start
$replace
			set ::rm12_bath_priority 0
			set rm12_bath_reason none
$with
			set ::rm12_bath_priority 0
			set rm142_bath_priority 0
			set rm12_bath_reason none
$end

$start
$replace
				set ::rm12_bath_priority 1
			}
			set own [get_owner this]
$with
				set ::rm12_bath_priority 1
				set rm142_bath_priority 1
			}
			set own [get_owner this]
$end

$start
$replace
	set rm141_talk_seen 0
	set rm140_talk_attempts 0
	set rm140_talk_next 0.0
$with
	set rm141_talk_seen 0
	set rm142_bath_priority 0
	set rm142_bath_visit_completed 0
	set rm142_bathed_this_shift 0
	set rm142_toilet_this_shift 0
	set rm142_bath_action_done_in_visit 0
	set rm142_bar_wait_pending 0
	set rm142_bar_wait_deadline 0.0
	set rm142_bar_retry_next 0.0
	set rm140_talk_attempts 0
	set rm140_talk_next 0.0
$end

$start
$replace
		set rm141_talk_seen 0
		set rm140_talk_attempts 0
$with
		set rm141_talk_seen 0
		set rm142_bath_priority 0
		set rm142_bath_visit_completed 0
		set rm142_bathed_this_shift 0
		set rm142_toilet_this_shift 0
		set rm142_bath_action_done_in_visit 0
		set rm142_bar_wait_pending 0
		set rm142_bar_wait_deadline 0.0
		set rm142_bar_retry_next 0.0
		set rm140_talk_attempts 0
$end

$start
$replace
		global sparetime_future sparetime_history sparetime_emchange_initial spt_bath_desire has_bathed
		global declog
$with
		global sparetime_future sparetime_history sparetime_emchange_initial spt_bath_desire has_bathed
		global sparetime_fun_mode sparetime_current_place_ref rm142_bath_priority rm142_bath_visit_completed
		global declog
$end

$start
$replace
								if {[info exists ::rm12_bath_priority] && $::rm12_bath_priority} {
									set rm12_bath_urge [hmax $rm12_bath_urge 5.0]
								}
$with
								if {$rm142_bath_priority && !$rm142_bath_visit_completed} {
									set rm12_bath_urge [hmax $rm12_bath_urge 5.0]
								}
$end

$start
$replace
		} elseif {$sparetime_first_option=="fun" && [info exists ::rm12_bath_priority] && $::rm12_bath_priority && !$has_bathed && $spt_bath_desire>=3.0 && [lsearch -exact $sparetime_future bth]>=0 && $at_Nu>=0.30 && $at_Al>=0.30} {
$with
		} elseif {$sparetime_first_option=="fun" && $rm142_bath_priority && !$rm142_bath_visit_completed && !$has_bathed && $spt_bath_desire>=3.0 && [lsearch -exact $sparetime_future bth]>=0 && $at_Nu>=0.30 && $at_Al>=0.30 && !($current_occupation=="fun" && $sparetime_fun_mode=="place")} {
$end

$start
$replace
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
$with
		# RM142: bath is deferred while an UG approach, reservation, or service is active.
		# This applies to normal bath decisions as well as RM139 priority override;
		# critical food and sleeping priorities remain untouched.
		if {$sparetime_first_option=="bth" && $current_occupation=="fun" && $sparetime_fun_mode=="place" && $sparetime_current_place_ref && [obj_valid $sparetime_current_place_ref]} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM142_BATH_DEFER_UG "ref=$sparetime_current_place_ref desire=$spt_bath_desire done=$rm142_bath_visit_completed"}
		}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
$end

$start
$replace
		set funlack [expr {$spt_fun_needs-$funstations}]
		fun_log " funlack: $funlack ($spt_fun_stations - $spt_fun_needs)"
$with
		set funlack [expr {$spt_fun_needs-$funstations}]
		# RM143: finished bath sequence should close through the regular dispatcher.
		global rm142_bath_action_done_in_visit
		if {$current_occupation=="bth" && $has_bathed>=5 && $rm142_bath_action_done_in_visit} {
			set sparetime_goal ""
			set sparetime_goal_reached 2
			set sparetime_mingoal ""
			set current_wish_occupation "fun"
			catch {rm122d_log RM143_BATH_FINISH_REQUEST "desire=$spt_bath_desire"}
		}
		fun_log " funlack: $funlack ($spt_fun_stations - $spt_fun_needs)"
$end

$start
$replace
		# RM140: initial talk window; a missed talk search cannot suppress urgent hunger/sleep.
$with
		# RM143: a completed bath visit is not a reason for another bath in this shift.
		# This only changes voluntary bath selection, not eating or sleeping.
		if {($rm142_bath_visit_completed || ($current_occupation=="bth" && $has_bathed>=5 && $rm142_bath_action_done_in_visit)) && $sparetime_first_option=="bth"} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM143_BATH_REPEAT_REJECT "desire=$spt_bath_desire"}
		}
		# RM140: initial talk window; a missed talk search cannot suppress urgent hunger/sleep.
$end

$start
$replace
		if {$sparetime_future==""&&!$sparetime_emergency&&$spt_bath_desire>6.0} {
$with
		if {$sparetime_future==""&&!$sparetime_emergency&&$spt_bath_desire>6.0&&!$rm142_bath_visit_completed} {
$end

$start
$replace
	method rm139_mark_talk_heard {} {set rm139_talk_exchanged 1}
	method ask_for_talk {} {
$with
	method rm139_mark_talk_heard {} {set rm139_talk_exchanged 1}
	method rm143_theater_diag {event fields} {catch {rm122d_log $event $fields}}
	method ask_for_talk {} {
$end

$start
$replace
			set rm142_bar_retry_next 0.0
			catch {rm122d_log RM141_SHIFT_RESET
$with
			set rm142_bar_retry_next 0.0
			set rm144_theater_wait_pending 0
			set rm144_theater_wait_deadline 0.0
			set rm144_theater_retry_next 0.0
			catch {rm122d_log RM141_SHIFT_RESET
$end

$start
$replace
	set rm142_bar_retry_next 0.0
	set rm140_talk_attempts 0
$with
	set rm142_bar_retry_next 0.0
	set rm144_theater_wait_pending 0
	set rm144_theater_wait_deadline 0.0
	set rm144_theater_retry_next 0.0
	set rm140_talk_attempts 0
$end

$start
$replace
		set rm142_bar_retry_next 0.0
		set rm140_talk_attempts 0
$with
		set rm142_bar_retry_next 0.0
		set rm144_theater_wait_pending 0
		set rm144_theater_wait_deadline 0.0
		set rm144_theater_retry_next 0.0
		set rm140_talk_attempts 0
$end

$start
$replace
			set rm142_bath_visit_completed 0
			set rm142_bathed_this_shift 0
$with
			set rm142_bath_visit_completed 0
			set rm149_home_done 0
			set rm142_bathed_this_shift 0
$end

$start
$replace
	set rm142_bath_visit_completed 0
	set rm142_bathed_this_shift 0
$with
	set rm142_bath_visit_completed 0
	set rm149_home_done 0
	set rm142_bathed_this_shift 0
$end

$start
$replace
		set rm142_bath_visit_completed 0
		set rm142_bathed_this_shift 0
$with
		set rm142_bath_visit_completed 0
		set rm149_home_done 0
		set rm142_bathed_this_shift 0
$end

$start
$replace
		if {$current_occupation=="bth" && $has_bathed>=5 && $rm142_bath_action_done_in_visit} {
$with
		if {$current_occupation=="bth" && $rm142_bath_action_done_in_visit} {
$end

$start
$replace
		if {($rm142_bath_visit_completed || ($current_occupation=="bth" && $has_bathed>=5 && $rm142_bath_action_done_in_visit)) && $sparetime_first_option=="bth"} {
$with
		if {($rm142_bath_visit_completed || ($current_occupation=="bth" && $rm142_bath_action_done_in_visit)) && $sparetime_first_option=="bth"} {
$end

$start
$replace
		global sparetime_fun_mode sparetime_current_place_ref rm142_bath_priority rm142_bath_visit_completed
		global declog
$with
		global sparetime_fun_mode sparetime_current_place_ref rm142_bath_priority rm142_bath_visit_completed
		global rm149_home_done rm141_talk_seen
		global declog
$end

$start
$replace
		global rm149_home_done rm141_talk_seen
		global declog
$with
		global rm149_home_done rm141_talk_seen
		if {![info exists rm149_home_done]} {set rm149_home_done 0}
		global declog
$end

$start
$replace
		} elseif {$sparetime_first_option=="fun" && $rm142_bath_priority && !$rm142_bath_visit_completed && !$has_bathed && $spt_bath_desire>=3.0 && [lsearch -exact $sparetime_future bth]>=0 && $at_Nu>=0.30 && $at_Al>=0.30 && !($current_occupation=="fun" && $sparetime_fun_mode=="place")} {
$with
		} elseif {$sparetime_first_option=="fun" && $rm141_talk_seen && $rm142_bath_priority && !$rm142_bath_visit_completed && !$has_bathed && $spt_bath_desire>=3.0 && [lsearch -exact $sparetime_future bth]>=0 && $at_Nu>=0.30 && $at_Al>=0.30 && !($current_occupation=="fun" && ($sparetime_fun_mode=="place" || $sparetime_fun_mode=="home" || $sparetime_fun_mode=="sex"))} {
$end

$start
$replace
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
$with
		# RM149: before the first real conversation, the bathroom cannot count as a
		# required leisure stage. Eating and sleeping still take priority.
		if {!$rm141_talk_seen && $sparetime_first_option=="bth" && $current_occupation!="bth"} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
		}
		# Once the living room is done, the bathroom is mandatory before any UG.
		# Check availability to avoid repeated dead-end transitions.
		if {$rm141_talk_seen && $rm149_home_done && !$rm142_bath_visit_completed && $current_occupation=="fun" && ($sparetime_fun_mode=="none" || $sparetime_fun_mode=="self" || $sparetime_fun_mode=="") && $at_Nu>=0.30 && $at_Al>=0.30 && !$rm139_food_critical} {
			set rm149_bath_possible 0
			set rm149_range [sparetime_searchrange]
			set rm149_half [expr {$rm149_range*0.5}]
			set rm149_baths [sparetime this queryrect bath -$rm149_range -$rm149_half $rm149_range $rm149_half]
			if {$rm149_baths!=0} {
				foreach rm149_b $rm149_baths {
					if {[obj_valid $rm149_b] && [get_buildupstate $rm149_b] && ![get_prod_pack $rm149_b] && [prod_guest guestfree $rm149_b]!=-1} {
						set rm149_bath_possible 1
						break
					}
				}
			}
			if {$rm149_bath_possible} {
				set sparetime_first_option "bth"
				set sparetime_emergency 0
				set rm139_bath_override 1
				catch {rm122d_log RM149_BATH_REQUIRED "talk=1 home=1 bath=0"}
			}
		}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
$end

$start
$replace
		}
		set funlack [expr {$spt_fun_needs-$funstations}]
		# RM143: finished bath sequence should close through the regular dispatcher.
		global rm142_bath_action_done_in_visit
		if {$current_occupation=="bth" && $rm142_bath_action_done_in_visit} {
			set sparetime_goal ""
			set sparetime_goal_reached 2
			set sparetime_mingoal ""
			set current_wish_occupation "fun"
$with
		}
		set funlack [expr {$spt_fun_needs-$funstations}]
		# RM143: finished bath sequence should close through the regular dispatcher.
		global rm142_bath_action_done_in_visit
		if {$current_occupation=="bth" && $has_bathed>=5} {
			set sparetime_future [lnand "bth" $sparetime_future]
			set sparetime_goal ""
			set sparetime_goal_reached 2
			set sparetime_mingoal ""
			set current_wish_occupation "fun"
$end

$start
$replace
			catch {rm122d_log RM139_BATH_PRIORITY "bath_desire=$spt_bath_desire food=$at_Nu mood=$at_Mo alert=$at_Al"}
		}
		# RM143: a completed bath visit is not a reason for another bath in this shift.
		# This only changes voluntary bath selection, not eating or sleeping.
		if {($rm142_bath_visit_completed || ($current_occupation=="bth" && $rm142_bath_action_done_in_visit)) && $sparetime_first_option=="bth"} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM143_BATH_REPEAT_REJECT "desire=$spt_bath_desire"}
$with
			catch {rm122d_log RM139_BATH_PRIORITY "bath_desire=$spt_bath_desire food=$at_Nu mood=$at_Mo alert=$at_Al"}
		}
		# RM143: a completed bath visit is not a reason for another bath in this shift.
		# This only changes voluntary bath selection, not eating or sleeping.
		if {$sparetime_first_option=="bth" && (($rm142_bath_visit_completed && $current_occupation!="bth") || ($current_occupation=="bth" && $has_bathed>=5) || ($current_occupation!="bth" && ![rm150_has_facility bath]))} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM143_BATH_REPEAT_REJECT "desire=$spt_bath_desire"}
$end

$start
$replace
			set rm139_bath_override 0
		}
		# Once the living room is done, the bathroom is mandatory before any UG.
		# Check availability to avoid repeated dead-end transitions.
		if {$rm141_talk_seen && $rm149_home_done && !$rm142_bath_visit_completed && $current_occupation=="fun" && ($sparetime_fun_mode=="none" || $sparetime_fun_mode=="self" || $sparetime_fun_mode=="") && $at_Nu>=0.30 && $at_Al>=0.30 && !$rm139_food_critical} {
			set rm149_bath_possible 0
			set rm149_range [sparetime_searchrange]
			set rm149_half [expr {$rm149_range*0.5}]
			set rm149_baths [sparetime this queryrect bath -$rm149_range -$rm149_half $rm149_range $rm149_half]
			if {$rm149_baths!=0} {
				foreach rm149_b $rm149_baths {
					if {[obj_valid $rm149_b] && [get_buildupstate $rm149_b] && ![get_prod_pack $rm149_b] && [prod_guest guestfree $rm149_b]!=-1} {
						set rm149_bath_possible 1
						break
					}
				}
$with
			set rm139_bath_override 0
		}
		# Once the living room is done, the bathroom is mandatory before any UG.
		# Check availability to avoid repeated dead-end transitions.
		if {$rm141_talk_seen && ($rm149_home_done || ![rm150_has_facility home]) && !$rm142_bath_visit_completed && $current_occupation=="fun" && ($sparetime_fun_mode=="none" || $sparetime_fun_mode=="self" || $sparetime_fun_mode=="") && $at_Nu>=0.30 && $at_Al>=0.30 && !$rm139_food_critical} {
			set rm149_bath_possible 0
			set rm149_range [sparetime_searchrange]
			set rm149_half [expr {$rm149_range*0.5}]
			set rm149_baths [sparetime this queryrect bath -$rm149_range -$rm149_half $rm149_range $rm149_half]
			if {$rm149_baths!=0} {
				foreach rm149_b $rm149_baths {
					if {[obj_valid $rm149_b] && [get_buildupstate $rm149_b] && ![get_prod_pack $rm149_b] && [rm150_bath_first_seat $rm149_b]!=-1} {
						set rm149_bath_possible 1
						break
					}
				}
$end

$start
$replace
				set sparetime_emergency 0
				set rm139_bath_override 1
				catch {rm122d_log RM149_BATH_REQUIRED "talk=1 home=1 bath=0"}
			}
		}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
		if {$current_wish_occupation!=$sparetime_first_option} {
$with
				set sparetime_emergency 0
				set rm139_bath_override 1
				catch {rm122d_log RM149_BATH_REQUIRED "talk=1 home=1 bath=0"}
			}
		}
		# A running bath sequence is not a new visit; keep it active unless food/sleep/illness takes priority.
		if {$current_occupation=="bth" && $has_bathed<5 && $rm142_bath_action_done_in_visit && $sparetime_first_option=="fun" && !$rm139_food_critical && $at_Al>=0.30} {
			set sparetime_first_option "bth"
			set current_wish_occupation "bth"
			set sparetime_goal {$has_bathed>=5.0}
			set sparetime_goal_reached 0
			set sparetime_mingoal ""
		}
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
		//	log "[get_objname this] $state_code_counter: $sparetime_goal"
		if {$current_wish_occupation!=$sparetime_first_option} {
$end

$start
$replace
				"transport" {set dirt 0.03}
				default {set dirt 0.01}
			}
			fincr spt_bath_desire $dirt
			fincr birthtime [expr {([hmin $dirt 0.1]-0.05)*-10.0}]
		}
	}
	proc sparetime_get_popsoll {civ} {
$with
				"transport" {set dirt 0.03}
				default {set dirt 0.01}
			}
			fincr spt_bath_desire $dirt
			rm150_bath_effective_quality
			fincr birthtime [expr {([hmin $dirt 0.1]-0.05)*-10.0}]
		}
	}
	proc sparetime_get_popsoll {civ} {
$end

$start
$replace
		set funloss_eatvariety $val
	}
	proc sparetime_place_variety {} {
		global funloss_placevariety spt_favplaces sparetime_recent_fun
		# Always keep the actual variety score, including during protection.
		set val [expr {(10-[llength $sparetime_recent_fun])*0.01+0.2}]
		set places {pub tht dsc fit bwl}
		foreach item [concat $places $spt_favplaces] {
			set cnt [lcount $sparetime_recent_fun $item]
			if {$cnt} {
				fincr val [expr {(15-$cnt)*0.008}]
			}
		}
		set funloss_placevariety $val
	}
	proc sparetime_update_disapp {} {
		sparetime_eat_variety
		sparetime_place_variety
$with
		set funloss_eatvariety $val
	}
	proc sparetime_place_variety {} {
		global funloss_placevariety spt_favplaces sparetime_recent_fun
		set sparetime_recent_fun [lrange $sparetime_recent_fun end-5 end]
		set total 5
		set visited 0
		foreach item {pub tht dsc fit bwl} {
			set weight 1
			if {[lsearch -exact $spt_favplaces $item]>=0} {incr weight; incr total}
			if {[lsearch -exact $sparetime_recent_fun $item]>=0} {incr visited $weight}
		}
		set funloss_placevariety [expr {0.2+($total*0.1-0.2)*$visited/double($total)}]
	}
	proc sparetime_update_disapp {} {
		sparetime_eat_variety
		sparetime_place_variety
$end

$start
$replace
		}
		set rm131_adult_age [expr {[hmax 0 [expr {$rm131_now-$rm131_adult_start}]]}]
		set rm131_protect1 [expr {$rm131_adult_age < 1800}]
		set rm131_protect2 [expr {$rm131_adult_age < 3600}]
		# Store actual qualities and variety; only skip the corresponding losses.
		set rm131_phase [list $rm131_protect1 $rm131_protect2 $rm131_age_source]
		if {![info exists ::rm131_last_protection] || $::rm131_last_protection != $rm131_phase} {
			set ::rm131_last_protection $rm131_phase
			catch {rm122d_log YOUNG_PROTECTION "adult_age=$rm131_adult_age source=$rm131_age_source quality1=$rm131_protect1 quality2_variety=$rm131_protect2"}
		}
		# Home quality decays once per complete day since the last successful
		# home activity. Catch up missed days on old saves; never apply twice.
		global spt_last_home rm131_home_decay_until
$with
		}
		set rm131_adult_age [expr {[hmax 0 [expr {$rm131_now-$rm131_adult_start}]]}]
		set rm131_protect1 [expr {$rm131_adult_age < 1800}]
		set rm131_protect2 [expr {$rm131_adult_age < 3600}]
		set rm150_protect_ug [expr {$rm131_adult_age < 5760}]
		# Store actual qualities and variety; only skip the corresponding losses.
		set rm131_phase [list $rm131_protect1 $rm131_protect2 $rm150_protect_ug $rm131_age_source]
		if {![info exists ::rm131_last_protection] || $::rm131_last_protection != $rm131_phase} {
			set ::rm131_last_protection $rm131_phase
			catch {rm122d_log YOUNG_PROTECTION "adult_age=$rm131_adult_age source=$rm131_age_source quality1=$rm131_protect1 quality2_food=$rm131_protect2 ug4=$rm150_protect_ug"}
		}
		# Home quality decays once per complete day since the last successful
		# home activity. Catch up missed days on old saves; never apply twice.
		global spt_last_home rm131_home_decay_until
$end

$start
$replace
			fincr tll_fl_eatvariety $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr {([llength $::spt_favplaces]+[llength {pub dsc tht fit bwl}])*0.1}]]
		if {!$rm131_protect2 && $civ_require>$funloss_placevariety} {
			set moodloss [expr {$civ_require-$funloss_placevariety}]
			sparetime_talkissue_entry "fun" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_placevariety $moodloss
			fincr sumloss $moodloss
		}
		# RM beta1.1: an additional civic requirement for *different* entertainment
		# types actually used in the last 10 successful entertainment visits.
		# Keep the original frequency/favourite-based variety score untouched.
		global sparetime_recent_fun
		set rm11_fun_types 0
		foreach rm11_type {pub tht dsc fit bwl} {
			if {[lsearch -exact $sparetime_recent_fun $rm11_type] != -1} {
$with
			fincr tll_fl_eatvariety $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr {([llength $::spt_favplaces]+[llength {pub dsc tht fit bwl}])*0.1}]]
		if {!$rm150_protect_ug && $civ_require>$funloss_placevariety} {
			set moodloss [expr {$civ_require-$funloss_placevariety}]
			sparetime_talkissue_entry "fun" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_placevariety $moodloss
			fincr sumloss $moodloss
		}
		# RM beta1.1: an additional civic requirement for *different* entertainment
		# types actually used in the last 6 successful entertainment visits.
		# Separate additive loss; base score uses unique weighted types.
		global sparetime_recent_fun
		set rm11_fun_types 0
		foreach rm11_type {pub tht dsc fit bwl} {
			if {[lsearch -exact $sparetime_recent_fun $rm11_type] != -1} {
$end

$start
$replace
		# A more advanced civilization expects more types, up to five.
		set rm11_fun_target [hmin 5 [hmax 2 [expr {int($civ_state*10)}]]]
		set rm11_fun_missing [hmax 0 [expr {$rm11_fun_target-$rm11_fun_types}]]
		set rm11_fun_extra_raw 0.0
		# Respect the two complete adult-game-day variety protection.
		if {!$rm131_protect2 && $rm11_fun_missing > 0} {
			set rm11_fun_extra_raw [expr {$rm11_fun_missing*0.08}]
			if {$rm11_fun_types == 2 || $rm11_fun_types == 3} {
				set rm11_fun_extra_raw [expr {$rm11_fun_extra_raw*0.9}]
			}
$with
		# A more advanced civilization expects more types, up to five.
		set rm11_fun_target [hmin 5 [hmax 2 [expr {int($civ_state*10)}]]]
		set rm11_fun_missing [hmax 0 [expr {$rm11_fun_target-$rm11_fun_types}]]
		set rm11_fun_extra_raw 0.0
		# Four 1440-second game days for UG only.
		if {!$rm150_protect_ug && $rm11_fun_missing > 0} {
			set rm11_fun_extra_raw [expr {$rm11_fun_missing*0.08}]
			if {$rm11_fun_types == 2 || $rm11_fun_types == 3} {
				set rm11_fun_extra_raw [expr {$rm11_fun_extra_raw*0.9}]
			}
$end

$start
$replace
			fincr tll_fl_homequality $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr $::stt_bthciv_Luxusbad+0.19]]
		if {!$rm131_protect1 && $civ_require>$funloss_bthquality} {
			set moodloss [expr {($civ_require-$funloss_bthquality)*1.4}]
			sparetime_talkissue_entry "bth" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_bthquality $moodloss
			fincr sumloss $moodloss
$with
			fincr tll_fl_homequality $moodloss
			fincr sumloss $moodloss
		}
		set civ_require [hmin $civ_state [expr $::stt_bthciv_Luxusbad+0.19]]
		set rm150_bath_effective [rm150_bath_effective_quality]
		if {!$rm131_protect1 && $civ_require>$rm150_bath_effective} {
			set moodloss [expr {($civ_require-$rm150_bath_effective)*1.4}]
			sparetime_talkissue_entry "bth" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_bthquality $moodloss
			fincr sumloss $moodloss
$end

$start
$replace
			set rm142_bath_action_done_in_visit 0
			set rm142_bar_wait_pending 0
$with
			set rm142_bath_action_done_in_visit 0
			set rm151_bath_retry 0
			set rm142_bar_wait_pending 0
$end

$start
$replace
		if {$current_occupation=="bth" && $has_bathed>=5} {
			set sparetime_future [lnand "bth" $sparetime_future]
$with
		if {$current_occupation=="bth" && $has_bathed>=5} {
			if {$rm142_bath_visit_completed} {set sparetime_future [lnand "bth" $sparetime_future]}
$end

$start
$replace
		# Once the living room is done, the bathroom is mandatory before any UG.
		# Check availability to avoid repeated dead-end transitions.
		if {$rm141_talk_seen && ($rm149_home_done || ![rm150_has_facility home]) && !$rm142_bath_visit_completed && $current_occupation=="fun" && ($sparetime_fun_mode=="none" || $sparetime_fun_mode=="self" || $sparetime_fun_mode=="") && $at_Nu>=0.30 && $at_Al>=0.30 && !$rm139_food_critical} {
			set rm149_bath_possible 0
			set rm149_range [sparetime_searchrange]
			set rm149_half [expr {$rm149_range*0.5}]
			set rm149_baths [sparetime this queryrect bath -$rm149_range -$rm149_half $rm149_range $rm149_half]
			if {$rm149_baths!=0} {
				foreach rm149_b $rm149_baths {
					if {[obj_valid $rm149_b] && [get_buildupstate $rm149_b] && ![get_prod_pack $rm149_b] && [rm150_bath_first_seat $rm149_b]!=-1} {
						set rm149_bath_possible 1
						break
					}
				}
			}
			if {$rm149_bath_possible} {
				set sparetime_first_option "bth"
				set sparetime_emergency 0
				set rm139_bath_override 1
				catch {rm122d_log RM149_BATH_REQUIRED "talk=1 home=1 bath=0"}
			}
		}
$with
		# After home (or without home), retry the mandatory bath even if no old bth entry remains.
		if {$rm141_talk_seen && ($rm149_home_done || ![rm150_has_facility home]) && !$rm142_bath_visit_completed && ($current_occupation=="fun" || $current_occupation=="idle") && ($sparetime_fun_mode=="none" || $sparetime_fun_mode=="self" || $sparetime_fun_mode=="") && $at_Nu>=0.30 && $at_Al>=0.30 && !$rm139_food_critical && $sparetime_first_option=="fun" && [rm150_has_facility bath]} {
			if {[rm151_bath_available]} {
				set sparetime_first_option "bth"
				set sparetime_emergency 0
				set rm139_bath_override 1
				catch {rm122d_log RM149_BATH_REQUIRED "talk=1 home=1 bath=0"}
			}
		}
		# All entry paths must use the same live candidate query and retry cooldown.
		if {$sparetime_first_option=="bth" && $current_occupation!="bth" && ![rm151_bath_available]} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 1
		}
$end

$start
$replace
$current_occupation=="bth" && $has_bathed<5 && $rm142_bath_action_done_in_visit && $sparetime_first_option=="fun"
$with
$current_occupation=="bth" && $has_bathed<5 && $sparetime_first_option=="fun"
$end

$start
$replace
				if {-1!=$sf_index} {
					lrem sparetime_future $sf_index
				}
			}
			lappend sparetime_history
$with
				if {-1!=$sf_index && ($current_occupation!="bth" || $rm142_bath_visit_completed)} {
					lrem sparetime_future $sf_index
				}
			}
			lappend sparetime_history
$end

$start
$replace
				if {-1!=$sf_index} {
					lrem sparetime_future $sf_index
					if {$declog} {log "[get_objname this]: removing $current_occupation from future: $sf_index"}
$with
				if {-1!=$sf_index && ($current_occupation!="bth" || $rm142_bath_visit_completed)} {
					lrem sparetime_future $sf_index
					if {$declog} {log "[get_objname this]: removing $current_occupation from future: $sf_index"}
$end

$start
$replace

			set rm149_home_done 0
			set rm142_bathed_this_shift 0
$with

			set rm149_home_done 0
			rm153_reset
			set rm142_bathed_this_shift 0
$end

$start
$replace

	set rm149_home_done 0
	set rm142_bathed_this_shift 0
$with

	set rm149_home_done 0
	set rm153_order {}; set rm153_failures {0 0 0}; set rm153_next {0 0 0}
	set rm142_bathed_this_shift 0
$end

$start
$replace

		set rm149_home_done 0
		set rm142_bathed_this_shift 0
$with

		set rm149_home_done 0
		rm153_reset
		set rm142_bathed_this_shift 0
$end

$start
$replace
			if {$rm12_bath_available} {
				set rm12_bath_idx [lsearch -exact $sparetime_future bth]
				if {$rm12_bath_idx>=0} {
					set sparetime_future [lreplace $sparetime_future $rm12_bath_idx $rm12_bath_idx]
				}
				if {[lindex $sparetime_future 0]=="eat"} {
					set sparetime_future [linsert $sparetime_future 1 bth]
				} else {
					set sparetime_future [linsert $sparetime_future 0 bth]
				}
				set ::rm12_bath_priority 1
				set rm142_bath_priority 1
			}
$with
			if {$rm12_bath_available} {
				set ::rm12_bath_priority 1
				set rm142_bath_priority 1
			}
$end

$start
$replace
		} elseif {$sparetime_first_option=="fun" && $rm141_talk_seen && $rm142_bath_priority && !$rm142_bath_visit_completed && !$has_bathed && $spt_bath_desire>=3.0 && [lsearch -exact $sparetime_future bth]>=0 && $at_Nu>=0.30 && $at_Al>=0.30 && !($current_occupation=="fun" && ($sparetime_fun_mode=="place" || $sparetime_fun_mode=="home" || $sparetime_fun_mode=="sex"))} {
			set rm139_bath_override 1
			set sparetime_first_option "bth"
			set sparetime_emergency 0
			catch {rm122d_log RM139_BATH_PRIORITY "bath_desire=$spt_bath_desire food=$at_Nu mood=$at_Mo alert=$at_Al"}
		}
		# RM143: a completed bath visit is not a reason for another bath in this shift.
		# This only changes voluntary bath selection, not eating or sleeping.
		if {$sparetime_first_option=="bth" && (($rm142_bath_visit_completed && $current_occupation!="bth") || ($current_occupation=="bth" && $has_bathed>=5) || ($current_occupation!="bth" && ![rm150_has_facility bath]))} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM143_BATH_REPEAT_REJECT "desire=$spt_bath_desire"}
		}
		# RM140: initial talk window; a missed talk search cannot suppress urgent hunger/sleep.
		# A pending bath/eat may resume after three unsuccessful 10->30 attempts.
		global rm140_talk_done rm140_talk_attempts
		if {!$rm140_talk_done && $rm140_talk_attempts<3 && !$rm139_food_critical && ($sparetime_first_option=="eat" || $sparetime_first_option=="bth")} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM140_DEFER_NEED "attempts=$rm140_talk_attempts until=3 food=$at_Nu"}
		}
		# RM142: bath is deferred while an UG approach, reservation, or service is active.
		# This applies to normal bath decisions as well as RM139 priority override;
		# critical food and sleeping priorities remain untouched.
		if {$sparetime_first_option=="bth" && $current_occupation=="fun" && $sparetime_fun_mode=="place" && $sparetime_current_place_ref && [obj_valid $sparetime_current_place_ref]} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
			catch {rm122d_log RM142_BATH_DEFER_UG "ref=$sparetime_current_place_ref desire=$spt_bath_desire done=$rm142_bath_visit_completed"}
		}
		# RM149: before the first real conversation, the bathroom cannot count as a
		# required leisure stage. Eating and sleeping still take priority.
		if {!$rm141_talk_seen && $sparetime_first_option=="bth" && $current_occupation!="bth"} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 0
		}
		# After home (or without home), retry the mandatory bath even if no old bth entry remains.
		if {$rm141_talk_seen && ($rm149_home_done || ![rm150_has_facility home]) && !$rm142_bath_visit_completed && ($current_occupation=="fun" || $current_occupation=="idle") && ($sparetime_fun_mode=="none" || $sparetime_fun_mode=="self" || $sparetime_fun_mode=="") && $at_Nu>=0.30 && $at_Al>=0.30 && !$rm139_food_critical && $sparetime_first_option=="fun" && [rm150_has_facility bath]} {
			if {[rm151_bath_available]} {
				set sparetime_first_option "bth"
				set sparetime_emergency 0
				set rm139_bath_override 1
				catch {rm122d_log RM149_BATH_REQUIRED "talk=1 home=1 bath=0"}
			}
		}
		# All entry paths must use the same live candidate query and retry cooldown.
		if {$sparetime_first_option=="bth" && $current_occupation!="bth" && ![rm151_bath_available]} {
			set sparetime_first_option "fun"
			set sparetime_emergency 0
			set rm139_bath_override 1
		}
$with
		}
		# RM153: normal eating, sleep and illness are not gated by conversation.
		# New bath entry competes with talk/home only at a leisure decision boundary.
		if {$sparetime_first_option=="fun" || $sparetime_first_option=="bth"} {
			if {$current_occupation!="bth" || $has_bathed>=5} {
				set rm153_idle [expr {$current_occupation!="fun" || [lsearch -exact {{} none self} $sparetime_fun_mode]>=0}]
				if {$sparetime_first_option=="bth"} {
					set sparetime_first_option "fun"
					set sparetime_emergency 0
					set rm139_bath_override 1
				}
				if {$rm153_idle && !$rm139_food_critical && $at_Nu>=0.30 && $at_Al>=0.30 && [rm153_try_bath]} {
					set sparetime_first_option "bth"
					set sparetime_emergency 0
					set rm139_bath_override 1
					catch {rm122d_log RM153_SELECT_BATH "desire=$spt_bath_desire"}
				}
			}
		}
$end

$start
$replace
if {$rm153_idle && !$rm139_food_critical
$with
if {$current_occupation!="bth" && $rm153_idle && !$rm139_food_critical
$end

$start
$replace
	method ask_for_talk {} {
		if {$rm139_wait_for_ug} {return 0}
$with
	method ask_for_talk {} {
		if {$current_occupation=="bth" || $sparetime_fun_mode=="home"} {return 0}
		if {$rm139_wait_for_ug} {return 0}
$end

$start
$replace
if {$current_occupation=="fun" && [get_attrib this atr_Nutrition]<0.20 && [sparetime_eat_check]} {
				tasklist_clear this
$with
if {$current_occupation=="fun" && [get_attrib this atr_Nutrition]<0.20 && [sparetime_eat_check]} {
				catch {if {$sparetime_fun_mode=="home"} {rm156_home_cleanup $sparetime_current_place_ref $sparetime_seat food_preempt}}
				tasklist_clear this
$end

$start
$replace
			set rm151_bath_retry 0
$with
			catch {rm150_bath_queue_leave}
			set rm151_bath_retry 0
$end

$start
$replace
	method rm143_theater_diag {event fields} {catch {rm122d_log $event $fields}}
$with
	method rm143_theater_diag {event fields} {catch {rm122d_log $event $fields}}
	method rm157_bath_second_ready {place target} {
		global current_occupation sparetime_current_place_ref sparetime_seat has_bathed rm142_bath_action_done_in_visit spt_bath_desire
		if {$current_occupation!="bth" || $sparetime_current_place_ref!=$place || $sparetime_seat<0 || $sparetime_seat>1 || $target!=1-$sparetime_seat} {return 0}
		return [expr {$has_bathed==1 && $rm142_bath_action_done_in_visit && $spt_bath_desire>=2.0 && [prod_guest guestget $place $sparetime_seat]==[get_ref this]}]
	}
$end

$start
$replace
	state sparetime_dispatch {
$with
	state sparetime_dispatch {
		catch {rm102_food_trace SPARE_TICK}
		catch {if {$current_occupation=="idle" && ![tasklist_cnt this]} {rm102_food_clear spare_idle}}
$end

$start
$replace
				set command [tasklist_get this 0]
				tasklist_rem this 0
$with
				set command [tasklist_get this 0]
				tasklist_rem this 0
				catch {if {$current_occupation=="eat" || ([info exists rm102_food_icon] && $rm102_food_icon)} {rm102_food_trace TASK $command}}
$end

$start
$replace
		if { [sparetime_decide_occup] } {
$with
		if { [sparetime_decide_occup] } {
			catch {if {$current_occupation=="eat" || $current_wish_occupation=="eat"} {rm102_food_trace DECIDE_RETURN}}
$end

$start
$replace
		if {$current_wish_occupation != $current_occupation} {
$with
		if {$current_wish_occupation != $current_occupation} {
			catch {if {$current_occupation=="eat" || $current_wish_occupation=="eat"} {rm102_food_trace OCC_CHANGE [list from $current_occupation to $current_wish_occupation]}}
$end

$start
$replace
	proc sparetime_state_end {} {
$with
	proc sparetime_state_end {} {
		catch {rm102_food_trace SHIFT_END}
		catch {rm102_food_clear shift_end}
$end

$start
$replace
		# RM153: normal eating, sleep and illness are not gated by conversation.
		# New bath entry competes with talk/home only at a leisure decision boundary.
$with
		# RM103: a normal meal must have a positive remaining nutrition target.
		# RM140 allows FUN to be interrupted; the lowest non-emergency value can
		# otherwise leak through as EAT even when the 0.95 goal is already met.
		# Preserve unfinished non-food activity, or let the regular leisure/bath
		# scheduler choose. Do not remove future meals or alter urgent food.
		if {$sparetime_first_option=="eat" && !$sparetime_emergency && $at_Nu>=0.95} {
			if {$sparetime_goal_reached<2 && [lsearch -exact {fun slp bth ill} $current_wish_occupation]>=0} {
				set sparetime_first_option $current_wish_occupation
			} else {
				set sparetime_first_option "fun"
			}
			catch {rm102_food_trace SATIATED_SKIP [list from eat to $sparetime_first_option]}
		}
		# RM153: normal eating, sleep and illness are not gated by conversation.
		# New bath entry competes with talk/home only at a leisure decision boundary.
$end

$start
$replace
		set civ_require [hmin $civ_state [expr {[llength $::sparetime_eatclasses]*0.1}]]
		if {!$rm131_protect2 && $civ_require>$funloss_eatvariety} {
			set moodloss [expr {$civ_require-$funloss_eatvariety}]
			sparetime_talkissue_entry "eat" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatvariety $moodloss
$with
		# RM181: 0.80 cap and 8/7 scaling of the food variety demand.
		set civ_require [hmin 0.80 [expr {$civ_state*8.0/7.0}]]
		if {!$rm131_protect2 && $civ_require>$funloss_eatvariety} {
			set moodloss [expr {$civ_require-$funloss_eatvariety}]
			sparetime_talkissue_entry "eat" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss*1.2}]
			fincr tll_fl_eatvariety $moodloss
$end

$start
$replace
		if {!$rm150_protect_ug && $civ_require>$funloss_placevariety} {
			set moodloss [expr {$civ_require-$funloss_placevariety}]
			sparetime_talkissue_entry "fun" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_placevariety $moodloss
$with
		if {!$rm150_protect_ug && $civ_require>$funloss_placevariety} {
			set moodloss [expr {$civ_require-$funloss_placevariety}]
			sparetime_talkissue_entry "fun" $moodloss 0
			set moodloss [expr {$moodfactor*$moodloss*1.2}]
			fincr tll_fl_placevariety $moodloss
$end

$start
$replace
		if {!$rm131_protect2 && $civ_require>$funloss_eatquality} {
			set moodloss [expr {($civ_require-$funloss_eatquality)*0.5}]
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatquality $moodloss
$with
		if {!$rm131_protect2 && $civ_require>$funloss_eatquality} {
			set moodloss [expr {($civ_require-$funloss_eatquality)*0.6}]
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_eatquality $moodloss
$end

$start
$replace
		if {!$rm131_protect1 && $civ_require>$funloss_homequality} {
			set moodloss [expr {($civ_require-$funloss_homequality)*1.0}]
			sparetime_talkissue_entry "fun" [expr {$moodloss*0.4}] 0
			set moodloss [expr {$moodfactor*$moodloss}]
			fincr tll_fl_homequality $moodloss
$with
		if {!$rm131_protect1 && $civ_require>$funloss_homequality} {
			set moodloss [expr {($civ_require-$funloss_homequality)*1.0}]
			sparetime_talkissue_entry "fun" [expr {$moodloss*0.4}] 0
			set moodloss [expr {$moodfactor*$moodloss*1.2}]
			fincr tll_fl_homequality $moodloss
$end


$start
$replace
		if { [sparetime_decide_occup] } {
$with
		catch {rm182_dispatch}
		if { [sparetime_decide_occup] } {
$end

$start
$replace
if {$rm139_wait_for_ug} {return 0}
		# RM141: do not interrupt active UG approach/service
$with
if {$rm139_wait_for_ug && ![rm182_recovery_active]} {return 0}
		# RM141: do not interrupt active UG approach/service
$end

$start
$replace
if {$spt_talk_desire<3.0} {return 0}
		//if {[lindex [sparetime_talk_next] 2]<0.0} {return 0}
$with
if {$spt_talk_desire<3.0} {return 0}
		if {[rm182_recovery_active] && $current_occupation=="fun"} {return 1}
		//if {[lindex [sparetime_talk_next] 2]<0.0} {return 0}
$end

$start
$replace
		catch {rm182_dispatch}

$with
		catch {rm183_tick}
		if {[catch {rm182_dispatch} rm183_err]} {rm183_wrap_error dispatch $rm183_err}

$end

$start
$replace
if {$current_occupation=="bth" && $has_bathed<5 && $sparetime_first_option=="fun" && !$rm139_food_critical && $at_Al>=0.30} {
$with
if {$current_occupation=="bth" && ![rm182_blocked bath] && $has_bathed<5 && $sparetime_first_option=="fun" && !$rm139_food_critical && $at_Al>=0.30} {
$end

$start
$replace
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
$with
        if {$sparetime_first_option=="bth" && [rm182_blocked bath]} {
            set sparetime_first_option "fun"
            set sparetime_emergency 0
            set rm139_bath_override 1
        }
		if {$declog&&[is_selected this]} {log "$current_wish_occupation -$sparetime_emergency- $is_emergency"}
$end

$start
$replace
		if {$sparetime_fun_mode=="place"} {
			catch {rm122d_log RM141_TALK_REJECT
$with
		if {$sparetime_fun_mode=="place" && !([rm182_blocked place] && !$sparetime_current_place_ref)} {
			catch {rm122d_log RM141_TALK_REJECT
$end

$start
$replace
		# A more advanced civilization expects more types, up to five.
		set rm11_fun_target [hmin 5 [hmax 2 [expr {int($civ_state*10)}]]]
$with
		# RM188: separate UG diversity penalty only; thresholds use unrounded CIV.
		if {$civ_state < 0.30} {
			set rm11_fun_target 1
		} elseif {$civ_state < 0.50} {
			set rm11_fun_target 2
		} elseif {$civ_state < 0.60} {
			set rm11_fun_target 3
		} elseif {$civ_state < 0.70} {
			set rm11_fun_target 4
		} else {
			set rm11_fun_target 5
		}
$end

$start
$replace
if {$current_occupation=="fun" && [get_attrib this atr_Nutrition]<0.20 && [sparetime_eat_check]} {
$with
if {$current_occupation=="fun" && [get_attrib this atr_Nutrition]<0.20 && [sparetime_eat_check] && ![rm189_task_protected]} {
$end

$start
$replace
		set idletimeout 0
		// Taskliste bearbeiten
$with
		set idletimeout 0
        # RM189: at an action boundary, continue only a committed unit. In
        # particular, do not run sparetime_decide_occup between beer cycles.
        if {[rm189_continue_unit]} {return}
		// Taskliste bearbeiten
$end

$start
$replace
			set sparetime_goal_reached 2
			set sparetime_goal ""
			set sparetime_mingoal ""
			set sparetime_emergency 0
			set sparetime_emchange_initial 0
			set has_bathed 0
$with
            catch {rm189_unit_abort any}
			set sparetime_goal_reached 2
			set sparetime_goal ""
			set sparetime_mingoal ""
			set sparetime_emergency 0
			set sparetime_emchange_initial 0
			set has_bathed 0
$end

$start
$replace
	method ask_for_talk {} {
		if {$current_occupation=="bth" || $sparetime_fun_mode=="home"} {return 0}
$with
	method ask_for_talk {} {
        if {[get_owner this]==[get_local_player] && [rm189_owned_meal]} {return 0}
		if {$current_occupation=="bth" || $sparetime_fun_mode=="home"} {return 0}
$end

$start
$replace
if {[get_owner this]==[get_local_player] && [rm189_owned_meal]} {return 0}
$with
if {[get_owner this]==[get_local_player] && [rm189_meal_active]} {return 0}
$end

$start
$replace
            catch {rm189_unit_abort any}
			set sparetime_goal_reached 2
$with
            catch {rm189_unit_abort any}
            catch {if {[info exists rm190_visit] && [llength $rm190_visit]==3} {rm190_visit_end [lindex $rm190_visit 0] shift_reset unavailable}}
			set sparetime_goal_reached 2
$end

$start
$replace
if {[get_owner this]==[get_local_player] && [rm189_meal_active]} {return 0}
$with
if {[get_owner this]==[get_local_player] && [rm189_meal_active]} {return 0}
        if {[rm192_sleep_pending] || [rm193_food_rescue_active]} {return 0}
$end

$start
$replace
		if {$state_shell} {print "[get_objname this] passing state code SPARETIME_DISPATCH"}
		if { [tasklist_cnt this] } {
$with
		if {$state_shell} {print "[get_objname this] passing state code SPARETIME_DISPATCH"}
		if {[rm195_talk_boundary]} {return}
		if { [tasklist_cnt this] } {
$end

$start
$replace
			set rm141_talk_seen 0
			set rm142_bath_priority 0
$with
			set rm141_talk_seen 0
			rm195_talk_shift_reset
			set rm142_bath_priority 0
$end

$start
$replace
	method finish_talk {ref} {
$with
	method rm198_talk_peer_notice {ref cause action} {catch {rm198_talk_peer $ref $cause $action}}
	method finish_talk {ref} {
$end

$start
$replace
			rm195_talk_shift_reset
$with
			rm195_talk_shift_reset
            catch {rm198_talk_shift_reset}
            catch {rm198_disco_forget shift_reset}
$end

$start
$replace
		if {[rm195_talk_boundary]} {return}
		if { [tasklist_cnt this] } {
$with
		if {[rm195_talk_boundary]} {return}
        catch {rm198_disco_preempt}
		if { [tasklist_cnt this] } {
$end

$start
$replace
	method rm198_talk_peer_notice {ref cause action} {catch {rm198_talk_peer $ref $cause $action}}
$with
	method rm198_talk_peer_notice {ref cause action} {catch {rm198_talk_peer $ref $cause $action}}
	method rm198_disco_minimum {} {return [rm198_disco_min_tracked]}
	method rm198_disco_completed {ref} {return [rm198_disco_count $ref]}
$end

$start
$replace
		# RM153: normal eating, sleep and illness are not gated by conversation.
$with
        # RM199: never start another sleep visit above 92% alertness.
        # Keep a running sleep session and its original target intact.
        if {$sparetime_first_option=="slp" && [rm199_sleep_entry_blocked]} {
            catch {rm199_sleep_skip planned}
            set sparetime_first_option "fun"
            set sparetime_emergency 0
        }
		# RM153: normal eating, sleep and illness are not gated by conversation.
$end

$start
$replace
		if {$current_wish_occupation!=$sparetime_first_option&&-1!=[lsearch {eat fun slp bth} $current_wish_occupation]&&$sparetime_goal!=""} {
$with
        # An inherited minimum goal or stale sleep wish must not bypass entry gate.
        if {$sparetime_first_option=="slp" && [rm199_sleep_entry_blocked]} {
            catch {rm199_sleep_skip inherited}
            set sparetime_first_option "fun"
            set sparetime_emergency 0
        }
        if {$current_wish_occupation=="slp" && [rm199_sleep_entry_blocked]} {
            set sparetime_goal ""
            set sparetime_mingoal ""
            set sparetime_goal_reached 2
        }
		if {$current_wish_occupation!=$sparetime_first_option&&-1!=[lsearch {eat fun slp bth} $current_wish_occupation]&&$sparetime_goal!=""} {
$end
