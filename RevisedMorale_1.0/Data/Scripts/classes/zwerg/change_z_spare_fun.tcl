$start
$replace
			} else {
				set place [lindex $qplace 0]
				set spt_fun_ignore 0
				if {[lindex $qplace 3]} {
					global sparetime_current_place_ref sparetime_reservation sparetime_disappointment
					global sparetime_current_place
					set link [call_method $place reserve_seat $myref]
					set sparetime_current_place_ref $place
					set sparetime_current_place [get_objclass $place]
$with
			} else {
				set place [lindex $qplace 0]
				set spt_fun_ignore 0
				global sparetime_reservation sparetime_disappointment
				if {[lindex $qplace 3]} {
					global sparetime_current_place_ref sparetime_current_place
					set link [call_method $place reserve_seat $myref]
					set sparetime_current_place_ref $place
					set sparetime_current_place [get_objclass $place]
$end
$start
$replace
				}
				set dummy [prod_guest getlink $place $link]
				tasklist_add this "walk_dummy $place $dummy"
				if {$spt_talk_desire>$spt_place_desire+30} {
					set sparetime_talkanswer 1
				} else {
$with
				}
				set dummy [prod_guest getlink $place $link]
				tasklist_add this "walk_dummy $place $dummy"
				set_objworkicons this [get_objclass $place]
				tasklist_add this "set_objworkicons this"
				if {$spt_talk_desire>$spt_place_desire+30} {
					set sparetime_talkanswer 1
				} else {
$end
$start
$replace
				sparetime_check_in $place
				set dummy [prod_guest getlink $place 0]
				tasklist_add this "walk_dummy $place $dummy"
				set sparetime_fun_mode "sex"
				set willing_to_reprod 0
				if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
$with
				sparetime_check_in $place
				set dummy [prod_guest getlink $place 0]
				tasklist_add this "walk_dummy $place $dummy"
				set_objworkicons this [get_objclass $place]
				tasklist_add this "set_objworkicons this"
				set sparetime_fun_mode "sex"
				set willing_to_reprod 0
				if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
$end
$start
$replace
				}
			}
			if {[lsearch $spt_favplaces $placename]!=-1} {set da [expr {$da * 2.0}]}
			set jm [expr {1-(1-($pathcosts*$pathcosts)/($stt_maxsearch_range*$stt_maxsearch_range))*(1-$da)}]
			if {$placefail} {
				lappend fplist [list $place $jm $placename $placefail]
			} else {
$with
				}
			}
			if {[lsearch $spt_favplaces $placename]!=-1} {set da [expr {$da * 2.0}]}
			
			set partner_not_there [expr {$reprod_partner&&[obj_valid $reprod_partner]&&($place != [call_method $reprod_partner get_sparetime_place])}]
			set is_not_fav [expr {[lsearch $spt_favplaces $placename] < 0 ? 0.75 : 0.0}]
			set jm [expr {$pathcosts/$stt_maxsearch_range + $is_not_fav + 2*[lcount $::sparetime_recent_fun $placename] + 2.4*$partner_not_there}]
			
			if {$placefail} {
				lappend fplist [list $place $jm $placename $placefail]
			} else {
$end
$start
$replace
}
proc sparetime_home_find {} {
	global reprod_partner sparetime_fun_history sparetime_avoid_place
	global stt_maxsearch_range spt_home_desire
	set max_search_range [sparetime_searchrange]
	set half_search_range [expr {$max_search_range*0.5}]
	set plist [sparetime this queryrect home -$max_search_range -$half_search_range $max_search_range $half_search_range]
$with
}
proc sparetime_home_find {} {
	global reprod_partner sparetime_fun_history sparetime_avoid_place
	global stt_maxsearch_range civ_state
	set max_search_range [sparetime_searchrange]
	set half_search_range [expr {$max_search_range*0.5}]
	set plist [sparetime this queryrect home -$max_search_range -$half_search_range $max_search_range $half_search_range]
$end
$start
$replace
				}
			}
			set pathcosts [expr {abs([get_posx this]-[get_posx $place])+abs([get_posy this]-[get_posy $place])*3.0}]
			set da [expr {$spt_home_desire*0.2}]
			if {$reprod_partner&&[obj_valid $reprod_partner]} {
				if {$place == [call_method $reprod_partner get_sparetime_place]} {
					set pathcosts [expr {$pathcosts*0.5}]
					set da [expr {$da*0.5}]
				}
			}
			set jm [expr {1-(1-($pathcosts*$pathcosts)/($stt_maxsearch_range*$stt_maxsearch_range))*(1-$da)}]
			lappend qplist [list $place $jm $da]
		}
		if {$qplist==""} {return ""}
$with
				}
			}
			set pathcosts [expr {abs([get_posx this]-[get_posx $place])+abs([get_posy this]-[get_posy $place])*3.0}]
			set da [hmax 0.0 [expr {$civ_state-[set ::stt_homeciv_[get_objclass $place]]}]]
			if {$reprod_partner&&[obj_valid $reprod_partner]} {
				if {$place == [call_method $reprod_partner get_sparetime_place]} {
					set pathcosts [expr {$pathcosts*0.65}]
					set da [expr {$da*0.65}]
				}
			}
			set jm [expr {$pathcosts/$stt_maxsearch_range + 10*$da}]
			lappend qplist [list $place $jm $da]
		}
		if {$qplist==""} {return ""}
$end
$start
$replace
	set link $sparetime_seat
	set dummy [prod_guest getlink $place $link]
	tasklist_add this "walk_dummy $place $dummy"
	if {$spt_talk_desire>$spt_home_desire+30} {
		set sparetime_talkanswer 1
	} else {
$with
	set link $sparetime_seat
	set dummy [prod_guest getlink $place $link]
	tasklist_add this "walk_dummy $place $dummy"
	set_objworkicons this [get_objclass $place]
	tasklist_add this "set_objworkicons this"
	if {$spt_talk_desire>$spt_home_desire+30} {
		set sparetime_talkanswer 1
	} else {
$end
$start
$replace
			}
			if {[prod_guest guestfree $place]==-1} {log "no seat free at $place";continue}
			if {[get_prod_slot_cnt $place _Liebesdienst]==0} {log "no service at $place";continue}
			set worker [call_method $place get_current_worker]
			if {$worker!=0} {
				if {[call_method $worker get_gender]==$gnome_gender} {log "wrong gender at $place";continue}
			}
$with
			}
			if {[prod_guest guestfree $place]==-1} {log "no seat free at $place";continue}
			if {[get_prod_slot_cnt $place _Liebesdienst]==0} {log "no service at $place";continue}
			set worker [call_method $place get_last_worker]
			if {$worker!=0} {
				if {[call_method $worker get_gender]==$gnome_gender} {log "wrong gender at $place";continue}
			}
$end

$start
$replace
	global spt_home_desire spt_sex_desire sparetime_seat spt_fun_stations spt_fun_ignore
	set oldmode $sparetime_fun_mode
$with
	global spt_home_desire spt_sex_desire sparetime_seat spt_fun_stations spt_fun_ignore
	global spt_last_home spt_last_place
	set oldmode $sparetime_fun_mode
$end
$start
$replace
		if {$spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0} {
			if {$qplace==0} {set qplace [sparetime_place_find]} {set qplace ""}
$with
		# A recent living-room visit makes an entertainment activity more desirable.
		# If no suitable entertainment place exists, the regular home fallback remains.
		if {$spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0)} {
			if {$qplace==0} {set qplace [sparetime_place_find]} {set qplace ""}
$end
$start
$replace
		if {$spt_home_desire>70.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>30.0} {
			if {$qhome==0} {set qhome [sparetime_home_find]} {set qhome ""}
$with
		# RM beta1.21: midpoint between beta1.4 (85/40) and beta1.5 (75/35).
		set rm122d_homeold [expr {$spt_home_desire>75.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>35.0}]
		set rm122d_homenew [expr {$spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5}]
		rm122d_log HOME_CHECK "pass=$pass need=$neednothing mask=$statmask old=$rm122d_homeold new=$rm122d_homenew home_desire=$spt_home_desire"
		if {$spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5} {
			if {$qhome==0} {set qhome [sparetime_home_find]} {set qhome ""}
$end

$start
$replace
			set jm [expr {$pathcosts/$stt_maxsearch_range + $is_not_fav + 2*[lcount $::sparetime_recent_fun $placename] + 2.4*$partner_not_there}]
$with
			# RM beta1.20: mild repeat discouragement (was 2.0 per recent visit).
			# This ranks eligible venues only; it does not influence civic satisfaction.
			set jm [expr {$pathcosts/$stt_maxsearch_range + $is_not_fav + 1.0*[lcount $::sparetime_recent_fun $placename] + 2.4*$partner_not_there}]
			set rm122d_rep [lcount $::sparetime_recent_fun $placename]
			rm122d_log CANDIDATE "venue=$placename ref=$place recent=$rm122d_rep score_old=[expr {$jm+$rm122d_rep}] score_new=$jm blocked=$placefail"
$end

$start
$replace
		fun_log " $neednothing [expr {$spt_talk_desire>5.0}] [expr {$spt_talk_desire+10>$spt_place_desire}] [expr {($spt_fun_stations&3)==2}] [expr {$spt_talk_desire+10>$spt_home_desire}] [expr {($spt_fun_stations&5)==4}]"
$with
		# beta1.23: beta1.20 preference removed. Observe the native talk
		# condition without changing either decision or partner search.
		set rm122d_oldtalk [expr {$spt_talk_desire>5.0&&($neednothing+(($statmask&1)==0)>1||((($statmask&7)&6)||$spt_talk_desire+10>[hmax $spt_place_desire $spt_home_desire]))}]
		rm122d_log CHECK "pass=$pass need=$neednothing mask=$statmask prefer=0 talk_old=$rm122d_oldtalk talk_new=$rm122d_oldtalk talk_desire=$spt_talk_desire place_desire=$spt_place_desire home_desire=$spt_home_desire"
		fun_log " $neednothing [expr {$spt_talk_desire>5.0}] [expr {$spt_talk_desire+10>$spt_place_desire}] [expr {($spt_fun_stations&3)==2}] [expr {$spt_talk_desire+10>$spt_home_desire}] [expr {($spt_fun_stations&5)==4}]"
$end

$start
$replace
		if {$spt_talk_desire>5.0&&($neednothing+(($statmask&1)==0)>1||((($statmask&7)&6)||$spt_talk_desire+10>[hmax $spt_place_desire $spt_home_desire]))} {
$with
		if {$spt_talk_desire>5.0&&($neednothing+(($statmask&1)==0)>1||((($statmask&7)&6)||$spt_talk_desire+10>[hmax $spt_place_desire $spt_home_desire]))} {
$end

$start
$replace
		if {$spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0)} {
$with
		if {$spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0)} {
$end

$start
$replace
set sparetime_fun_log 0
$with
set sparetime_fun_log 0
# RM 1.23 diagnostic build: read-only Freizeit decision trace.
# Records actual actions and shadow evaluations; never changes a selection.
proc rm122d_log {event fields} {
    if {[catch {expr {0}} rm_diag_on] || !$rm_diag_on} {return}
    if {[catch {
        set rm122d_id [get_ref this]
        set rm122d_name "?"
        catch {set rm122d_name [get_objname this]}
        set rm122d_line "RM10D t=[gettime] gnome=$rm122d_id event=$event $fields name=[list $rm122d_name]"
    }]} {return}
    foreach rm122d_path {RevisedMorale_1.0_DIAG.txt} {
        if {![catch {
            set rm122d_fd [open $rm122d_path a]
            puts $rm122d_fd $rm122d_line
            close $rm122d_fd
        }]} {return}
    }
}

# RM133 observation only, scoped to Peder and the vicinity of a disco.
proc rm133_spare_snapshot {} {
    global rm133_next_snapshot current_occupation current_wish_occupation sparetime_fun_mode
    global sparetime_current_place_ref sparetime_seat sparetime_goal spt_fun_stations
    set now [gettime]
    if {[info exists rm133_next_snapshot]&&$now<$rm133_next_snapshot&&$now>$rm133_next_snapshot-20.1} {return}
    set rm133_next_snapshot [expr {$now+20.0}]
    set disco 0
    foreach p [sparetime this queryrange fun 8] {
        if {[obj_valid $p]&&[get_objclass $p]=="Disco"} {set disco $p;break}
    }
    if {!$disco&&![string match -nocase *Peder* [get_objname this]]} {return}
    rm122d_log SPARE_SNAPSHOT "near_disco=$disco occ=$current_occupation wish=$current_wish_occupation mode=[list $sparetime_fun_mode] ref=$sparetime_current_place_ref seat=$sparetime_seat mood=[get_attrib this atr_Mood] alert=[get_attrib this atr_Alertness] food=[get_attrib this atr_Nutrition] remaining=[get_remaining_sparetime this] pos=[list [get_pos this]] walk=[get_walkresult this] tasks=[tasklist_cnt this] stations=$spt_fun_stations goal=[list $sparetime_goal]"
}
proc rm133_walk_trace {phase params} {
    global current_occupation sparetime_fun_mode sparetime_current_place_ref myref
    set idx [lsearch -exact $params -object]
    set target 0
    set disco 0
    if {$idx!=-1} {
        set target [lindex $params [expr {$idx+1}]]
        if {[obj_valid $target]&&[get_objclass $target]=="Disco"} {set disco 1}
    }
    if {!$disco&&![string match -nocase *Peder* [get_objname this]]} {return}
    set fields "phase=$phase params=[list $params] occ=$current_occupation mode=[list $sparetime_fun_mode] ref=$sparetime_current_place_ref pos=[list [get_pos this]] result=[get_walkresult this] mood=[get_attrib this atr_Mood]"
    if {$disco} {
        catch {
            set di [lsearch -exact $params -dummy]
            if {$di!=-1} {
                set dummy [lindex $params [expr {$di+1}]]
                set dest [vector_add [get_pos $target] [get_linkpos $target $dummy]]
                set nearby {}
                foreach g [obj_query this -pos $dest -class Zwerg -boundingbox {-1.2 -1.2 -1.5 1.2 1.2 1.5}] {
                    if {$g==0||$g==$myref} {continue}
                    catch {lappend nearby [list $g [get_objname $g] [get_pos $g] [call_method $g get_current_occupation] [call_method $g get_fun_mode] [call_method $g get_sparetime_place] [get_walkresult $g]]}
                }
                append fields " dummy=$dummy dest=[list $dest] lock=[placelock_check $dest 0.8 $myref] nearby=[list $nearby]"
            }
        }
    }
    rm122d_log WALK_TRACE $fields
}
$end

$start
$replace
	fun_log " fun_entry $name"
$with
	fun_log " fun_entry $name"
	# Logging only. The original function may record completion of an activity.
	rm122d_log ACTIVITY_RECORDED "mode=$name"
$end

$start
$replace
	set qsex 0
	set pass 0
	set neednothing 0
	while {$pass<2} {
$with
	set qsex 0
	set pass 0
	set neednothing 0
	rm122d_log CYCLE "talk=$spt_talk_desire place=$spt_place_desire home=$spt_home_desire stations=$spt_fun_stations"
	while {$pass<2} {
$end

$start
$replace
			return ""
		}
		return [lindex [lsort -index 1 -real $qplist] 0]
$with
			return ""
		}
		set rm122d_newbest [lindex [lsort -index 1 -real $qplist] 0]
		set rm122d_oldbest 0
		set rm122d_oldscore 1000000000.0
		foreach rm122d_c $qplist {
			set rm122d_cref [lindex $rm122d_c 0]
			set rm122d_cname [sparetime_translate_name [get_objclass $rm122d_cref] cv]
			set rm122d_cscore [expr {[lindex $rm122d_c 1]+[lcount $::sparetime_recent_fun $rm122d_cname]}]
			if {$rm122d_cscore<$rm122d_oldscore} {
				set rm122d_oldscore $rm122d_cscore
				set rm122d_oldbest $rm122d_cref
			}
		}
		rm122d_log RANK "available=[llength $qplist] new=[lindex $rm122d_newbest 0] old=$rm122d_oldbest changed=[expr {[lindex $rm122d_newbest 0]!=$rm122d_oldbest}]"
		return $rm122d_newbest
$end

$start
$replace
				sparetime_talk_start $gnome 1
$with
				rm122d_log SELECT_TALK "pass=$pass partner=$gnome place_desire=$spt_place_desire talk_desire=$spt_talk_desire"
				sparetime_talk_start $gnome 1
$end

$start
$replace
				set place [lindex $qplace 0]
				set spt_fun_ignore 0
$with
				set place [lindex $qplace 0]
				rm122d_log SELECT_PLACE "pass=$pass ref=$place kind=[get_objclass $place] prefer=0 talk_desire=$spt_talk_desire place_desire=$spt_place_desire"
				set spt_fun_ignore 0
$end

$start
$replace
				sparetime_home_start $qhome
$with
				rm122d_log SELECT_HOME "pass=$pass ref=[lindex $qhome 0] home_desire=$spt_home_desire"
				sparetime_home_start $qhome
$end

$start
$replace
			if {$qplace==0} {set qplace [sparetime_place_find]} {set qplace ""}
			//if {$sparetime_fun_mode=="talk"} {return $qplace}
			if {$qplace==""} {
$with
			if {$qplace==0} {set qplace [sparetime_place_find]} {set qplace ""}
			//if {$sparetime_fun_mode=="talk"} {return $qplace}
			if {$qplace==""} {
				rm122d_log PLACE_UNAVAILABLE "pass=$pass prefer=0 desire=$spt_place_desire"
$end

$start
$replace
proc sparetime_place_end {} {
	global sparetime_current_place_ref myref sparetime_avoid_place sparetime_reservation
	global sparetime_fun_mode
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
		foreach entry [call_method $sparetime_current_place_ref remove_from_guestlist $myref] {
			if {[string first "sparetime_place_" $entry]!=-1} {
				eval $entry
			} else {
				tasklist_add this $entry
			}
		}
	}
	set sparetime_avoid_place [list $sparetime_current_place_ref [gettime]]
	sparetime_check_in 0
	set sparetime_reservation 0
	set sparetime_fun_mode ""
}
$with
proc sparetime_place_end {{rm132_reason other}} {
	global sparetime_current_place_ref myref sparetime_avoid_place sparetime_reservation
	global sparetime_fun_mode sparetime_current_place spt_last_place
	set rm132_last $spt_last_place
	set rm132_reported 0
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
		foreach entry [call_method $sparetime_current_place_ref remove_from_guestlist $myref] {
			if {[string first "sparetime_place_" $entry]!=-1} {
				eval $entry
				if {[lindex $entry 0]=="sparetime_place_finished"} {set rm132_reported 1}
			} else {
				tasklist_add this $entry
			}
		}
	}
	if {$sparetime_current_place_ref} {
		# credited tracks the real history update, reported tracks the venue callback.
		rm122d_log PLACE_END "ref=$sparetime_current_place_ref kind=$sparetime_current_place reason=$rm132_reason reported=$rm132_reported credited=[expr {$spt_last_place!=$rm132_last}]"
	}
	set sparetime_avoid_place [list $sparetime_current_place_ref [gettime]]
	sparetime_check_in 0
	set sparetime_reservation 0
	set sparetime_fun_mode ""
}
$end

$start
$replace
				log "[get_objname this] talkfind [get_objname $g]"
				set sparetime_talkanswer 0
$with
				log "[get_objname this] talkfind [get_objname $g]"
				catch {rm122d_log TALK_MOVE "partner=$g partner_name=[list [get_objname $g]] from=[list [get_pos this]] to=[list $pos] partner_pos=[list [get_pos $g]]"}
				set sparetime_talkanswer 0
$end

$start
$replace
					} else {log "[get_objname this] no reservation possible ($place)";continue}
$with
					} else {
						catch {if {[get_objclass $place]=="Disco"} {rm122d_log DISCO_FULL "ref=$place engine_free=[prod_guest guestfree $place]"}}
						log "[get_objname this] no reservation possible ($place)";continue
					}
$end
$start
$replace
	if {$name=="talk"} {return}
	set spt_$name\_desire 0.0
$with
	if {$name=="talk"} {return}
	if {$name=="place"} {
		global rm139_wait_for_ug
		if {$rm139_wait_for_ug} {catch {rm122d_log RM139_TALK_UNLOCK "reason=ug_success"}}
		set rm139_wait_for_ug 0
	}
	set spt_$name\_desire 0.0
$end
$start
$replace
			if {$qplace==""} {
				rm122d_log PLACE_UNAVAILABLE "pass=$pass prefer=0 desire=$spt_place_desire"
$with
			if {$qplace==""} {
					# RM139: failed availability/reservation may restore talk acceptance.
					global rm139_wait_for_ug
					if {$rm139_wait_for_ug} {catch {rm122d_log RM139_TALK_UNLOCK "reason=ug_unavailable"}}
					set rm139_wait_for_ug 0
				rm122d_log PLACE_UNAVAILABLE "pass=$pass prefer=0 desire=$spt_place_desire"
$end
$start
$replace
	global spt_talk_desire spt_talkfind_counter spt_talk_fail sparetime_talkanswer
	global spt_last_talk_fail spt_fun_fail
$with
	global spt_talk_desire spt_talkfind_counter spt_talk_fail sparetime_talkanswer
	global spt_last_talk_fail spt_fun_fail rm139_wait_for_ug
	if {$rm139_wait_for_ug} {return 0}
$end
$start
$replace
	global sparetime_fun_mode sparetime_current_place spt_last_place
	set rm132_last $spt_last_place
$with
	global sparetime_fun_mode sparetime_current_place spt_last_place rm139_wait_for_ug
	set rm132_last $spt_last_place
$end
$start
$replace
	if {$sparetime_current_place_ref} {
		# credited tracks the real history update, reported tracks the venue callback.
$with
	# RM139: also unlock after demolition if the place reference vanished.
	if {$spt_last_place==$rm132_last} {
		if {$rm139_wait_for_ug} {catch {rm122d_log RM139_TALK_UNLOCK "reason=ug_failed detail=$rm132_reason ref=$sparetime_current_place_ref"}}
		set rm139_wait_for_ug 0
	}
	if {$sparetime_current_place_ref} {
		# credited tracks the real history update, reported tracks the venue callback.
$end
$start
$replace
	global spt_last_place_fail
	set ctime [gettime]
$with
	global spt_last_place_fail rm139_wait_for_ug
	if {$rm139_wait_for_ug} {catch {rm122d_log RM139_TALK_UNLOCK "reason=ug_fail detail=$reason"}}
	set rm139_wait_for_ug 0
	set ctime [gettime]
$end
$start
$replace
	if {$name=="none"||$name=="self"} {return}
	set idx [lsearch {talk place home sex prtn} $name]
$with
	if {$name=="none"||$name=="self"} {return}
	if {$name=="talk"} {
		global rm140_talk_done
		if {!$rm140_talk_done} {catch {rm122d_log RM140_TALK_OK "attempts=$rm140_talk_attempts"}}
		set rm140_talk_done 1
	}
	set idx [lsearch {talk place home sex prtn} $name]
$end
$start
$replace
proc sparetime_fun_start {} {
	global sparetime_fun_mode sparetime_talkanswer spt_place_desire
$with
# RM140: exactly one staged 10->30 query per attempt, 20 game-second cooldown.
proc rm140_find_talk {} {
	global rm140_talk_attempts rm140_talk_next rm140_talk_done rm139_wait_for_ug
	if {$rm140_talk_done || $rm139_wait_for_ug || $rm140_talk_attempts>=5} {return ""}
	set now [gettime]
	if {$now<$rm140_talk_next} {return ""}
	set result [sparetime_talk_find 10]
	set radius 10
	if {$result==""} {
		set radius 30
		set result [sparetime_talk_find 30]
	}
	set rm140_talk_next [expr {$now+20.0}]
	if {$result==""} {
		incr rm140_talk_attempts
		catch {rm122d_log RM140_TALK_SEARCH "result=fail attempts=$rm140_talk_attempts radius=10,30 next=$rm140_talk_next"}
		if {$rm140_talk_attempts==3} {catch {rm122d_log RM140_OPEN_NEEDS "food_bath=1"}}
		if {$rm140_talk_attempts==5} {catch {rm122d_log RM140_OPEN_VENUES "ug_home=1"}}
	} else {
		catch {rm122d_log RM140_TALK_SEARCH "result=found radius=$radius partner=[lindex $result 0] attempts=$rm140_talk_attempts"}
	}
	return $result
}
proc sparetime_fun_start {} {
	global sparetime_fun_mode sparetime_talkanswer spt_place_desire
$end
$start
$replace
	global spt_last_home spt_last_place
	set oldmode $sparetime_fun_mode
$with
	global spt_last_home spt_last_place
	global rm140_talk_done rm140_talk_attempts rm139_wait_for_ug
	set oldmode $sparetime_fun_mode
	if {!$rm140_talk_done && $rm140_talk_attempts<5 && !$rm139_wait_for_ug} {
		set rm140_match [rm140_find_talk]
		if {$rm140_match!=""} {
			set gnome [lindex $rm140_match 0]
			set spt_fun_ignore 0
			rm122d_log SELECT_TALK "pass=RM140 partner=$gnome radius=10,30"
			sparetime_talk_start $gnome 1
			call_method $gnome start_talk $myref
			set willing_to_reprod 0
			if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
		}
	}
$end
$start
$replace
		if {$spt_talk_desire>5.0&&($neednothing+(($statmask&1)==0)>1||((($statmask&7)&6)||$spt_talk_desire+10>[hmax $spt_place_desire $spt_home_desire]))} {
$with
		if {$rm140_talk_done && $spt_talk_desire>5.0&&($neednothing+(($statmask&1)==0)>1||((($statmask&7)&6)||$spt_talk_desire+10>[hmax $spt_place_desire $spt_home_desire]))} {
$end
$start
$replace
		if {$spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0)} {
$with
		if {($rm140_talk_done || $rm140_talk_attempts>=5) && ($spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0))} {
$end
$start
$replace
		if {$spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5} {
$with
		if {($rm140_talk_done || $rm140_talk_attempts>=5) && ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5)} {
$end
$start
$replace
	if {$rm139_wait_for_ug} {return 0}
	//fun_log "spare_find_talker $spt_talkfind_counter"
$with
	if {$rm139_wait_for_ug} {return 0}
	global rm140_talk_done
	if {!$rm140_talk_done} {return 0} ;# RM140: search only by timed staged process.
	//fun_log "spare_find_talker $spt_talkfind_counter"
$end

$start
$replace
proc sparetime_fun_start {} {
	global sparetime_fun_mode sparetime_talkanswer spt_place_desire
$with
proc sparetime_fun_start {} {
	global sparetime_fun_mode sparetime_talkanswer spt_place_desire
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
$end

$start
$replace
proc sparetime_place_end {{rm132_reason other}} {
	global sparetime_current_place_ref myref sparetime_avoid_place sparetime_reservation
$with
proc sparetime_place_end {{rm132_reason other}} {
	global sparetime_current_place_ref myref sparetime_avoid_place sparetime_reservation
	global sparetime_seat rm141_ug_start rm141_ug_link rm141_talk_seen
$end

$start
$replace
				rm122d_log SELECT_PLACE "pass=$pass ref=$place kind=[get_objclass $place] prefer=0 talk_desire=$spt_talk_desire place_desire=$spt_place_desire"
				set spt_fun_ignore 0
$with
				rm122d_log SELECT_PLACE "pass=$pass ref=$place kind=[get_objclass $place] prefer=0 talk_desire=$spt_talk_desire place_desire=$spt_place_desire"
				set rm141_ug_start [gettime]
				set rm141_ug_link -1
				set rm141_ug_chosen $place
				set spt_fun_ignore 0
$end

$start
$replace
				set dummy [prod_guest getlink $place $link]
				tasklist_add this "walk_dummy $place $dummy"
$with
				set dummy [prod_guest getlink $place $link]
				set rm141_ug_link $link
				catch {rm122d_log RM141_UG_SELECT "ref=$place kind=[get_objclass $place] reserved=$sparetime_reservation link=$link dummy=$dummy guest=[prod_guest guestget $place $link]"}
				tasklist_add this "walk_dummy $place $dummy"
$end

$start
$replace
	set rm132_last $spt_last_place
	set rm132_reported 0
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
$with
	set rm132_last $spt_last_place
	set rm132_reported 0
	set rm141_ug_age -1
	catch {set rm141_ug_age [expr {[gettime]-$rm141_ug_start}]}
	set rm141_link -1
	catch {set rm141_link $rm141_ug_link}
	set rm141_engine_guest NA
	set rm141_venue_snapshot unavailable
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
		if {$rm141_link>=0} {catch {set rm141_engine_guest [prod_guest guestget $sparetime_current_place_ref $rm141_link]}}
		catch {set rm141_venue_snapshot [call_method $sparetime_current_place_ref rm141_guest_snapshot $myref]}
	}
	catch {rm122d_log RM141_UG_PREEND "ref=$sparetime_current_place_ref kind=$sparetime_current_place age=$rm141_ug_age reason=$rm132_reason reserved=$sparetime_reservation seat=$sparetime_seat link=$rm141_link engine_guest=$rm141_engine_guest venue=[list $rm141_venue_snapshot] tasks=[tasklist_cnt this] walk=[get_walkresult this] first_seen=$rm141_talk_seen lock=$rm139_wait_for_ug"}
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
$end

$start
$replace
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
		foreach entry [call_method $sparetime_current_place_ref remove_from_guestlist $myref] {
$with
	if {$sparetime_current_place_ref&&[obj_valid $sparetime_current_place_ref]} {
		set rm141_ug_reply [call_method $sparetime_current_place_ref remove_from_guestlist $myref]
		catch {rm122d_log RM141_UG_CALLBACK "ref=$sparetime_current_place_ref reply=[list $rm141_ug_reply]"}
		foreach entry $rm141_ug_reply {
$end

$start
$replace
		rm122d_log PLACE_END "ref=$sparetime_current_place_ref kind=$sparetime_current_place reason=$rm132_reason reported=$rm132_reported credited=[expr {$spt_last_place!=$rm132_last}]"
$with
		rm122d_log PLACE_END "ref=$sparetime_current_place_ref kind=$sparetime_current_place reason=$rm132_reason reported=$rm132_reported credited=[expr {$spt_last_place!=$rm132_last}]"
		catch {rm122d_log RM141_UG_POSTEND "ref=$sparetime_current_place_ref age=$rm141_ug_age reason=$rm132_reason reported=$rm132_reported credited=[expr {$spt_last_place!=$rm132_last}] before_link=$rm141_engine_guest venue=[list $rm141_venue_snapshot]"}
$end

$start
$replace
	if {$rm139_wait_for_ug} {catch {rm122d_log RM139_TALK_UNLOCK "reason=ug_fail detail=$reason"}}
	set rm139_wait_for_ug 0
$with
	if {$rm139_wait_for_ug} {catch {rm122d_log RM139_TALK_UNLOCK "reason=ug_fail detail=$reason"}}
	catch {rm122d_log RM141_UG_FAIL "ref=$sparetime_current_place_ref reason=$reason lock_before=$rm139_wait_for_ug"}
	set rm139_wait_for_ug 0
$end

$start
$replace
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
	global spt_prtn_desire
$with
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
	global rm142_bar_wait_pending rm142_bar_wait_deadline rm142_bar_retry_next
	global spt_prtn_desire
$end

$start
$replace
					if {!$link} {set link [call_method $place default_link]}
					set sparetime_reservation 1
					log "[get_objname this] checking in reserved at $link"
$with
					if {!$link} {
						set link [call_method $place default_link]
						if {[get_objclass $place]=="Bar"} {
							# Free slots can disappear between selection and reservation.
							# Keep travelling; do NOT claim somebody else's seat.
							set rm142_bar_wait_pending 1
							set rm142_bar_wait_deadline 0.0
							set rm142_bar_retry_next 0.0
							set sparetime_reservation 0
							catch {rm122d_log RM142_BAR_NO_SLOT "ref=$place fallback_link=$link occupied=[prod_guest guestget $place $link]"}
						} else {set sparetime_reservation 1}
					} else {
						set sparetime_reservation 1
					}
					log "[get_objname this] checking in reserved at $link"
$end

$start
$replace
				catch {rm122d_log RM141_UG_SELECT "ref=$place kind=[get_objclass $place] reserved=$sparetime_reservation link=$link dummy=$dummy guest=[prod_guest guestget $place $link]"}
				tasklist_add this "walk_dummy $place $dummy"
				set_objworkicons this [get_objclass $place]
$with
				catch {rm122d_log RM141_UG_SELECT "ref=$place kind=[get_objclass $place] reserved=$sparetime_reservation link=$link dummy=$dummy guest=[prod_guest guestget $place $link]"}
				if {$rm142_bar_wait_pending} {
					# Wait close to the bar without blocking an occupied waiting dummy.
					set rm142_waitpos [get_place -center [get_pos $place] -rect -6 -8 6 8 -except this -nearpos [get_pos this]]
					if {[llength $rm142_waitpos]>=3 && [lindex $rm142_waitpos 0]>0} {
						tasklist_add this "walk_pos \{$rm142_waitpos\}"
					} else {
						# Fallback only for navigation; no guest slot is claimed.
						tasklist_add this "walk_dummy $place $dummy"
					}
				} else {
					tasklist_add this "walk_dummy $place $dummy"
				}
				set_objworkicons this [get_objclass $place]
$end

$start
$replace
				set rm141_ug_chosen $place
				set spt_fun_ignore 0
$with
				set rm141_ug_chosen $place
				set rm142_bar_wait_pending 0
				set spt_fun_ignore 0
$end

$start
$replace
proc sparetime_fun_loop {} {
	global sparetime_talkissues sparetime_fun_mode sparetime_fun_history
$with
# RM142: retry reservation at a real 2-game-second cadence for at most 30
# game seconds after arrival; no phantom guest/slot is created.
proc rm142_bar_wait_loop {} {
	global rm142_bar_wait_pending rm142_bar_wait_deadline rm142_bar_retry_next
	global sparetime_current_place_ref sparetime_fun_mode sparetime_reservation rm141_ug_link myref
	set place $sparetime_current_place_ref
	if {!$place || ![obj_valid $place] || [get_prod_pack $place] || ![get_buildupstate $place] || [call_method $place get_inactive]} {
		catch {rm122d_log RM142_BAR_WAIT_ABORT "ref=$place reason=invalid_or_inactive"}
		set rm142_bar_wait_pending 0
		sparetime_place_end
		set sparetime_fun_mode "none"
		return
	}
	set now [gettime]
	if {$rm142_bar_wait_deadline==0.0} {
		set rm142_bar_wait_deadline [expr {$now+30.0}]
		set rm142_bar_retry_next $now
		catch {rm122d_log RM142_BAR_WAIT_START "ref=$place until=$rm142_bar_wait_deadline"}
	}
	if {$now>=$rm142_bar_wait_deadline} {
		catch {rm122d_log RM142_BAR_WAIT_TIMEOUT "ref=$place waited=30"}
		set rm142_bar_wait_pending 0
		sparetime_place_end
		set sparetime_fun_mode "none"
		return
	}
	if {$now>=$rm142_bar_retry_next} {
		set rm142_bar_retry_next [expr {$now+2.0}]
		set link [call_method $place reserve_seat $myref]
		if {$link>0} {
			set rm142_bar_wait_pending 0
			set sparetime_reservation 1
			set rm141_ug_link $link
			set dummy [prod_guest getlink $place $link]
			catch {rm122d_log RM142_BAR_WAIT_RESOLVED "ref=$place link=$link elapsed=[expr {$now-($rm142_bar_wait_deadline-30.0)}]"}
			tasklist_add this "walk_dummy $place $dummy"
			return
		}
		catch {rm122d_log RM142_BAR_WAIT_RETRY "ref=$place remaining=[expr {$rm142_bar_wait_deadline-$now}]"}
	}
	play_anim wait
}
proc sparetime_fun_loop {} {
	global sparetime_talkissues sparetime_fun_mode sparetime_fun_history
$end

$start
$replace
		"place" {
			global sparetime_current_place_ref sparetime_current_place sparetime_reservation
			sparetime_check_prtn
$with
		"place" {
			global sparetime_current_place_ref sparetime_current_place sparetime_reservation rm142_bar_wait_pending
			if {$rm142_bar_wait_pending} {rm142_bar_wait_loop;return}
			sparetime_check_prtn
$end

$start
$replace
	global sparetime_fun_mode sparetime_current_place spt_last_place rm139_wait_for_ug
	set rm132_last $spt_last_place
$with
	global sparetime_fun_mode sparetime_current_place spt_last_place rm139_wait_for_ug rm142_bar_wait_pending
	set rm142_bar_wait_pending 0
	set rm132_last $spt_last_place
$end

$start
$replace
proc sparetime_fun_end {} {
	global sparetime_talkanswer sparetime_fun_mode willing_to_reprod talk_issue_history
$with
proc sparetime_fun_end {} {
	global sparetime_talkanswer sparetime_fun_mode willing_to_reprod talk_issue_history rm142_bar_wait_pending
	set rm142_bar_wait_pending 0
$end

$start
$replace
						} else {set sparetime_reservation 1}
					} else {
						set sparetime_reservation 1
					}
$with
						} else {
							# RM143: an unavailable reserve link is NOT a real guest slot.
							# Never walk to an occupied Theater/Bowling waiting dummy.
							catch {rm122d_log RM143_UG_RESERVE_FAILED "ref=$place kind=[get_objclass $place] fallback=$link occupant=[prod_guest guestget $place $link]"}
							set sparetime_current_place_ref 0
							set sparetime_current_place 0
							set sparetime_reservation 0
							set qplace ""
							set statmask [expr {$statmask|2}]
							continue
						}
					} else {
						set sparetime_reservation 1
					}
$end

$start
$replace
				catch {rm122d_log RM141_UG_SELECT "ref=$place kind=[get_objclass $place] reserved=$sparetime_reservation link=$link dummy=$dummy guest=[prod_guest guestget $place $link]"}
$with
				catch {rm122d_log RM141_UG_SELECT "ref=$place kind=[get_objclass $place] reserved=$sparetime_reservation link=$link dummy=$dummy guest=[prod_guest guestget $place $link]"}
				if {$sparetime_reservation && [prod_guest guestget $place $link]!=$myref} {
					catch {rm122d_log RM143_UG_RESERVE_CHANGED "ref=$place kind=[get_objclass $place] link=$link actual=[prod_guest guestget $place $link] expected=$myref"}
				}
$end

$start
$replace
			if {!$found&&[prod_guest guestfree $place]==-1} {
				log "no seat free at $place"
				set placefail 1
			} elseif {$placename=="pub"&&[get_prod_materialneed $place]} {
$with
			if {!$found&&[prod_guest guestfree $place]==-1 && !([get_objclass $place]=="Theater" && [call_method $place rm144_wait_room])} {
				log "no seat free at $place"
				set placefail 1
			} elseif {$placename=="pub"&&[get_prod_materialneed $place]} {
$end

$start
$replace
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
	global rm142_bar_wait_pending rm142_bar_wait_deadline rm142_bar_retry_next
$with
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
	global rm142_bar_wait_pending rm142_bar_wait_deadline rm142_bar_retry_next
	global rm144_theater_wait_pending rm144_theater_wait_deadline rm144_theater_retry_next
$end

$start
$replace
				set rm142_bar_wait_pending 0
				set spt_fun_ignore 0
$with
				set rm142_bar_wait_pending 0
				set rm144_theater_wait_pending 0
				set spt_fun_ignore 0
$end

$start
$replace
						} else {
							# RM143: an unavailable reserve link is NOT a real guest slot.
							# Never walk to an occupied Theater/Bowling waiting dummy.
							catch {rm122d_log RM143_UG_RESERVE_FAILED
$with
						} elseif {[get_objclass $place]=="Theater" && [call_method $place rm144_wait_join $myref]} {
							# The dwarf can travel without owning a real waiting dummy.
							set rm144_theater_wait_pending 1
							set rm144_theater_wait_deadline 0.0
							set rm144_theater_retry_next 0.0
							set sparetime_reservation 0
							catch {rm122d_log RM144_THEATER_QUEUE_JOIN "ref=$place waiters=[call_method $place rm144_wait_state]"}
						} else {
							# RM143: an unavailable reserve link is NOT a real guest slot.
							# Never walk to an occupied Theater/Bowling waiting dummy.
							catch {rm122d_log RM143_UG_RESERVE_FAILED
$end

$start
$replace
				if {$rm142_bar_wait_pending} {
					# Wait close to the bar without blocking an occupied waiting dummy.
$with
				if {$rm142_bar_wait_pending || $rm144_theater_wait_pending} {
					# Virtual queue stays near the destination, not on an occupied dummy.
$end

$start
$replace
					if {[llength $rm142_waitpos]>=3 && [lindex $rm142_waitpos 0]>0} {
						tasklist_add this "walk_pos \{$rm142_waitpos\}"
					} else {
						# Fallback only for navigation; no guest slot is claimed.
						tasklist_add this "walk_dummy $place $dummy"
					}
$with
					if {[llength $rm142_waitpos]>=3 && [lindex $rm142_waitpos 0]>0} {
						tasklist_add this "walk_pos \{$rm142_waitpos\}"
					} elseif {$rm144_theater_wait_pending} {
						# No safe standing position found. Never use an occupied theater dummy.
						catch {call_method $place rm144_wait_leave $myref}
						set rm144_theater_wait_pending 0
						catch {rm122d_log RM144_THEATER_QUEUE_NO_POSITION "ref=$place"}
						set sparetime_current_place_ref 0
						set sparetime_current_place 0
						set qplace ""
						set statmask [expr {$statmask|2}]
						continue
					} else {
						# Original Bar fallback; no guest slot is claimed.
						tasklist_add this "walk_dummy $place $dummy"
					}
$end

$start
$replace
proc sparetime_fun_loop {} {
	global sparetime_talkissues sparetime_fun_mode sparetime_fun_history
$with
# RM144: Theatre's additional two virtual waiting spaces, 30 game seconds
# AFTER arrival; native theater seats and theater no-show timer remain separate.
proc rm144_theater_wait_loop {} {
	global rm144_theater_wait_pending rm144_theater_wait_deadline rm144_theater_retry_next
	global sparetime_current_place_ref sparetime_fun_mode sparetime_reservation rm141_ug_link myref sparetime_seat
	set place $sparetime_current_place_ref
	if {!$place || ![obj_valid $place] || [get_prod_pack $place] || ![get_buildupstate $place] || [call_method $place get_inactive]} {
		if {$place && [obj_valid $place]} {catch {call_method $place rm144_wait_leave $myref}}
		catch {rm122d_log RM144_THEATER_QUEUE_ABORT "ref=$place reason=invalid_or_inactive"}
		set rm144_theater_wait_pending 0
		sparetime_place_end theater_queue_invalid
		set sparetime_fun_mode "none"
		return
	}
	set now [gettime]
	if {$rm144_theater_wait_deadline==0.0} {
		set rm144_theater_wait_deadline [expr {$now+30.0}]
		set rm144_theater_retry_next $now
		catch {rm122d_log RM144_THEATER_QUEUE_START "ref=$place until=$rm144_theater_wait_deadline"}
	}
	if {$now >= $rm144_theater_wait_deadline} {
		catch {rm122d_log RM144_THEATER_QUEUE_TIMEOUT "ref=$place waited=30"}
		catch {call_method $place rm144_wait_leave $myref}
		set rm144_theater_wait_pending 0
		sparetime_place_end theater_queue_timeout
		set sparetime_fun_mode "none"
		return
	}
	if {$now >= $rm144_theater_retry_next} {
		set rm144_theater_retry_next [expr {$now+2.0}]
		if {[call_method $place rm144_wait_is_first $myref]} {
			# RM145: a free spectator seat is preferable to a reserved waiting dummy.
			# Honor spectators already registered, and physically waiting guests.
			set rm145_audience [call_method $place rm145_free_audience_seat]
			if {$rm145_audience>=0} {
				prod_guest guestset $place $rm145_audience $myref
				if {[prod_guest guestget $place $rm145_audience]==$myref} {
					prod_guest resetorder $place $rm145_audience
					set sparetime_seat $rm145_audience
					set sparetime_reservation 0
					set rm141_ug_link $rm145_audience
					catch {call_method $place rm144_wait_leave $myref}
					set rm144_theater_wait_pending 0
					set dummy [prod_guest getlink $place $rm145_audience]
					catch {rm122d_log RM145_THEATER_DIRECT_SEAT "ref=$place slot=$rm145_audience from=virtual elapsed=[expr {$now-($rm144_theater_wait_deadline-30.0)}]"}
					tasklist_add this "walk_dummy $place $dummy"
					return
				}
			}
			set link [call_method $place reserve_seat $myref]
			if {$link>0} {
				catch {call_method $place rm144_wait_leave $myref}
				set rm144_theater_wait_pending 0
				set sparetime_reservation 1
				set rm141_ug_link $link
				set dummy [prod_guest getlink $place $link]
				catch {rm122d_log RM144_THEATER_QUEUE_RESOLVED "ref=$place link=$link elapsed=[expr {$now-($rm144_theater_wait_deadline-30.0)}]"}
				tasklist_add this "walk_dummy $place $dummy"
				return
			}
		}
		catch {rm122d_log RM144_THEATER_QUEUE_RETRY "ref=$place remaining=[expr {$rm144_theater_wait_deadline-$now}] queue=[call_method $place rm144_wait_state]"}
	}
	play_anim wait
}
proc sparetime_fun_loop {} {
	global sparetime_talkissues sparetime_fun_mode sparetime_fun_history
$end

$start
$replace
			global sparetime_current_place_ref sparetime_current_place sparetime_reservation rm142_bar_wait_pending
			if {$rm142_bar_wait_pending} {rm142_bar_wait_loop;return}
$with
			global sparetime_current_place_ref sparetime_current_place sparetime_reservation rm142_bar_wait_pending rm144_theater_wait_pending
			if {$rm142_bar_wait_pending} {rm142_bar_wait_loop;return}
			if {$rm144_theater_wait_pending} {rm144_theater_wait_loop;return}
$end

$start
$replace
			if {$rm142_bar_wait_pending} {rm142_bar_wait_loop;return}
			if {$rm144_theater_wait_pending} {rm144_theater_wait_loop;return}
$with
			if {$rm142_bar_wait_pending} {rm142_bar_wait_loop;return}
			if {![info exists rm144_theater_wait_pending]} {set rm144_theater_wait_pending 0}
			if {$rm144_theater_wait_pending} {rm144_theater_wait_loop;return}
$end

$start
$replace
	global sparetime_fun_mode sparetime_current_place spt_last_place rm139_wait_for_ug rm142_bar_wait_pending
	set rm142_bar_wait_pending 0
$with
	global sparetime_fun_mode sparetime_current_place spt_last_place rm139_wait_for_ug rm142_bar_wait_pending rm144_theater_wait_pending
	if {$sparetime_current_place_ref && [obj_valid $sparetime_current_place_ref] && [get_objclass $sparetime_current_place_ref]=="Theater"} {
		catch {call_method $sparetime_current_place_ref rm144_wait_leave $myref}
	}
	set rm144_theater_wait_pending 0
	set rm142_bar_wait_pending 0
$end

$start
$replace
			} else {
				set reserve 1
			}
			log "pl: pc $pathcosts, afs [call_method $place ask_for_seat], afr [call_method $place ask_for_reserve] $reserve"
$with
			} else {
				# RM145: for remote theater visits, book a real spectator seat
				# directly if there is one. Do not clog both waiting dummies
				# while the whole audience area is empty.
				if {$placename=="tht" && [call_method $place rm145_free_audience_seat]>=0} {
					set reserve 0
					catch {rm122d_log RM145_THEATER_DIRECT_CANDIDATE "ref=$place path=$pathcosts"}
				} else {
					set reserve 1
				}
			}
			log "pl: pc $pathcosts, afs [call_method $place ask_for_seat], afr [call_method $place ask_for_reserve] $reserve"
$end

$start
$replace
						if {[check_method $sparetime_current_place get_next_action]} {
							set first 1
							foreach cmd [call_method $place get_next_action $myref] {
								if {$first} {eval $cmd} {tasklist_add this $cmd}
								set first 0
							}
							//log "tl: [tasklist_list this]"
							return
						}
$with
						if {[check_method $sparetime_current_place get_next_action]} {
							# RM146: expose a Theater script failure; never strand a dwarf
							# in place mode following an unhandled guest-action exception.
							if {$sparetime_current_place=="Theater"} {
								if {[catch {set rm146_cmds [call_method $place get_next_action $myref]} rm146_err]} {
									catch {rm122d_log RM146_THEATER_ACTION_ERROR "ref=$place error=[list $rm146_err]"}
									sparetime_place_end theater_action_error
									set sparetime_fun_mode "none"
									return
								}
							} else {
								set rm146_cmds [call_method $place get_next_action $myref]
							}
							set first 1
							foreach cmd $rm146_cmds {
								if {$first} {eval $cmd} {tasklist_add this $cmd}
								set first 0
							}
							//log "tl: [tasklist_list this]"
							return
						}
$end

$start
$replace
							foreach cmd $rm146_cmds {
								if {$first} {eval $cmd} {tasklist_add this $cmd}
								set first 0
							}
$with
							foreach cmd $rm146_cmds {
								if {$first && $sparetime_current_place=="Theater"} {
									if {[catch {eval $cmd} rm146_err]} {
										catch {rm122d_log RM146_THEATER_ACTION_ERROR "ref=$place phase=execute command=[list $cmd] error=[list $rm146_err]"}
										sparetime_place_end theater_action_error
										set sparetime_fun_mode "none"
										return
									}
							} elseif {$first} {
								eval $cmd
							} else {
								tasklist_add this $cmd
							}
							set first 0
						}
$end

$start
$replace
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
$with
	global rm141_ug_start rm141_ug_link rm141_ug_chosen
	global rm141_talk_seen rm149_home_done rm142_bath_visit_completed
	# Earlier savegames may enter a running free shift without the new state variable.
	if {![info exists rm149_home_done]} {set rm149_home_done 0}
$end

$start
$replace
	if {$rm140_talk_done || $rm139_wait_for_ug || $rm140_talk_attempts>=5} {return ""}
	set now [gettime]
	if {$now<$rm140_talk_next} {return ""}
$with
	if {$rm140_talk_done || $rm139_wait_for_ug} {return ""}
	set now [gettime]
	if {$now<$rm140_talk_next} {return ""}
	if {$rm140_talk_attempts>=5} {
		set rm140_talk_attempts 0
		catch {rm122d_log RM149_TALK_RETRY "after_failed_batch=5"}
	}
$end

$start
$replace
	if {$rm140_talk_done || $rm139_wait_for_ug} {return ""}
$with
	global rm141_talk_seen
	if {$rm141_talk_seen || $rm139_wait_for_ug} {return ""}
$end

$start
$replace
		if {$rm140_talk_attempts==5} {catch {rm122d_log RM140_OPEN_VENUES "ug_home=1"}}
$with
		if {$rm140_talk_attempts==5} {
			# RM149: no entertainment/home unlock without a real first conversation.
			set rm140_talk_next [expr {$now+60.0}]
			catch {rm122d_log RM149_TALK_RETRY_SCHEDULED "next=$rm140_talk_next"}
		}
$end

$start
$replace
	if {!$rm140_talk_done && $rm140_talk_attempts<5 && !$rm139_wait_for_ug} {
$with
	if {!$rm141_talk_seen && !$rm139_wait_for_ug} {
$end

$start
$replace
		if {($rm140_talk_done || $rm140_talk_attempts>=5) && ($spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0))} {
$with
		if {$rm141_talk_seen && $rm149_home_done && $rm142_bath_visit_completed && ($spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0))} {
$end

$start
$replace
		if {($rm140_talk_done || $rm140_talk_attempts>=5) && ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5)} {
$with
		if {$rm141_talk_seen && (!$rm149_home_done || ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5))} {
$end

$start
$replace
		rm122d_log HOME_CHECK "pass=$pass need=$neednothing mask=$statmask old=$rm122d_homeold new=$rm122d_homenew home_desire=$spt_home_desire"
		if {$rm141_talk_seen && (!$rm149_home_done || ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5))} {
$with
		rm122d_log HOME_CHECK "pass=$pass need=$neednothing mask=$statmask old=$rm122d_homeold new=$rm122d_homenew home_desire=$spt_home_desire"
		# RM149: bordell remains an option BEFORE mandatory home completion.
		if {$rm141_talk_seen && !$rm149_home_done && $spt_sex_desire>80.0} {
			set rm149_sex [sparetime_sex_find]
			if {$rm149_sex!=""} {
				set spt_fun_ignore 0
				set rm149_sexplace [lindex $rm149_sex 0]
				sparetime_check_in $rm149_sexplace
				set rm149_sexdummy [prod_guest getlink $rm149_sexplace 0]
				tasklist_add this "walk_dummy $rm149_sexplace $rm149_sexdummy"
				set_objworkicons this [get_objclass $rm149_sexplace]
				tasklist_add this "set_objworkicons this"
				set sparetime_fun_mode "sex"
				set willing_to_reprod 0
				catch {rm122d_log RM149_EARLY_SEX "before_home_ok=1 ref=$rm149_sexplace"}
				if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
			}
		}
		if {$rm141_talk_seen && (!$rm149_home_done || ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5))} {
$end

$start
$replace
	if {$spt_home_counter>1} {
		sparetime_fun_entry "home"
	}
$with
	if {$spt_home_counter>1} {
		sparetime_fun_entry "home"
		global rm149_home_done
		if {![info exists rm149_home_done] || !$rm149_home_done} {
			set rm149_home_done 1
			catch {rm122d_log RM149_HOME_OK "actions=$spt_home_counter"}
		}
	}
$end

$start
$replace
			}
		}
		# A recent living-room visit makes an entertainment activity more desirable.
		# If no suitable entertainment place exists, the regular home fallback remains.
		if {$rm141_talk_seen && $rm149_home_done && $rm142_bath_visit_completed && ($spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0))} {
			if {$qplace==0} {set qplace [sparetime_place_find]} {set qplace ""}
			//if {$sparetime_fun_mode=="talk"} {return $qplace}
			if {$qplace==""} {
					# RM139: failed availability/reservation may restore talk acceptance.
$with
			}
		}
		# A recent living-room visit makes an entertainment activity more desirable.
		# If no suitable entertainment place exists, the regular home fallback remains.
		if {$rm141_talk_seen && ($rm149_home_done || ![rm150_has_facility home]) && ($rm142_bath_visit_completed || ![rm150_has_facility bath]) && ($spt_place_desire>80.0||($neednothing+(($statmask&2)==0)>1||($spt_fun_stations&6)!=4)&&$spt_place_desire>30.0||($spt_last_home>$spt_last_place&&$spt_place_desire>15.0))} {
			if {$qplace==0} {set qplace [sparetime_place_find]} {set qplace ""}
			//if {$sparetime_fun_mode=="talk"} {return $qplace}
			if {$qplace==""} {
					# RM139: failed availability/reservation may restore talk acceptance.
$end

$start
$replace
				catch {rm122d_log RM149_EARLY_SEX "before_home_ok=1 ref=$rm149_sexplace"}
				if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
			}
		}
		if {$rm141_talk_seen && (!$rm149_home_done || ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5))} {
			if {$qhome==0} {set qhome [sparetime_home_find]} {set qhome ""}
			fun_log "HomeFind: $qhome"
			if {$qhome==""} {
				set statmask [expr {$statmask|4}]
$with
				catch {rm122d_log RM149_EARLY_SEX "before_home_ok=1 ref=$rm149_sexplace"}
				if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
			}
		}
		if {$rm141_talk_seen && [rm150_has_facility home] && (!$rm149_home_done || ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5))} {
			if {$qhome==0} {set qhome [sparetime_home_find]} {set qhome ""}
			fun_log "HomeFind: $qhome"
			if {$qhome==""} {
				set statmask [expr {$statmask|4}]
$end

$start
$replace
	global sparetime_recent_fun spt_last_place
	if {[gettime]-$spt_last_place>50.0} {
		sparetime_fun_entry "place"
		lappend sparetime_recent_fun [sparetime_translate_name $sparetime_current_place "cv"]
		if {[llength $sparetime_recent_fun]>10} {lrem sparetime_recent_fun 0}
		set sparetime_avoid_place [list $sparetime_current_place_ref [gettime]]
	}
}

$with
	global sparetime_recent_fun spt_last_place
	if {[gettime]-$spt_last_place>50.0} {
		sparetime_fun_entry "place"
		lappend sparetime_recent_fun [sparetime_translate_name $sparetime_current_place "cv"]
		set sparetime_recent_fun [lrange $sparetime_recent_fun end-5 end]
		set sparetime_avoid_place [list $sparetime_current_place_ref [gettime]]
	}
}

$end

$start
$replace
proc rm140_find_talk {} {
	global rm140_talk_attempts rm140_talk_next rm140_talk_done rm139_wait_for_ug
	global rm141_talk_seen
	if {$rm141_talk_seen || $rm139_wait_for_ug} {return ""}
	set now [gettime]
	if {$now<$rm140_talk_next} {return ""}
	if {$rm140_talk_attempts>=5} {
		set rm140_talk_attempts 0
		catch {rm122d_log RM149_TALK_RETRY "after_failed_batch=5"}
	}
	set result [sparetime_talk_find 10]
	set radius 10
	if {$result==""} {
		set radius 30
		set result [sparetime_talk_find 30]
	}
	set rm140_talk_next [expr {$now+20.0}]
	if {$result==""} {
		incr rm140_talk_attempts
		catch {rm122d_log RM140_TALK_SEARCH "result=fail attempts=$rm140_talk_attempts radius=10,30 next=$rm140_talk_next"}
		if {$rm140_talk_attempts==3} {catch {rm122d_log RM140_OPEN_NEEDS "food_bath=1"}}
		if {$rm140_talk_attempts==5} {
			# RM149: no entertainment/home unlock without a real first conversation.
			set rm140_talk_next [expr {$now+60.0}]
			catch {rm122d_log RM149_TALK_RETRY_SCHEDULED "next=$rm140_talk_next"}
		}
	} else {
		catch {rm122d_log RM140_TALK_SEARCH "result=found radius=$radius partner=[lindex $result 0] attempts=$rm140_talk_attempts"}
	}
	return $result
}
$with
# RM153: per-shift randomized order, real failed attempts and independent UG gate.
proc rm153_reset {} {
	global rm153_order rm153_failures rm153_next
	set rm153_order {}
	set rm153_failures {0 0 0}
	set rm153_next {0 0 0}
}
proc rm153_init {} {
	global rm153_order rm153_failures rm153_next
	if {![info exists rm153_failures] || ![info exists rm153_next] || ![info exists rm153_order]} {rm153_reset}
	if {$rm153_order==""} {
		set rm153_order [lindex {{talk bath home} {talk home bath} {bath talk home} {bath home talk} {home talk bath} {home bath talk}} [irandom 6]]
		catch {rm122d_log RM153_ORDER "order=[list $rm153_order]"}
	}
}
proc rm153_waived {stage} {
	global rm153_failures
	rm153_init
	set idx [lsearch -exact {talk bath home} $stage]
	set limit [lindex {5 3 3} $idx]
	return [expr {[lindex $rm153_failures $idx]>=$limit}]
}
proc rm153_resolved {stage} {
	global rm141_talk_seen rm142_bath_visit_completed rm149_home_done
	if {[rm153_waived $stage]} {return 1}
	switch $stage {
		talk {return $rm141_talk_seen}
		bath {return [expr {$rm142_bath_visit_completed || ![rm150_has_facility bath]}]}
		home {return [expr {([info exists rm149_home_done] && $rm149_home_done) || ![rm150_has_facility home]}]}
	}
	return 0
}
proc rm153_ready_order {} {
	global rm153_order rm153_next rm151_bath_retry at_Nu at_Al
	rm153_init
	set ready {}
	set now [gettime]
	foreach stage $rm153_order {
		if {[rm153_resolved $stage]} {continue}
		if {$now<[lindex $rm153_next [lsearch -exact {talk bath home} $stage]]} {continue}
		if {$stage=="bath" && (([info exists at_Nu] && $at_Nu<0.30) || ([info exists at_Al] && $at_Al<0.30) || ([info exists rm151_bath_retry] && $now<$rm151_bath_retry))} {continue}
		lappend ready $stage
	}
	return $ready
}
proc rm153_fail {stage reason} {
	global rm153_failures rm153_next
	if {[rm153_resolved $stage]} {return}
	set idx [lsearch -exact {talk bath home} $stage]
	set count [expr {[lindex $rm153_failures $idx]+1}]
	set rm153_failures [lreplace $rm153_failures $idx $idx $count]
	set delay [lindex {20 20 20} $idx]
	set rm153_next [lreplace $rm153_next $idx $idx [expr {[gettime]+$delay}]]
	catch {rm122d_log RM153_STAGE_FAIL "stage=$stage reason=$reason count=$count waived=[rm153_waived $stage]"}
}
proc rm153_ug_ready {} {
	foreach stage {talk bath home} {if {![rm153_resolved $stage]} {return 0}}
	return 1
}
proc rm153_try_bath {} {
	# The existing bath helper performs the real availability query. A cooldown
	# is not a failed attempt; ready_order has already excluded that case.
	if {[lindex [rm153_ready_order] 0]!="bath"} {return 0}
	if {[rm151_bath_available]} {return 1}
	rm153_fail bath no_available_seat
	return 0
}
proc rm140_find_talk {} {
	global rm140_talk_attempts rm140_talk_next rm139_wait_for_ug rm153_failures
	if {[rm153_resolved talk] || $rm139_wait_for_ug} {return ""}
	set result [sparetime_talk_find 10]
	set radius 10
	if {$result==""} {
		set radius 30
		set result [sparetime_talk_find 30]
	}
	if {$result==""} {
		rm153_fail talk no_partner
		set rm140_talk_attempts [lindex $rm153_failures 0]
		catch {rm122d_log RM140_TALK_SEARCH "result=fail attempts=$rm140_talk_attempts radius=10,30"}
	} else {
		catch {rm122d_log RM140_TALK_SEARCH "result=found radius=$radius partner=[lindex $result 0] attempts=$rm140_talk_attempts"}
	}
	return $result
}
$end

$start
$replace
	if {!$rm141_talk_seen && !$rm139_wait_for_ug} {
		set rm140_match [rm140_find_talk]
		if {$rm140_match!=""} {
			set gnome [lindex $rm140_match 0]
			set spt_fun_ignore 0
			rm122d_log SELECT_TALK "pass=RM140 partner=$gnome radius=10,30"
			sparetime_talk_start $gnome 1
			call_method $gnome start_talk $myref
			set willing_to_reprod 0
			if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
		}
	}
$with
	# Only pending, ready stages compete; bath is started by the occupation dispatcher.
	foreach rm153_stage [rm153_ready_order] {
		if {$rm153_stage=="bath"} {break}
		if {$rm153_stage=="talk"} {
			set rm140_match [rm140_find_talk]
			if {$rm140_match==""} {continue}
			set gnome [lindex $rm140_match 0]
			set spt_fun_ignore 0
			rm122d_log SELECT_TALK "pass=RM153 partner=$gnome radius=10,30"
			sparetime_talk_start $gnome 1
			call_method $gnome start_talk $myref
			set willing_to_reprod 0
			if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
		}
		if {$rm153_stage=="home"} {
			set rm153_home [sparetime_home_find]
			if {$rm153_home==""} {rm153_fail home no_available_seat; continue}
			set spt_fun_ignore 0
			rm122d_log SELECT_HOME "pass=RM153 ref=[lindex $rm153_home 0] home_desire=$spt_home_desire"
			if {[sparetime_home_start $rm153_home]} {return 1}
		}
	}
$end

$start
$replace
if {$rm141_talk_seen && ($rm149_home_done || ![rm150_has_facility home]) && ($rm142_bath_visit_completed || ![rm150_has_facility bath]) && ($spt_place_desire
$with
if {[rm153_ug_ready] && ($spt_place_desire
$end

$start
$replace
if {$rm140_talk_done && $spt_talk_desire>5.0
$with
if {[rm153_ug_ready] && ($rm140_talk_done || [rm153_waived talk]) && $spt_talk_desire>5.0
$end

$start
$replace
if {$rm141_talk_seen && !$rm149_home_done && $spt_sex_desire>80.0}
$with
if {![rm153_ug_ready] && $spt_sex_desire>80.0}
$end

$start
$replace
if {$rm141_talk_seen && [rm150_has_facility home] && (!$rm149_home_done || ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5))}
$with
if {[rm153_ug_ready] && ![rm153_waived home] && [rm150_has_facility home] && ($spt_home_desire>80.0||($neednothing+(($statmask&4)==0)>1)&&$spt_home_desire>37.5)}
$end

$start
$replace
	sparetime_check_in $place -1
	set spt_home_counter 0
$with
	if {![sparetime_check_in $place -1]} {
		rm153_fail home reservation_failed
		return 0
	}
	set spt_home_counter 0
$end

$start
$replace
	set sparetime_fun_mode "home"
	set willing_to_reprod 1
}
$with
	set sparetime_fun_mode "home"
	set willing_to_reprod 1
	return 1
}
$end

$start
$replace
	if {!$place||![obj_valid $place]} {
		sparetime_check_in 0
		return
	}
	if {![get_buildupstate $place]||[get_prod_pack $place]} {
		sparetime_home_end
$with
	if {!$place||![obj_valid $place]} {
		sparetime_home_end
		return
	}
	if {![get_buildupstate $place]||[get_prod_pack $place]} {
		sparetime_home_end
$end

$start
$replace
			catch {rm122d_log RM149_HOME_OK "actions=$spt_home_counter"}
		}
	}
	set sparetime_avoid_place
$with
			catch {rm122d_log RM149_HOME_OK "actions=$spt_home_counter"}
		}
	} else {
		rm153_fail home incomplete_visit
	}
	set sparetime_avoid_place
$end

$start
$replace
proc sparetime_home_start {qhome} {
	global sparetime_seat spt_talk_desire spt_home_desire sparetime_talkanswer
	global sparetime_fun_mode willing_to_reprod spt_home_counter
	set place [lindex $qhome 0]
	if {![sparetime_check_in $place -1]} {
		rm153_fail home reservation_failed
		return 0
	}
	set spt_home_counter 0
	set link $sparetime_seat
	set dummy [prod_guest getlink $place $link]
	tasklist_add this "walk_dummy $place $dummy"
	set_objworkicons this [get_objclass $place]
	tasklist_add this "set_objworkicons this"
	if {$spt_talk_desire>$spt_home_desire+30} {
		set sparetime_talkanswer 1
	} else {
		set sparetime_talkanswer 0
	}
	set sparetime_fun_mode "home"
	set willing_to_reprod 1
	return 1
}

proc sparetime_home_loop {} {
	global sparetime_current_place_ref sparetime_current_place
	global sparetime_seat spt_home_counter
	if {$spt_home_counter==0} {
		sparetime_update_quality home $sparetime_current_place
	}
	sparetime_check_prtn
	set place $sparetime_current_place_ref
	if {!$place||![obj_valid $place]} {
		sparetime_home_end
		return
	}
	if {![get_buildupstate $place]||[get_prod_pack $place]} {
		sparetime_home_end
		return
	}
	set alist [call_method $place get_next_action $sparetime_seat]
	set first 1
	foreach act $alist {
		if {$first} {
			eval $act
			set first 0
		} else {
			tasklist_add this $act
		}
	}
}

proc sparetime_home_relief {anim mood {countup 0}} {
	global spt_fun_portion spt_home_counter
	if {$countup} {
		incr spt_home_counter
	}
	//log "homerelief [get_objname this]: $mood $spt_fun_portion -> [expr {$spt_fun_portion*$mood}]"
	add_attrib this atr_Mood [expr {$spt_fun_portion*$mood*1.3}]
	play_anim $anim
}

proc sparetime_home_change_seat {} {
	global sparetime_current_place_ref sparetime_seat spt_home_counter
	if {$spt_home_counter>5} {sparetime_home_end;return}
	if {!$sparetime_current_place_ref} {
		log "[get_objname this] is not at home, so no change seat!"
		return
	}
	set newseat [call_method $sparetime_current_place_ref get_new_seat $sparetime_seat]
	if {$newseat==-1} {sparetime_home_end;return}
	sparetime_check_in $sparetime_current_place_ref $newseat
	set link $sparetime_seat
	set dummy [prod_guest getlink $sparetime_current_place_ref $link]
	tasklist_add this "walk_dummy $sparetime_current_place_ref $dummy"
}
	
$with
# RM154: exact seat selection (including seat zero) and verified ownership.
proc rm154_home_owned {place seat} {
	global sparetime_current_place_ref sparetime_seat
	if {[catch {
		set ok [expr {$place>0 && [obj_valid $place] && [get_buildupstate $place] && ![get_prod_pack $place] && $seat>=0 && $sparetime_current_place_ref==$place && $sparetime_seat==$seat && [prod_guest guestget $place $seat]==[get_ref this]}]
	}]} {return 0}
	return $ok
}
proc rm154_home_claim {place seat} {
	global sparetime_current_place_ref sparetime_current_place sparetime_seat sparetime_reservation
	if {[catch {set free [expr {$place>0 && [obj_valid $place] && [get_buildupstate $place] && ![get_prod_pack $place] && $seat>=0 && [prod_guest guestget $place $seat]==0}]} err] || !$free} {
		catch {rm122d_log RM154_HOME_CLAIM_FAIL "ref=$place seat=$seat detail=not_free_or_invalid"}
		return 0
	}
	if {[catch {
		sparetime_check_in 0
		# Recheck after releasing the old link. Never take somebody else's seat.
		if {[prod_guest guestget $place $seat]!=0} {error seat_taken}
		prod_guest guestset $place $seat [get_ref this]
		set sparetime_current_place_ref $place
		set sparetime_seat $seat
		set sparetime_current_place [get_objclass $place]
		set sparetime_reservation 0
		prod_guest resetorder $place $seat
		if {![rm154_home_owned $place $seat]} {error ownership}
	} err]} {
		catch {rm122d_log RM154_HOME_CLAIM_FAIL "ref=$place seat=$seat detail=[list $err]"}
		catch {if {[obj_valid $place] && [prod_guest guestget $place $seat]==[get_ref this]} {prod_guest guestremove $place [get_ref this]}}
		if {$sparetime_current_place_ref==$place} {set sparetime_current_place_ref 0;set sparetime_current_place 0;set sparetime_reservation 0}
		return 0
	}
	catch {rm122d_log RM154_HOME_CLAIM_OK "ref=$place seat=$seat"}
	return 1
}
proc rm154_home_abort {reason} {
	global sparetime_fun_mode sparetime_current_place_ref sparetime_current_place sparetime_reservation sparetime_seat spt_home_counter
	catch {rm122d_log RM154_HOME_ABORT "reason=[list $reason] ref=$sparetime_current_place_ref seat=$sparetime_seat actions=$spt_home_counter walk=[get_walkresult this] tasks=[tasklist_cnt this]"}
	if {$sparetime_fun_mode!="home"} {return}
	tasklist_clear this
	# Do not reset the order of a seat that now belongs to another dwarf.
	if {$sparetime_current_place_ref && ![rm154_home_owned $sparetime_current_place_ref $sparetime_seat]} {
		catch {if {[obj_valid $sparetime_current_place_ref]} {prod_guest guestremove $sparetime_current_place_ref [get_ref this]}}
		set sparetime_current_place_ref 0
		set sparetime_current_place 0
		set sparetime_reservation 0
	}
	sparetime_home_end
}
proc rm154_home_action {place seat cmd} {
	global sparetime_fun_mode
	if {$sparetime_fun_mode!="home"} {return 0}
	if {![rm154_home_owned $place $seat]} {rm154_home_abort lost_seat;return 0}
	if {[catch {set result [uplevel #0 $cmd]} err]} {
		rm154_home_abort [list action_error $cmd $err]
		return 0
	}
	if {[lindex $cmd 0]=="walk_dummy" && !$result} {rm154_home_abort walk_start_failed;return 0}
	return 1
}
proc sparetime_home_start {qhome} {
	global sparetime_seat spt_talk_desire spt_home_desire sparetime_talkanswer
	global sparetime_fun_mode willing_to_reprod spt_home_counter
	set place [lindex $qhome 0]
	if {[catch {set seat [call_method $place get_random_seat]} err] || ![rm154_home_claim $place $seat]} {
		catch {rm122d_log RM154_HOME_START_FAIL "ref=$place detail=[list $err]"}
		rm153_fail home reservation_failed
		return 0
	}
	set spt_home_counter 0
	set sparetime_fun_mode "home"
	if {[catch {
		set dummy [prod_guest getlink $place $sparetime_seat]
		tasklist_add this [list rm154_home_action $place $sparetime_seat [list walk_dummy $place $dummy]]
		set_objworkicons this [get_objclass $place]
		tasklist_add this "set_objworkicons this"
	} err]} {rm154_home_abort [list start_error $err];return 0}
	if {$spt_talk_desire>$spt_home_desire+30} {
		set sparetime_talkanswer 1
	} else {
		set sparetime_talkanswer 0
	}
	set willing_to_reprod 1
	return 1
}

proc sparetime_home_loop {} {
	global sparetime_current_place_ref sparetime_current_place
	global sparetime_seat spt_home_counter
	set place $sparetime_current_place_ref
	set seat $sparetime_seat
	if {![rm154_home_owned $place $seat]} {rm154_home_abort invalid_place_or_seat;return}
	if {$spt_home_counter==0} {
		sparetime_update_quality home $sparetime_current_place
	}
	sparetime_check_prtn
	if {[catch {set alist [call_method $place get_next_action $seat];set count [llength $alist]} err]} {
		rm154_home_abort [list action_list_error $err];return
	}
	if {!$count} {rm154_home_abort empty_action_list;return}
	catch {rm122d_log RM154_HOME_SEQUENCE "ref=$place seat=$seat actions=$spt_home_counter commands=$count"}
	set first 1
	foreach act $alist {
		if {$first} {
			if {![rm154_home_action $place $seat $act]} {return}
			set first 0
		} else {
			tasklist_add this [list rm154_home_action $place $seat $act]
		}
	}
}

proc sparetime_home_relief {anim mood {countup 0}} {
	global spt_fun_portion spt_home_counter sparetime_current_place_ref sparetime_seat
	if {$countup} {
		incr spt_home_counter
		catch {rm122d_log RM154_HOME_PROGRESS "ref=$sparetime_current_place_ref seat=$sparetime_seat actions=$spt_home_counter anim=$anim"}
	}
	add_attrib this atr_Mood [expr {$spt_fun_portion*$mood*1.3}]
	play_anim $anim
}

proc sparetime_home_change_seat {} {
	global sparetime_current_place_ref sparetime_seat spt_home_counter
	if {$spt_home_counter>5} {sparetime_home_end;return}
	set place $sparetime_current_place_ref
	set oldseat $sparetime_seat
	if {![rm154_home_owned $place $oldseat]} {rm154_home_abort lost_seat_before_change;return}
	if {[catch {set newseat [call_method $place get_new_seat $oldseat]} err]} {rm154_home_abort [list new_seat_error $err];return}
	if {$newseat==-1} {sparetime_home_end;return}
	if {![rm154_home_claim $place $newseat]} {rm154_home_abort seat_change_failed;return}
	catch {rm122d_log RM154_HOME_SEAT_CHANGE "ref=$place old=$oldseat new=$newseat actions=$spt_home_counter"}
	if {[catch {set dummy [prod_guest getlink $place $newseat];tasklist_add this [list rm154_home_action $place $newseat [list walk_dummy $place $dummy]]} err]} {rm154_home_abort [list seat_walk_error $err]}
}
$end

$start
$replace
	log "[get_objname this] home end"
$with
	log "[get_objname this] home end"
	catch {rm122d_log RM154_HOME_END "ref=$sparetime_current_place_ref actions=$spt_home_counter"}
$end

$start
$replace
proc rm154_home_owned {place seat} {
$with
# RM155: observation only; record planned command and last dispatched animation.
proc rm155_home_trace {phase place seat {detail ""}} {
	catch {
		global rm155_home_lastanim rm155_home_lastcmd
		set anim unknown;set cmd unknown;set cls invalid;set pack unknown;set built unknown;set boxed unknown;set dummy unknown;set dest unknown;set occupant unknown;set flags unknown
		if {[info exists rm155_home_lastanim]} {set anim $rm155_home_lastanim}
		if {[info exists rm155_home_lastcmd]} {set cmd $rm155_home_lastcmd}
		if {$place>0 && [obj_valid $place]} {
			catch {set cls [get_objclass $place]}
			catch {set pack [get_prod_pack $place]}
			catch {set built [get_buildupstate $place]}
			catch {set boxed [get_boxed $place]}
			catch {set occupant [prod_guest guestget $place $seat]}
			catch {set dummy [prod_guest getlink $place $seat];set dest [vector_add [get_pos $place] [get_linkpos $place $dummy]]}
			catch {if {[check_method $cls rm155_home_animstate]} {set flags [call_method $place rm155_home_animstate]}}
		}
		rm122d_log RM155_HOME_TRACE "phase=$phase ref=$place class=$cls seat=$seat dummy=$dummy pos=[list [get_pos this]] dest=[list $dest] pack=$pack built=$built boxed=$boxed occupant=$occupant flags=$flags anim=[list $anim] cmd=[list $cmd] walk=[get_walkresult this] tasks=[tasklist_cnt this] detail=[list $detail]"
	}
}
proc rm154_home_owned {place seat} {
$end

$start
$replace
	catch {rm122d_log RM154_HOME_ABORT "reason=[list $reason] ref=$sparetime_current_place_ref seat=$sparetime_seat actions=$spt_home_counter walk=[get_walkresult this] tasks=[tasklist_cnt this]"}
$with
	catch {rm155_home_trace abort $sparetime_current_place_ref $sparetime_seat $reason}
	catch {rm122d_log RM154_HOME_ABORT "reason=[list $reason] ref=$sparetime_current_place_ref seat=$sparetime_seat actions=$spt_home_counter walk=[get_walkresult this] tasks=[tasklist_cnt this]"}
$end

$start
$replace
proc rm154_home_action {place seat cmd} {
	global sparetime_fun_mode
	if {$sparetime_fun_mode!="home"} {return 0}
	if {![rm154_home_owned $place $seat]} {rm154_home_abort lost_seat;return 0}
	if {[catch {set result [uplevel #0 $cmd]} err]} {
$with
proc rm154_home_action {place seat cmd} {
	global sparetime_fun_mode rm155_home_lastanim rm155_home_lastcmd
	if {$sparetime_fun_mode!="home"} {return 0}
	if {![rm154_home_owned $place $seat]} {catch {rm155_home_trace blocked_command $place $seat $cmd};rm154_home_abort lost_seat;return 0}
	set rm155_home_lastcmd $cmd
	catch {if {[regexp {(?:play_anim|sparetime_home_relief) +([^ ;]+)} $cmd unused anim]} {set rm155_home_lastanim $anim}}
	if {[lindex $cmd 0]=="walk_dummy"} {catch {rm155_home_trace walk_start $place $seat $cmd}}
	if {[catch {set result [uplevel #0 $cmd]} err]} {
$end

$start
$replace
	if {[lindex $cmd 0]=="walk_dummy" && !$result} {rm154_home_abort walk_start_failed;return 0}
$with
	if {[string first "set_animstate" $cmd]>=0} {catch {rm155_home_trace animstate_command $place $seat $cmd}}
	if {[lindex $cmd 0]=="walk_dummy" && !$result} {rm154_home_abort walk_start_failed;return 0}
$end

$start
$replace
	set spt_home_counter 0
	set sparetime_fun_mode "home"
	if {[catch {
$with
	set spt_home_counter 0
	global rm155_home_lastanim rm155_home_lastcmd
	set rm155_home_lastanim none;set rm155_home_lastcmd none
	set sparetime_fun_mode "home"
	if {[catch {
$end

$start
$replace
	if {!$count} {rm154_home_abort empty_action_list;return}
	catch {rm122d_log RM154_HOME_SEQUENCE
$with
	if {!$count} {rm154_home_abort empty_action_list;return}
	catch {rm155_home_trace sequence_start $place $seat}
	catch {rm122d_log RM154_HOME_SEQUENCE
$end

$start
$replace
	if {$newseat==-1} {sparetime_home_end;return}
	if {![rm154_home_claim $place $newseat]}
$with
	if {$newseat==-1} {sparetime_home_end;return}
	catch {rm155_home_trace seat_change $place $newseat "old=$oldseat"}
	if {![rm154_home_claim $place $newseat]}
$end

$start
$replace
proc rm155_home_trace {phase place seat {detail ""}} {
$with
proc rm155_pack_trace {phase place} {
	catch {
		if {!$place || ![obj_valid $place]} {return}
		set cls [get_objclass $place]
		if {[lsearch -exact {Mittelalterwohnzimmer Industriewohnzimmer Luxuswohnzimmer} $cls]<0} {return}
		set pack unknown;set built unknown;set boxed unknown;set step unknown;set flags unknown;set lock unknown;set dest unknown;set guests {}
		catch {set pack [get_prod_pack $place]};catch {set built [get_buildupstate $place]};catch {set boxed [get_boxed $place]}
		catch {set step [call_method $place get_buildupstep]};catch {set flags [call_method $place rm155_home_animstate]};catch {set lock [get_lock $place]}
		catch {set dest [vector_add [get_pos $place] [get_linkpos $place 0]]}
		set n 8;if {$cls=="Mittelalterwohnzimmer"} {set n 6}
		for {set i 0} {$i<$n} {incr i} {set guest unknown;catch {set guest [prod_guest guestget $place $i]};lappend guests $guest}
		rm122d_log RM155_HOME_PACK "phase=$phase ref=$place class=$cls pack=$pack built=$built boxed=$boxed step=$step flags=$flags lock=$lock guests=[list $guests] pos=[list [get_pos this]] dest=[list $dest] walk=[get_walkresult this] tasks=[tasklist_cnt this]"
	}
}
proc rm155_home_trace {phase place seat {detail ""}} {
$end

$start
$replace
proc rm154_home_owned {place seat} {
	global sparetime_current_place_ref sparetime_seat
	if {[catch {
		set ok [expr {$place>0 && [obj_valid $place] && [get_buildupstate $place] && ![get_prod_pack $place] && $seat>=0 && $sparetime_current_place_ref==$place && $sparetime_seat==$seat && [prod_guest guestget $place $seat]==[get_ref this]}]
	}]} {return 0}
	return $ok
}
$with
# RM156: ownership is independent of build/pack status.
proc rm154_home_owned {place seat} {
	global sparetime_current_place_ref sparetime_seat
	if {[catch {
		set ok [expr {$place>0 && [obj_valid $place] && $seat>=0 && $sparetime_current_place_ref==$place && $sparetime_seat==$seat && [prod_guest guestget $place $seat]==[get_ref this]}]
	}]} {return 0}
	return $ok
}
proc rm156_home_usable {place} {
	if {[catch {set ok [expr {$place>0 && [obj_valid $place] && [get_buildupstate $place] && ![get_boxed $place]}]}]} {return 0}
	return $ok
}
# Fallback for a hard interruption. Never reset another guest's bit or the whole mask.
# No animation changes while a building is already partially dismantled/boxed.
proc rm156_home_cleanup {place seat reason} {
	if {![rm154_home_owned $place $seat] || ![rm156_home_usable $place] || ($seat!=0 && $seat!=1)} {return 0}
	if {[catch {set cls [get_objclass $place]}] || $cls!="Mittelalterwohnzimmer"} {return 0}
	if {[catch {
		set bit [expr {1<<$seat}]
		set before [call_method $place rm155_home_animstate]
		set changed 0
		if {$before&$bit} {
			call_method $place set_animstate $bit 0
			set after [call_method $place rm155_home_animstate]
			set changed 1
			catch {rm122d_log RM156_HOME_CLEANUP "ref=$place seat=$seat bit=$bit before=$before after=$after reason=[list $reason]"}
		}
	} err]} {
		catch {rm122d_log RM156_HOME_CLEANUP_ERROR "ref=$place seat=$seat reason=[list $reason] error=[list $err]"}
		return 0
	}
	return $changed
}
proc rm156_home_pack_end {phase} {
	global sparetime_current_place_ref sparetime_seat
	catch {rm122d_log RM156_HOME_PACK_END "ref=$sparetime_current_place_ref seat=$sparetime_seat phase=$phase"}
	# Only pending home commands are discarded here; the active sequence has finished
	# or has not started yet. Normal end preserves the existing credit rules.
	tasklist_clear this
	sparetime_home_end
}
$end

$start
$replace
set free [expr {$place>0 && [obj_valid $place] && [get_buildupstate $place] && ![get_prod_pack $place] && $seat>=0 && [prod_guest guestget $place $seat]==0}]
$with
set free [expr {[rm156_home_usable $place] && ![get_prod_pack $place] && $seat>=0 && [prod_guest guestget $place $seat]==0}]
$end

$start
$replace
if {[prod_guest guestget $place $seat]!=0} {error seat_taken}
$with
if {![rm156_home_usable $place] || [get_prod_pack $place] || [prod_guest guestget $place $seat]!=0} {error seat_taken_or_unavailable}
$end

$start
$replace
if {![rm154_home_owned $place $seat]} {error ownership}
$with
if {![rm154_home_owned $place $seat] || ![rm156_home_usable $place] || [get_prod_pack $place]} {error ownership_or_unavailable}
$end

$start
$replace
global sparetime_fun_mode rm155_home_lastanim rm155_home_lastcmd
	if {$sparetime_fun_mode!="home"} {return 0}
	if {![rm154_home_owned $place $seat]} {catch {rm155_home_trace blocked_command $place $seat $cmd};rm154_home_abort lost_seat;return 0}
	set rm155_home_lastcmd $cmd
$with
global sparetime_fun_mode rm155_home_lastanim rm155_home_lastcmd rm156_home_draining
	if {$sparetime_fun_mode!="home"} {return 0}
	if {![rm154_home_owned $place $seat]} {catch {rm155_home_trace blocked_command $place $seat $cmd};rm154_home_abort lost_seat;return 0}
	if {![rm156_home_usable $place]} {rm154_home_abort building_unusable;return 0}
	if {[get_prod_pack $place]} {
		if {[lindex $cmd 0]=="walk_dummy"} {rm156_home_pack_end before_walk;return 0}
		if {![info exists rm156_home_draining] || !$rm156_home_draining} {
			set rm156_home_draining 1
			catch {rm122d_log RM156_HOME_DRAIN "ref=$place seat=$seat cmd=[list $cmd]"}
		}
	} else {set rm156_home_draining 0}
	set rm155_home_lastcmd $cmd
$end

$start
$replace
global rm155_home_lastanim rm155_home_lastcmd
	set rm155_home_lastanim none;set rm155_home_lastcmd none
$with
global rm155_home_lastanim rm155_home_lastcmd rm156_home_draining
	set rm155_home_lastanim none;set rm155_home_lastcmd none;set rm156_home_draining 0
$end

$start
$replace
if {![rm154_home_owned $place $seat]} {rm154_home_abort invalid_place_or_seat;return}
	if {$spt_home_counter==0}
$with
if {![rm154_home_owned $place $seat]} {rm154_home_abort lost_seat;return}
	if {![rm156_home_usable $place]} {rm154_home_abort building_unusable;return}
	if {[get_prod_pack $place]} {rm156_home_pack_end before_sequence;return}
	if {$spt_home_counter==0}
$end

$start
$replace
if {$spt_home_counter>5} {sparetime_home_end;return}
	set place $sparetime_current_place_ref
	set oldseat $sparetime_seat
	if {![rm154_home_owned $place $oldseat]} {rm154_home_abort lost_seat_before_change;return}
$with
set place $sparetime_current_place_ref
	set oldseat $sparetime_seat
	if {![rm154_home_owned $place $oldseat]} {rm154_home_abort lost_seat_before_change;return}
	if {![rm156_home_usable $place]} {rm154_home_abort building_unusable;return}
	if {[get_prod_pack $place]} {rm156_home_pack_end sequence_finished;return}
	if {$spt_home_counter>5} {sparetime_home_end;return}
$end

$start
$replace
proc sparetime_take_seat {place {meth 0} {gst 0}} {
$with
# RM157: on abrupt engine exit release sports script ownership before native guestremove.
proc rm157_sport_cleanup {place reason} {
	if {!$place || ![obj_valid $place]} {return}
	set kind [get_objclass $place]
	if {$kind!="Fitnessstudio" && $kind!="Bowlingbahn"} {return}
	set reply [call_method $place rm157_sport_release [get_ref this]]
	# The normal sparetime_place_end has already processed credit; on an abrupt
	# exit do not grant additional credit or queue a new animation.
	if {[llength $reply]} {catch {rm122d_log RM157_SPORT_CLEANUP "ref=$place kind=$kind reason=$reason reply=[list $reply]"}}
}
proc rm157_bow_take_seat {place target} {
	global sparetime_current_place_ref sparetime_current_place sparetime_seat sparetime_reservation rm141_ug_link sparetime_fun_mode
	if {$sparetime_fun_mode!="place" || $sparetime_current_place_ref!=$place || ![obj_valid $place] || ![get_buildupstate $place] || [get_prod_pack $place]} {return}
	if {![call_method $place rm157_bow_transfer [get_ref this] $target]} {
		catch {rm122d_log RM157_BOWL_TRANSFER_RETRY "ref=$place target=$target seat=$sparetime_seat"}
		wait_time 1
		return
	}
	set sparetime_seat $target
	set sparetime_reservation 0
	set rm141_ug_link $target
	catch {rm122d_log RM157_BOWL_TRANSFER_OK "ref=$place target=$target"}
	walk_dummy $place [prod_guest getlink $place $target]
}
proc sparetime_take_seat {place {meth 0} {gst 0}} {
	if {[obj_valid $place] && [get_objclass $place]=="Bowlingbahn"} {rm157_bow_take_seat $place $meth;return}
$end

$start
$replace
proc rm153_reset {} {
$with
# RM182: only terminal engine path failures; no success/quality credit.
proc rm182_log {event detail} {
    catch {
        set line [list RM10L event $event t [gettime] gnome [get_ref this] name [get_objname this] detail $detail]
        foreach path {RevisedMorale_1.0_DIAG.txt} {
            if {![catch {set fd [open $path a]; puts $fd $line; close $fd}]} {break}
        }
    }
}
proc rm182_init {} {
    global rm182_paths rm182_pending
    if {![info exists rm182_paths]} {set rm182_paths {}}
    if {![info exists rm182_pending]} {set rm182_pending 0}
}
proc rm182_record {kind} {
    global rm182_paths
    rm182_init
    set i [lsearch -glob $rm182_paths "$kind *"]
    if {$i<0} {return [list $kind 0 -1 0]}
    return [lindex $rm182_paths $i]
}
proc rm182_set {kind count last until} {
    global rm182_paths
    rm182_init
    set i [lsearch -glob $rm182_paths "$kind *"]
    set row [list $kind $count $last $until]
    if {$i<0} {lappend rm182_paths $row} else {set rm182_paths [lreplace $rm182_paths $i $i $row]}
}
proc rm182_blocked {kind} {
    set row [rm182_record $kind]
    set now [gettime]
    set until [lindex $row 3]
    if {$until>0} {
        if {$now<$until && $now>=[lindex $row 2]} {return 1}
        rm182_set $kind 0 -1 0
        rm182_log RETRY_ALLOWED [list kind $kind]
    }
    return 0
}
proc rm182_recovery_active {} {
    foreach kind {place bath home} {if {[rm182_blocked $kind]} {return 1}}
    return 0
}
proc rm182_success {kind} {
    set row [rm182_record $kind]
    if {[lindex $row 1]>0} {
        rm182_set $kind 0 -1 0
        rm182_log SUCCESS_RESET [list kind $kind previous [lindex $row 1]]
    }
}
proc rm182_failure {kind ref result} {
    global rm182_pending
    if {[rm182_blocked $kind]} {return}
    set row [rm182_record $kind]
    set now [gettime]
    set count [lindex $row 1]
    set last [lindex $row 2]
    if {$now<$last || $now-$last>300.0} {set count 0}
    incr count
    set until 0
    if {$count>=3} {set until [expr {$now+120.0}];set rm182_pending 1}
    rm182_set $kind $count $now $until
    rm182_log PATH_FAIL [list kind $kind ref $ref result $result count $count until $until]
    if {$until>0} {rm182_log RECOVERY_OPEN [list kind $kind ref $ref until $until]}
}
proc rm182_walk_fail {} {
    global current_plan current_occupation sparetime_fun_mode sparetime_current_place_ref rm157_bath_inbound_ref rm150_wait_bath
    if {$current_plan!="sparetime" || [state_get this]!="sparetime_dispatch"} {return}
    set result [get_walkresult this]
    if {$result==4 || $result==2} {return}
    set ref $sparetime_current_place_ref
    set kind ""
    if {$current_occupation=="bth"} {
        set kind bath
        if {!$ref && [info exists rm157_bath_inbound_ref]} {set ref $rm157_bath_inbound_ref}
        if {!$ref && [info exists rm150_wait_bath]} {set ref $rm150_wait_bath}
    } elseif {$current_occupation=="fun" && [lsearch -exact {place home} $sparetime_fun_mode]>=0} {
        set kind $sparetime_fun_mode
    }
    if {$kind=="" || !$ref || ![obj_valid $ref]} {return}
    rm182_failure $kind $ref $result
}
proc rm182_dispatch {} {
    global rm182_pending sparetime_goal sparetime_mingoal sparetime_goal_reached spt_fun_ignore current_occupation
    rm182_init
    if {!$rm182_pending} {return}
    set rm182_pending 0
    if {![rm182_recovery_active]} {return}
    # Cancel the failed leisure objective, not a valid meal or sleep objective.
    if {[lsearch -exact {fun bth idle} $current_occupation]>=0} {
        set sparetime_goal ""
        set sparetime_mingoal ""
        set sparetime_goal_reached 2
        set spt_fun_ignore 1
        rm182_log NEEDS_REOPEN [list occupation $current_occupation]
    }
}

proc rm153_reset {} {
$end

$start
$replace
if {[rm153_waived $stage]} {return 1}
$with
if {[rm153_waived $stage]} {return 1}
	if {[lsearch -exact {bath home} $stage]>=0 && [rm182_blocked $stage]} {return 1}
$end

$start
$replace
set oldmode $sparetime_fun_mode
	# Only pending, ready stages compete;
$with
set oldmode $sparetime_fun_mode
    # An inaccessible venue must not prevent another real conversation.
    if {[rm182_recovery_active]} {
        set match [sparetime_talk_find 10]
        if {$match==""} {set match [sparetime_talk_find 30]}
        if {$match!=""} {
            set gnome [lindex $match 0]
            set spt_fun_ignore 0
            rm182_log RECOVERY_TALK [list partner $gnome]
            sparetime_talk_start $gnome 1
            call_method $gnome start_talk $myref
            set willing_to_reprod 0
            if {$oldmode!=$sparetime_fun_mode} {return 1} {return 0}
        }
    }
	# Only pending, ready stages compete;
$end

$start
$replace
proc sparetime_place_find {} {
$with
proc sparetime_place_find {} {
	if {[rm182_blocked place]} {return ""}
$end

$start
$replace
proc sparetime_home_find {} {
$with
proc sparetime_home_find {} {
	if {[rm182_blocked home]} {return ""}
$end

$start
$replace
if {[rm153_ug_ready] && ($spt_place_desire
$with
if {![rm182_blocked place] && [rm153_ug_ready] && ($spt_place_desire
$end

$start
$replace
if {[rm153_ug_ready] && ![rm153_waived home]
$with
if {![rm182_blocked home] && [rm153_ug_ready] && ![rm153_waived home]
$end

$start
$replace
rm122d_log ACTIVITY_RECORDED "mode=$name"
$with
rm122d_log ACTIVITY_RECORDED "mode=$name"
	if {[lsearch -exact {place home} $name]>=0} {rm182_success $name}
$end

$start
$replace
proc rm182_dispatch {} {
$with
# RM183: capture the leisure destination before the engine changes state.
proc rm183_context {} {
    global current_plan current_occupation sparetime_fun_mode sparetime_current_place_ref rm157_bath_inbound_ref
    if {$current_plan!="sparetime" && [state_get this]!="sparetime_dispatch"} {return {}}
    set kind "";set ref $sparetime_current_place_ref
    if {$current_occupation=="bth"} {
        set kind bath
        if {!$ref && [info exists rm157_bath_inbound_ref]} {set ref $rm157_bath_inbound_ref}
    } elseif {$current_occupation=="fun" && [lsearch -exact {place home} $sparetime_fun_mode]>=0} {
        set kind $sparetime_fun_mode
    }
    if {$kind=="" || !$ref || ![obj_valid $ref]} {return {}}
    return [list $kind $ref]
}
proc rm183_begin {params finishcode} {
    global rm183_serial rm183_active
    set context [rm183_context]
    if {$context==""} {
        # RM184: Karla-specific untracked walk logging disabled.
        # if {[string compare [get_objname this] Karla]==0} {rm182_log WALK_UNTRACKED [list params $params state [state_get this] finish $finishcode]}
        return {}
    }
    set kind [lindex $context 0];set ref [lindex $context 1]
    set i [lsearch -exact $params -object]
    if {$i>=0 && [lindex $params [expr {$i+1}]]!=$ref} {return {}}
    if {![info exists rm183_serial]} {set rm183_serial 0}
    incr rm183_serial
    set rm183_active $rm183_serial
    rm182_log WALK_START [list kind $kind ref $ref class [get_objclass $ref] token $rm183_serial state [state_get this] params $params native_walkfail [expr {[string first walkfail $finishcode]>=0}]]
    return [list $rm183_serial $kind $ref]
}
proc rm183_result {token kind ref phase} {
    global rm183_active walkfail_tasks
    set result [get_walkresult this]
    set retry 0
    if {[info exists walkfail_tasks] && $walkfail_tasks!=""} {set retry 1}
    rm182_log WALK_RESULT [list kind $kind ref $ref token $token phase $phase result $result retry $retry state [state_get this]]
    if {![info exists rm183_active] || $rm183_active!=$token} {return}
    set rm183_active 0
    # An interrupted action is not necessarily a route failure (e.g. player order).
    if {$phase!="finish" || $result==4 || $result==2 || $retry} {return}
    rm182_failure $kind $ref $result
}
proc rm183_callback {cmd} {if {[catch {eval $cmd} err]} {rm183_wrap_error callback $err}}
proc rm183_wrap_error {phase detail} {catch {rm182_log HOOK_ERROR [list phase $phase error $detail]}}
proc rm183_tick {} {
    return
    global rm183_last_tick current_occupation current_wish_occupation sparetime_fun_mode sparetime_current_place_ref rm139_wait_for_ug sparetime_goal
    set now [gettime]
    if {[info exists rm183_last_tick] && $now>=$rm183_last_tick && $now-$rm183_last_tick<30} {return}
    set rm183_last_tick $now
    rm182_log DISPATCH [list occ $current_occupation wish $current_wish_occupation mode $sparetime_fun_mode ref $sparetime_current_place_ref lock $rm139_wait_for_ug goal $sparetime_goal paths [list [rm182_record place] [rm182_record bath] [rm182_record home]]]
}

proc rm182_dispatch {} {
$end

$start
$replace
proc rm182_log {event detail} {
    catch {
$with
proc rm182_log {event detail} {
    if {[catch {
$end

$start
$replace
if {![catch {set fd [open $path a]; puts $fd $line; close $fd}]} {break}
        }
    }
}
$with
if {![catch {set fd [open $path a]; puts $fd $line; close $fd}]} {set wrote 1; break}
        }
        if {![info exists wrote]} {log "RM10L cannot open leisure diagnostic"}
    } err]} {catch {log "RM10L diagnostic error: $err"}}
}
$end

$start
$replace
				set sparetime_fun_mode "place"
				set willing_to_reprod 0
$with
				set sparetime_fun_mode "place"
                catch {rm182_log UG_SELECT [list ref $place class [get_objclass $place] link $link]}
				set willing_to_reprod 0
$end

$start
$replace
global rm182_pending sparetime_goal sparetime_mingoal sparetime_goal_reached spt_fun_ignore current_occupation

$with
global rm182_pending sparetime_goal sparetime_mingoal sparetime_goal_reached spt_fun_ignore current_occupation
    global sparetime_emergency sparetime_emchange_initial sparetime_fun_mode sparetime_current_place_ref

$end

$start
$replace
set sparetime_goal_reached 2
        set spt_fun_ignore 1
$with
set sparetime_goal_reached 2
        set sparetime_emergency 0
        set sparetime_emchange_initial 0
        if {$current_occupation=="fun" && !$sparetime_current_place_ref && [lsearch -exact {place home} $sparetime_fun_mode]>=0} {set sparetime_fun_mode "none"}
        set spt_fun_ignore 1
$end

$start
$replace
proc rm182_log {event detail} {
    if {[catch {
$with
proc rm182_log {event detail} {
    # RM185: all leisure path diagnostics disabled; recovery logic unchanged.
    return
    if {[catch {
$end

$start
$replace
if {[get_buildupstate $place]&&![get_prod_pack $place]&&![call_method $place get_inactive]} {
						if {[check_method $sparetime_current_place get_next_action]} {
$with
if {[get_buildupstate $place]&&![get_prod_pack $place]&&(![call_method $place get_inactive] || [rm189_pending_kind]=="beer")} {
						if {[check_method $sparetime_current_place get_next_action]} {
$end

$start
$replace
proc sparetime_place_end {{rm132_reason other}} {
	global sparetime_current_place_ref myref sparetime_avoid_place sparetime_reservation
$with
proc sparetime_place_end {{rm132_reason other}} {
    catch {rm189_unit_abort beer}
    catch {rm189_unit_abort theater}
	global sparetime_current_place_ref myref sparetime_avoid_place sparetime_reservation
$end

$start
$replace
(![call_method $place get_inactive] || [rm189_pending_kind]=="beer")
$with
(![call_method $place get_inactive] || [rm189_pending_kind]=="beer" || [rm189_pending_kind]=="theater_cheer")
$end

$start
$replace
	catch {rm122d_log RM141_UG_PREEND "ref=$sparetime_current_place_ref
$with
    catch {rm190_visit_end $sparetime_current_place_ref $rm132_reason $rm141_venue_snapshot}
	catch {rm122d_log RM141_UG_PREEND "ref=$sparetime_current_place_ref
$end

$start
$replace
		"talk" {sparetime_talk_end}
		"place" {sparetime_place_end}
$with
		"talk" {catch {rm198_talk_context_end};sparetime_talk_end}
		"place" {sparetime_place_end}
$end

$start
$replace
proc sparetime_place_end {{rm132_reason other}} {
$with
# RM198: protect at most the first two actual dance batches, not approach/waiting.
proc rm198_disco_visit_start {ref} {
    global rm198_disco_visit rm198_disco_batch rm198_disco_released
    if {[get_owner this]!=[get_local_player] || [get_objclass $ref]!="Disco"} {return}
    if {[info exists rm198_disco_visit] && [llength $rm198_disco_visit]==4} {rm198_disco_forget replaced}
    set rm198_disco_visit [list $ref [gettime] [get_attrib this atr_Mood] 0]
    set rm198_disco_batch {};set rm198_disco_released 0
    rm198_trace RM10D DISCO_VISIT_BEGIN [list ref $ref visit [lindex $rm198_disco_visit 1]]
}
proc rm198_disco_count {ref} {
    global rm198_disco_visit
    if {![info exists rm198_disco_visit] || [llength $rm198_disco_visit]!=4 || [lindex $rm198_disco_visit 0]!=$ref} {return -1}
    return [lindex $rm198_disco_visit 3]
}
proc rm198_disco_plan {ref cmds} {
    global rm198_disco_batch rm198_disco_visit
    if {[rm198_disco_count $ref]<0} {rm198_disco_visit_start $ref}
    if {[rm198_disco_count $ref]<0} {return}
    set expected 0
    foreach cmd $cmds {if {[string match "*sparetime_place_relief discoc *" $cmd]} {incr expected}}
    if {[info exists rm198_disco_batch] && [llength $rm198_disco_batch]==6} {rm198_disco_abort_batch next_action}
    if {!$expected} {return}
    set rm198_disco_batch [list $ref [gettime] $expected 0 0 [get_attrib this atr_Mood]]
}
proc rm198_disco_anim_start {anim} {
    global rm198_disco_batch rm198_disco_visit rm198_disco_released current_occupation sparetime_fun_mode sparetime_current_place_ref
    if {$anim!="discoc" || $current_occupation!="fun" || $sparetime_fun_mode!="place" || ![info exists rm198_disco_batch] || [llength $rm198_disco_batch]!=6} {return {}}
    foreach {ref batch expected issued done mood} $rm198_disco_batch break
    if {$ref!=$sparetime_current_place_ref || [rm198_disco_count $ref]<0 || $issued!=$done || $issued>=$expected} {return {}}
    incr issued
    set rm198_disco_batch [lreplace $rm198_disco_batch 3 3 $issued]
    if {$issued==1} {rm198_trace RM10D DISCO_DANCE_BEGIN [list ref $ref visit [lindex $rm198_disco_visit 1] batch $batch expected $expected completed_cycles [rm198_disco_count $ref] mood_before $mood]}
    if {$issued==1 && [rm198_disco_count $ref]==0 && !$rm198_disco_released} {rm198_trace RM10D DISCO_MIN_BEGIN [list ref $ref batch $batch target_cycles 2]}
    return [list $ref [lindex $rm198_disco_visit 1] $batch $issued]
}
proc rm198_disco_anim_done {token} {
    global rm198_disco_batch rm198_disco_visit rm198_disco_released sparetime_current_place_ref sparetime_fun_mode current_occupation
    if {![info exists rm198_disco_batch] || [llength $rm198_disco_batch]!=6 || [llength $token]!=4} {return}
    foreach {ref batch expected issued done mood} $rm198_disco_batch break
    if {$ref!=$sparetime_current_place_ref || $sparetime_fun_mode!="place" || $current_occupation!="fun" || [rm198_disco_count $ref]<0} {return}
    if {$token!=[list $ref [lindex $rm198_disco_visit 1] $batch $issued] || $issued!=$done+1} {return}
    incr done
    set rm198_disco_batch [lreplace $rm198_disco_batch 4 4 $done]
    if {$done==$expected} {
        set count [expr {[rm198_disco_count $ref]+1}]
        set rm198_disco_visit [lreplace $rm198_disco_visit 3 3 $count]
        rm198_trace RM10D DISCO_DANCE_END [list ref $ref visit [lindex $rm198_disco_visit 1] batch $batch expected $expected completed $done completed_cycles $count mood_before $mood mood_delta [expr {[get_attrib this atr_Mood]-$mood}]]
        set rm198_disco_batch {}
        if {$count==2 && !$rm198_disco_released} {
            set rm198_disco_released 1
            rm198_trace RM10D DISCO_MIN_RELEASE [list ref $ref completed_cycles $count reason reached]
        }
    }
}
proc rm198_disco_abort_batch {reason} {
    global rm198_disco_batch
    if {![info exists rm198_disco_batch] || [llength $rm198_disco_batch]!=6} {return}
    foreach {ref batch expected issued done mood} $rm198_disco_batch break
    rm198_trace RM10D DISCO_DANCE_INTERRUPTED [list ref $ref batch $batch expected $expected issued $issued completed $done reason $reason]
    set rm198_disco_batch {}
}
proc rm198_disco_min_tracked {} {
    global rm198_disco_visit rm198_disco_batch rm198_disco_released current_occupation sparetime_fun_mode sparetime_current_place_ref
    if {[get_owner this]!=[get_local_player] || $current_occupation!="fun" || $sparetime_fun_mode!="place" || ![info exists rm198_disco_visit] || [llength $rm198_disco_visit]!=4 || $rm198_disco_released} {return 0}
    set ref $sparetime_current_place_ref
    set n [rm198_disco_count $ref]
    if {$n<0 || $n>=2} {return 0}
    if {$n==0 && (![info exists rm198_disco_batch] || [llength $rm198_disco_batch]!=6 || [lindex $rm198_disco_batch 3]==0)} {return 0}
    return 1
}
proc rm198_disco_min_active {} {
    global sparetime_current_place_ref
    if {![rm198_disco_min_tracked]} {return 0}
    set ref $sparetime_current_place_ref
    set active 0
    catch {
        if {$ref && [obj_valid $ref] && [get_objclass $ref]=="Disco" && [get_buildupstate $ref] && ![get_prod_pack $ref] && ![call_method $ref get_inactive]} {
            set active [call_method $ref rm198_disco_active [get_ref this]]
        }
    }
    return $active
}
proc rm198_disco_emergency {} {
    set food [get_attrib this atr_Nutrition];set health [get_attrib this atr_Hitpoints]
    if {$food<=0.0 || ($food<=0.05 && $health<=0.25) || ($food<0.20 && [sparetime_eat_check])} {return critical_food}
    if {$health<0.97 && [sparetime_ill_check]} {return illness}
    return {}
}
proc rm198_disco_preempt {} {
    global rm198_disco_released rm198_disco_visit current_occupation sparetime_fun_mode sparetime_current_place_ref
    if {![rm198_disco_min_active]} {return}
    set reason {}
    if {[get_remaining_sparetime this]<=0.0} {set reason leisure_end} else {set reason [rm198_disco_emergency]}
    if {$reason==""} {return}
    set rm198_disco_released 1
    rm198_trace RM10D DISCO_MIN_RELEASE [list ref $sparetime_current_place_ref completed_cycles [rm198_disco_count $sparetime_current_place_ref] reason $reason]
    rm198_disco_abort_batch $reason
    # Only clear the queued remainder of this protected dance; native dispatch
    # makes the emergency/shift-end decision. No forced food or sleep task.
    tasklist_clear this
}
proc rm198_disco_continue {} {
    global at_Hi at_Nu at_Al at_Mo
    if {![rm198_disco_min_active] || [get_remaining_sparetime this]<=0.0 || [rm198_disco_emergency]!=""} {return 0}
    set at_Hi [get_attrib this atr_Hitpoints];set at_Nu [get_attrib this atr_Nutrition];set at_Al [get_attrib this atr_Alertness];set at_Mo [get_attrib this atr_Mood]
    prod_gnome_state this sparetime
    sparetime_fun_loop
    return 1
}
proc rm198_disco_exit {ref reason snapshot} {
    global rm198_disco_visit current_occupation current_wish_occupation
    if {[rm198_disco_count $ref]<0} {return}
    if {$reason=="other"} {
        if {[get_remaining_sparetime this]<=0.0} {set reason leisure_end} elseif {$current_occupation!=$current_wish_occupation} {set reason [list occupation_change $current_wish_occupation]} else {set reason native_or_other}
    }
    rm198_disco_abort_batch $reason
    foreach {r start mood completed} $rm198_disco_visit break
    rm198_trace RM10D DISCO_EXIT [list ref $ref visit $start elapsed [expr {[gettime]-$start}] completed_cycles $completed reason $reason venue $snapshot mood_before $mood mood_delta [expr {[get_attrib this atr_Mood]-$mood}]]
}
proc rm198_disco_forget {reason} {
    global rm198_disco_visit rm198_disco_batch rm198_disco_released
    if {[info exists rm198_disco_visit] && [llength $rm198_disco_visit]==4} {rm198_disco_exit [lindex $rm198_disco_visit 0] $reason unavailable}
    set rm198_disco_visit {};set rm198_disco_batch {};set rm198_disco_released 0
}
proc sparetime_place_end {{rm132_reason other}} {
$end

$start
$replace
				set sparetime_fun_mode "place"
                catch {rm182_log UG_SELECT
$with
				set sparetime_fun_mode "place"
                catch {if {[get_objclass $place]=="Disco"} {rm198_disco_visit_start $place}}
                catch {rm182_log UG_SELECT
$end

$start
$replace
							set first 1
							foreach cmd $rm146_cmds {
$with
                            catch {if {$sparetime_current_place=="Disco"} {rm198_disco_plan $place $rm146_cmds}}
							set first 1
							foreach cmd $rm146_cmds {
$end

$start
$replace
    catch {rm190_visit_end $sparetime_current_place_ref $rm132_reason $rm141_venue_snapshot}
$with
    catch {rm190_visit_end $sparetime_current_place_ref $rm132_reason $rm141_venue_snapshot}
    catch {if {$sparetime_current_place=="Disco"} {rm198_disco_exit $sparetime_current_place_ref $rm132_reason $rm141_venue_snapshot}}
$end

$start
$replace
		# credited tracks the real history update, reported tracks the venue callback.
$with
		# credited tracks the real history update, reported tracks the venue callback.
        catch {if {$sparetime_current_place=="Disco"} {rm198_trace RM10D DISCO_EXIT_CREDIT [list ref $sparetime_current_place_ref completed_cycles [rm198_disco_count $sparetime_current_place_ref] reported $rm132_reported credited [expr {$spt_last_place!=$rm132_last}]];global rm198_disco_visit rm198_disco_batch;set rm198_disco_visit {};set rm198_disco_batch {}}}
$end

$start
$replace
target_cycles 2]}
$with
target_cycles 4]}
$end

$start
$replace
if {$count==2 && !$rm198_disco_released} {
$with
if {$count==4 && !$rm198_disco_released} {
$end

$start
$replace
if {$n<0 || $n>=2} {return 0}
$with
if {$n<0 || $n>=4} {return 0}
$end

$start
$replace
    set reason {}
    if {[get_remaining_sparetime this]<=0.0} {set reason leisure_end} else {set reason [rm198_disco_emergency]}
$with
    # RM199: finish the four-cycle minimum even at shift end, unless emergency.
    set reason [rm198_disco_emergency]
$end

$start
$replace
if {![rm198_disco_min_active] || [get_remaining_sparetime this]<=0.0 || [rm198_disco_emergency]!=""} {return 0}
$with
if {![rm198_disco_min_active] || [rm198_disco_emergency]!=""} {return 0}
$end

$start
$replace
    rm198_disco_abort_batch $reason
    # Only clear the queued remainder of this protected dance; native dispatch
    # makes the emergency/shift-end decision. No forced food or sleep task.
    tasklist_clear this
$with
    rm198_disco_abort_batch $reason
    tasklist_clear this
    sparetime_place_end $reason
$end

$start
$replace
proc rm182_log {event detail} {
$with
proc rm182_log {event detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
    if {[catch {expr {0}} rm_diag_on] || !$rm_diag_on} {return}
$with
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_diag_on] || !$rm_diag_on} {return}
$end
