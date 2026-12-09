$start
$replace
// leert das gesamte Inventory

proc beamto_world_all {} {
	foreach item [inv_list this] {
		// zusätzliches inv_find_obj, weil beamto_world u.U. mehrere Items ablegt (bei Kiepen mit Inhalt z.B.)
		if {[inv_find_obj this $item] >= 0} {
$with
// leert das gesamte Inventory

proc beamto_world_all {} {
	set dropped 0
	foreach item [inv_list this] {
		if {[get_objtype $item] == "material"} {
			incr dropped
			beamto_world $item [get_roty this]
		}
	}
	if {$dropped} return
	foreach item [inv_list this] {
		// zusätzliches inv_find_obj, weil beamto_world u.U. mehrere Items ablegt (bei Kiepen mit Inhalt z.B.)
		if {[inv_find_obj this $item] >= 0} {
$end
$start
$replace
	} else {
		// putdown an bestimmter Position

		tasklist_add this "set_objworkicons this arrow_down [get_objclass $item]; walk_near_item \{$pos\} 0.7"
		tasklist_add this "rotate_towards \{$pos\}"
		tasklist_add this "play_anim benda"
		tasklist_add this "beam_from_inv_to_pos \{$item\} \{$pos\}"
$with
	} else {
		// putdown an bestimmter Position

		tasklist_add this "set_objworkicons this arrow_down [get_objclass $item]; walk_near_item \{$pos\} 0.7 0.1 auto 1.25"
		tasklist_add this "rotate_towards \{$pos\}"
		tasklist_add this "play_anim benda"
		tasklist_add this "beam_from_inv_to_pos \{$item\} \{$pos\}"
$end
$start
$replace
		tasklist_addfront this "beam_from_inv_to_pos \{$item\} \{$pos\}"
		tasklist_addfront this "play_anim benda"
		tasklist_addfront this "rotate_towards \{$pos\}"
		tasklist_addfront this "set_objworkicons this arrow_down [get_objclass $item]; walk_near_item \{$pos\} 0.7"
	}

	return true
$with
		tasklist_addfront this "beam_from_inv_to_pos \{$item\} \{$pos\}"
		tasklist_addfront this "play_anim benda"
		tasklist_addfront this "rotate_towards \{$pos\}"
		tasklist_addfront this "set_objworkicons this arrow_down [get_objclass $item]; walk_near_item \{$pos\} 0.7 0.1 auto 1.25"
	}

	return true
$end
$start
$replace
//		}
//	}
	lock_item $item
	stop_prod
	set bstep [call_method $item get_buildupstep]
	//log "PACK: bstep = $bstep"
	if { $bstep } {
$with
//		}
//	}
	lock_item $item
	if {![get_disable_old_autoprod]} stop_prod
	set bstep [call_method $item get_buildupstep]
	//log "PACK: bstep = $bstep"
	if { $bstep } {
$end
$start
$replace
	}

	lock_item $item
	stop_prod
	tasklist_add this "walk_outoftransit"
	tasklist_add this "rotate_toback"
	tasklist_add this "play_anim [putdown_anim]"
$with
	}

	lock_item $item
	if {![get_disable_old_autoprod]} stop_prod else {set_prod_unpack $item 0}
	tasklist_add this "walk_outoftransit"
	tasklist_add this "rotate_toback"
	tasklist_add this "play_anim [putdown_anim]"
$end

$start
$replace
proc pack {item} {
	global current_worklist
$with
proc pack {item} {
	global current_worklist
	catch {rm155_pack_trace pack_enter $item}
$end

$start
$replace
proc kill_item {item} {
$with
# RM104: diagnostic helpers only; no game object or reservation is changed.
proc rm104_basket {item} {
    if {![obj_valid $item]} {return 0}
    return [expr {[lsearch -exact {Holzkiepe Grosse_Holzkiepe Holzkiepe_ Grosse_Holzkiepe_ Schubkarren Hamsterkarren} [get_objclass $item]]>=0}]
}
proc rm104_item_fields {item} {
    set fields [list ref $item valid [obj_valid $item]]
    if {![obj_valid $item]} {return $fields}
    foreach {key cmd} {class get_objclass name get_objname type get_objtype owner get_owner pos get_pos locked get_lock contained is_contained instore get_instore storable get_storable alloclock get_prodalloclock visibility get_visibility selectable get_selectable physic get_physic boxed get_boxed contents inv_list} {
        set value ?
        catch {set value [$cmd $item]}
        lappend fields $key $value
    }
    set wet ?
    catch {set wet [isunderwater [get_pos $item]]}
    set terrain ?
    catch {set terrain [get_hmap [get_posx $item] [get_posy $item]]}
    lappend fields underwater $wet terrain $terrain
    return $fields
}
proc rm104_emit {event detail} {
    if {[catch {set line [list RM10P t [gettime] actor [get_ref this] class [get_objclass this] name [get_objname this] owner [get_owner this] event $event detail $detail]}]} {return}
    foreach path {RevisedMorale_1.0_DIAG.txt} {
        if {![catch {set fd [open $path a]}]} {
            set failed [catch {puts $fd $line}]
            catch {close $fd}
            if {!$failed} {return}
        }
    }
}
proc rm104_worker_trace {event item {detail {}} {all 0}} {
    # RM184: retain unresolved storage-path failures, not routine pickup/death traces.
    if {[lsearch -exact {STORE_PRECHECK_FAILED PATH_GEOMETRY STORE_GROUND_DISPATCH STORE_GROUND_ENTER STORE_GROUND_LEGACY STORE_GROUND_TARGET STORE_GROUND_ARRIVAL STORE_GROUND_FAILED STORE_GROUND_PICKUP STORE_GROUND_DEPOSIT} $event]<0} {return}
    global current_workplace current_worktask current_lock_obj
    if {!$all && ![rm104_basket $item]} {
        if {![obj_valid $item] || [string compare [get_objclass $item] "Schatzbuch"] != 0} {return}
    }
    set fields [list item [rm104_item_fields $item] detail $detail]
    foreach var {current_workplace current_worktask current_lock_obj} {
        set value ?
        catch {set value [set $var]}
        lappend fields $var $value
    }
    foreach {key cmd} {pos {get_pos this} wall {get_gnomeposition this} walk {get_walkresult this} state {state_get this} inventory {inv_list this} tasks {tasklist_list this}} {
        set value ?
        catch {set value [eval $cmd]}
        lappend fields $key $value
    }
    foreach {key cmd} {distance {vector_dist3d [get_pos this] [get_pos $item]} in_inventory {inv_find_obj this $item} inv_check {inv_check this $item}} {
        set value ?
        catch {set value [eval $cmd]}
        lappend fields $key $value
    }
    rm104_emit $event $fields
}
proc rm105_geometry {item} {
    if {![obj_valid $item]} {return {invalid 1}}
    set d {}
    foreach {key cmd} {itempos {get_pos $item} bottom {get_posbottom $item} fixed {vector_fix [get_posbottom $item]} actorpos {get_pos this} actor_ground {vector_fix [get_pos this]} wall {get_gnomeposition this} walk {get_walkresult this} actor_hmap {get_hmap [get_posx this] [get_posy this]} item_hmap {get_hmap [get_posx $item] [get_posy $item]}} {
        if {[catch {set v [eval $cmd]} err]} {set v [list error $err]}
        lappend d $key $v
    }
    set center [get_posbottom $item]
    set here [get_pos this]
    foreach {key opts} {normal {} no_materials {-materials false}} {
        if {[catch {set p [eval [concat [list get_place -center $center -nearpos $here -mindist 0.6 -circle 2.6 -except this] $opts]]} err]} {
            lappend d $key [list error $err]
        } else {
            set f ?
            set dist ?
            catch {set f [vector_fix $p]; set dist [vector_dist3d $f [get_pos $item]]}
            lappend d $key [list raw $p fixed $f distance $dist]
        }
    }
    return $d
}
# RM111: read-only F9 trace, restricted to actual wheelbarrows.
proc rm111_barrow {item} {
    if {![obj_valid $item]} {return 0}
    return [expr {[string compare [get_objclass $item] Schubkarren] == 0}]
}
proc rm111_f9_snapshot {event item detail} {
    return
    set fields [list item [rm104_item_fields $item] detail $detail]
    if {[obj_valid $item]} {
        foreach {key cmd} {bottom {get_posbottom $item} bbox_min {get_negbbox $item} bbox_max {get_posbbox $item} rotation {get_roty $item} hp {get_attrib $item hitpoints} in_actor {inv_find_obj this $item}} {
            set value ?
            catch {set value [eval $cmd]}
            lappend fields $key $value
        }
    }
    lappend fields actorpos [get_pos this] wall [get_gnomeposition this] inventory [inv_list this]
    rm104_emit $event $fields
}
proc rm111_f9_watch_add {item} {
    return
    global rm111_f9_watch
    if {![info exists rm111_f9_watch]} {set rm111_f9_watch {}}
    set keep {}
    foreach entry $rm111_f9_watch {if {[lindex $entry 0] != $item} {lappend keep $entry}}
    set now [gettime]
    lappend keep [list $item $now]
    set rm111_f9_watch $keep
}
proc rm111_f9_watch_tick {} {
    return
    global rm111_f9_watch
    if {![info exists rm111_f9_watch]} {return}
    if {[llength $rm111_f9_watch] == 0} {return}
    set now [gettime]
    set keep {}
    foreach entry $rm111_f9_watch {
        set item [lindex $entry 0]
        set elapsed [expr {$now - [lindex $entry 1]}]
        catch {rm111_f9_snapshot F9_DROP_FOLLOWUP $item [list elapsed $elapsed]}
        if {[obj_valid $item] && $elapsed < 15 && $elapsed >= 0 && [rm111_barrow $item]} {lappend keep $entry}
    }
    set rm111_f9_watch $keep
}
proc rm104_death_trace {event items} {
    return
    set fields {}
    foreach item $items {
        if {[obj_valid $item]} {lappend fields [rm104_item_fields $item]}
    }
    rm104_emit $event [list pos [get_pos this] wall [get_gnomeposition this] inventory [inv_list this] items $fields]
}

proc kill_item {item} {
$end

$start
$replace
proc inv_rem_all {} {
$with
proc inv_rem_all {} {
	catch {rm104_death_trace DEATH_DROP_BEGIN [inv_list this]}
$end

$start
$replace
		log "Gnome dies: dropping [get_objname $item]"
		inv_rem this $item
$with
		log "Gnome dies: dropping [get_objname $item]"
		catch {rm104_worker_trace DROP_BEFORE $item {} 1}
		inv_rem this $item
$end

$start
$replace
		from_wall $item
		set_visibility $item 1
	}
}
$with
		from_wall $item
		set_visibility $item 1
		# RM105: release only actual dropped transport equipment, not inventory, stored proxies or unrelated locks.
		# RM107: never let the additional unlock or trace abort the original death routine.
		if {[catch {
			if {[obj_valid $item] && [string compare [get_class_type [get_objclass $item]] "transport"] == 0 && ![is_contained $item] && ![get_instore $item] && [inv_find_obj this $item] < 0} {
				set rm105_oldlock [get_lock $item]
				if {$rm105_oldlock} {set_lock $item 0}
				catch {rm104_worker_trace DEATH_TRANSPORT_UNLOCK $item [list before $rm105_oldlock after [get_lock $item]] 1}
			}
		} rm107_unlock_error]} {
			catch {rm104_emit DEATH_UNLOCK_ERROR [list item $item error $rm107_unlock_error]}
		}
		catch {rm104_worker_trace DROP_AFTER $item {} 1}
	}
}
$end

$start
$replace
	inv_rem_all
	stop_prod
	gnome_failed_work this
$with
	set rm104_dropped {}
	catch {set rm104_dropped [inv_list this]}
	catch {rm104_death_trace DEATH_CLEANUP_BEGIN $rm104_dropped}
	inv_rem_all
	stop_prod
	gnome_failed_work this
	catch {rm104_death_trace DEATH_CLEANUP_DONE $rm104_dropped}
$end

$start
$replace
proc pickup {item} {
$with
proc pickup {item} {
	catch {rm104_worker_trace PICKUP_ENTER $item}
$end

$start
$replace
proc take_item {item} {
	global current_worklist
$with
proc take_item {item} {
	global current_worklist
	catch {rm104_worker_trace TAKE_ENTER $item}
$end

$start
$replace
	if {![obj_valid $item] || ![inv_check this $item]} {
		// Objekt ist ung
$with
	if {![obj_valid $item] || ![inv_check this $item]} {
		catch {rm104_worker_trace TAKE_REJECT $item invalid_or_capacity}
		// Objekt ist ung
$end

$start
$replace
		if {[lindex $mypos 2]>[lindex $itempos 2]+2||[vector_dist $mypos $itempos]>2.0} {
$with
		if {[lindex $mypos 2]>[lindex $itempos 2]+2||[vector_dist $mypos $itempos]>2.0} {
			catch {rm104_worker_trace TAKE_REJECT $item wall_distance}
$end

$start
$replace
	} elseif {[vector_dist3d $mypos $itempos] > 3.0} {
$with
	} elseif {[vector_dist3d $mypos $itempos] > 3.0} {
		catch {rm104_worker_trace TAKE_REJECT $item ground_distance}
$end

$start
$replace
	beamto_inv $item

	// CaptureTheFlag-Hack
$with
	beamto_inv $item
	catch {rm104_worker_trace TAKE_AFTER $item}

	// CaptureTheFlag-Hack
$end

$start
$replace
	set_owner $item $my_owner {change_owner_fail}
	return true
$with
	set_owner $item $my_owner {change_owner_fail}
	catch {rm104_worker_trace BEAM_INVENTORY $item}
	return true
$end

$start
$replace
		if {[inv_find_obj this $item] >= 0} {
			beamto_world $item [get_roty this]
		}
	}
}
$with
		if {[inv_find_obj this $item] >= 0} {
            set rm111_trace 0
            catch {set rm111_trace [rm111_barrow $item]}
            if {$rm111_trace} {catch {rm111_f9_snapshot F9_DROP_BEFORE $item {}}}
			beamto_world $item [get_roty this]
            if {$rm111_trace} {
                catch {rm111_f9_snapshot F9_DROP_AFTER $item {}}
                catch {rm111_f9_watch_add $item}
            }
		}
	}
}
$end

$start
$replace
	set npos [ vector_add [get_pos this] "[expr {-sin($roty)*$abst}] 0 [expr {cos($roty)*$abst}]" ]
	set errorMsg [catch {
		inv_rem this $item
	} ]
$with
	set npos [ vector_add [get_pos this] "[expr {-sin($roty)*$abst}] 0 [expr {cos($roty)*$abst}]" ]
    catch {if {[rm111_barrow $item]} {rm111_f9_snapshot BARROW_DROP_TARGET $item [list raw $npos fixed [vector_fix $npos] roty $roty offset $abst]}}
	set errorMsg [catch {
		inv_rem this $item
	} ]
    catch {if {[rm111_barrow $item]} {rm111_f9_snapshot BARROW_DROP_AFTER_INVREM $item [list invrem_catch $errorMsg]}}
$end

$start
$replace
		set_posbottom $item [vector_fix $npos]
	}

    from_wall $item

	set_visibility $item 1
	set_hoverable $item 1
$with
		set_posbottom $item [vector_fix $npos]
	}

    catch {if {[rm111_barrow $item]} {rm111_f9_snapshot BARROW_DROP_AFTER_POSITION $item [list raw $npos]}}
    from_wall $item
    catch {if {[rm111_barrow $item]} {rm111_f9_snapshot BARROW_DROP_AFTER_WALL $item {}}}

	set_visibility $item 1
	set_hoverable $item 1
    catch {if {[rm111_barrow $item]} {rm111_f9_snapshot BARROW_DROP_AFTER_VISIBILITY $item {}}}
$end

$start
$replace
proc calc_age {} {
	global birthtime is_old gnome_gender
	set gnome_age [expr {[gettime]-$birthtime}]
$with
# RM113: observational snapshot, no changes to either age value or HUD.
proc rm113_age_snapshot {} {
    # RM185: periodic age snapshot disabled.
    return
    global rm113_age_last
    set now [gettime]
    if {[info exists rm113_age_last] && $now >= $rm113_age_last && $now-$rm113_age_last<180} {return}
    set owner [get_owner this]
    if {$owner != [net localid]} {return}
    set adults [obj_query 0 -class Zwerg -owner $owner -sorting none]
    set leader 0
    foreach ref $adults {
        if {$ref>0 && [obj_valid $ref] && ($leader==0 || $ref<$leader)} {set leader $ref}
    }
    if {$leader != [get_ref this]} {return}
    set babies [obj_query 0 -class Baby -owner $owner -sorting none]
    set rows {}
    foreach ref [concat $adults $babies] {
        if {$ref<=0 || ![obj_valid $ref]} {continue}
        set engine ?
        set internal ?
        set engineage ?
        set internalage ?
        set dying ?
        catch {set engine [get_attrib $ref GnomeAge]; set engineage [expr {($now-$engine)/1800.0}]}
        if {$ref==[get_ref this]} {
            catch {set internal $::birthtime}
        } else {
            catch {set internal [ref_get $ref ::birthtime]}
        }
        catch {set internalage [expr {($now-$internal)/1800.0}]}
        catch {set dying [ref_get $ref ::is_dying]}
        lappend rows [list ref $ref class [get_objclass $ref] name [get_objname $ref] GnomeAge $engine birthtime $internal engine_days $engineage actual_days $internalage dying $dying]
    }
    set line [list RM10AGE t $now owner $owner adults_query $adults babies_query $babies rows $rows]
    foreach path {RevisedMorale_1.0_DIAG.txt} {
        if {[catch {open $path a} fd]} {continue}
        set failed [catch {puts $fd $line}]
        catch {close $fd}
        if {!$failed} {set rm113_age_last $now; break}
    }
}

# RM185: temporary, one-shot repair per local adult. Disable call next beta.
# Only repair the observed corrupt 0/1 timestamps, not valid ages or babies.
proc rm185_age_emit {event detail} {
    catch {
        set line [list RM10AGE event $event t [gettime] ref [get_ref this] name [get_objname this] detail $detail]
        set fd [open RevisedMorale_1.0_DIAG.txt a]
        set failed [catch {puts $fd $line}]
        catch {close $fd}
    }
}
proc rm185_age_repair {} {
    global rm185_age_checked birthtime is_dying
    if {[info exists rm185_age_checked] && $rm185_age_checked} {return}
    if {[get_owner this] != [net localid]} {return}
    if {[get_objclass this] != "Zwerg" || ![info exists is_dying] || $is_dying} {return}
    set now [gettime]
    set engine [get_attrib this GnomeAge]
    # A full day separates the damaged timestamps from legitimate start-of-game values.
    if {[catch {expr {$birthtime > 1800 && $birthtime <= $now && ($engine == 0 || $engine == 1)}} eligible]} {return}
    set rm185_age_checked 1
    if {!$eligible} {return}
    if {[catch {set_attrib this GnomeAge $birthtime; set after [get_attrib this GnomeAge]} err]} {
        rm185_age_emit AGE_REPAIR_ERROR [list before $engine birthtime $birthtime error $err]
        return
    }
    if {[catch {expr {abs($after-$birthtime) <= 0.1}} verified] || !$verified} {
        rm185_age_emit AGE_REPAIR_ERROR [list before $engine birthtime $birthtime after $after]
        return
    }
    rm185_age_emit AGE_REPAIRED [list before $engine birthtime $birthtime after $after]
}

proc calc_age {} {
	global birthtime is_old gnome_gender
	set gnome_age [expr {[gettime]-$birthtime}]
	# RM186: one-shot save repair completed; disabled.
	# catch {rm185_age_repair}
$end

$start
$replace
	} else {
		action this anim $anim {state_enable this}
	}
	if {[set fanim [get_classaniminfo $anim]]!=""} {
$with
	} else {
        set rm198_token {}
        catch {set rm198_token [rm198_disco_anim_start $anim]}
        if {$rm198_token!=""} {
            action this anim $anim "state_enable this;catch [list [list rm198_disco_anim_done $rm198_token]]"
        } else {
            action this anim $anim {state_enable this}
        }
	}
	if {[set fanim [get_classaniminfo $anim]]!=""} {
$end

$start
$replace
proc rm104_emit {event detail} {
$with
proc rm104_emit {event detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm104_worker_trace {event item {detail {}} {all 0}} {
$with
proc rm104_worker_trace {event item {detail {}} {all 0}} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm185_age_emit {event detail} {
$with
proc rm185_age_emit {event detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end

$start
$replace
proc rm113_age_snapshot {} {
$with
proc rm113_age_snapshot {} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end
