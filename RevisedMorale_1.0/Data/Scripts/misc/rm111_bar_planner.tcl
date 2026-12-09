# RevisedMoral beta1.11: isolated, event-driven Bar scheduling.
# Task selection, scoring, and assignment flow follow the original developer's
# autoprod_ex. Only the task-source list is restricted to Bars. The original
# native engine stays enabled for all other jobs and buildings.
# IMPORTANT: do not invoke from the Bar's 3-second evt_timer0.
proc rm111_bar_autoprod_ex {owner} {
    if {$owner != [get_local_player]} {return}

    # Original RevisedPlanner: build statistics over ALL working gnomes and
    # collect the places that are already busy, including native-engine work.
    set gnomes [obj_query 0 -type gnome -owner $owner]
    set available_gnomes {}
    set busy_places {}
    set gnomes_active 0
    set num_gnomes 0
    set num_hoverboard 0
    set num_reithamster 0
    set num_kettensaege 0
    set num_hammer 0
    set num_strahl 0
    set num_injured 0
    set max_inv 0

    foreach gnome $gnomes {
        if {![obj_valid $gnome]} {continue}
        set current_workplace [ref_get $gnome ::current_workplace]
        lappend busy_places $current_workplace
        if {([get_remaining_sparetime $gnome] > 0) && ([get_attrib $gnome atr_Hitpoints] < 0.97)} {
            incr num_injured
        }
        if {([get_remaining_sparetime $gnome] == 0) && [get_prodautoschedule $gnome]} {
            lappend preferred_workers([prod_gnome_get_preferred_workplace $gnome]) $gnome
            incr num_gnomes
            set max_inv [hmax $max_inv [inv_getsize $gnome]]
            if {[inv_find $gnome "Kettensaege"] >= 0} {incr num_kettensaege}
            if {[inv_find $gnome "Hoverboard"] >= 0} {
                incr num_hoverboard
            } elseif {[inv_find $gnome "Reithamster"] >= 0} {
                incr num_reithamster
            }
            if {[inv_find $gnome "Kristallstrahl"] >= 0} {
                incr num_strahl
            } elseif {[inv_find $gnome "Presslufthammer"] >= 0} {
                incr num_hammer
            }
            set gnome_state [state_get $gnome]
            if {($gnome_state == "work_idle") || ($gnome_state == "prodfill_dispatch") ||
                (($gnome_state == "work_dispatch") && ($current_workplace == 0))} {
                lappend available_gnomes $gnome
                if {[gethours]-[get_worktime $gnome laststart] >= 10.0/150} {
                    set gnomes_active 1
                }
            }
        }
    }
    if {$available_gnomes == ""} {return}
    if {!$gnomes_active} {return}

    # Original RevisedPlanner get_autoprod supplies both Bar work and Bier
    # transport. Only deviation: ignore Bar's autoschedule=0 here because it
    # deliberately disables *native* scheduling just for this building.
    set tasks {}
    foreach place [obj_query 0 -type {production energy protection store elevator} -owner $owner] {
        if {[get_objclass $place] != "Bar"} {continue}
        if {[lsearch $busy_places $place] >= 0} {continue}
        if {[get_boxed $place] || ![get_buildupstate $place]} {continue}
        if {![get_prod_enabled $place] || ![get_prod_schedule $place]} {continue}
        set task [call_method $place get_autoprod]
        if {$task!=""} {catch {rm112_beer_log PLAN_TASK 0 $place 0 $task}}
        if {$task!=""} {catch {rm179_beer_state PLAN_GATES $place $task}}
        if {$task == ""} {continue}
        # Original RP's entire get_autoprod can return other task types,
        # but for Bar only work/bringprod are eligible.
        set type [lindex $task 0]
        if {$type != "work" && $type != "bringprod"} {
            call_method $place autoprod_stop
            continue
        }
        if {[info exists preferred_workers($place)]} {
            set my_preferred_workers $preferred_workers($place)
        } else {
            set my_preferred_workers {}
        }
        lappend tasks [linsert $task 0 $place $my_preferred_workers]
    }

    # ORIGINAL RevisedPlanner: rate *all* available gnome-task combinations.
    # Never pre-filter candidates by 9.5s of idle time; the developer performs
    # that check inside autoprodx_do, where it belongs.
    set assignments {}
    foreach task $tasks {
        foreach gnome $available_gnomes {
            set score [call_method $gnome autoprod_rate_task $task $num_gnomes $num_kettensaege $num_hammer $num_strahl $num_reithamster $num_hoverboard $max_inv $num_injured]
            if {$score > -1e36} {
                lappend assignments [list $score $gnome $task]
            }
        }
    }
    set assignments [lsort -index 0 -real $assignments]
    for {set index [expr {[llength $assignments]-1}]} {$index >= 0} {incr index -1} {
        set assignment [lindex $assignments $index]
        set gnome [lindex $assignment 1]
        set task [lindex $assignment 2]
        set place [lindex $task 0]
        if {[info exists gnome_assigned($gnome)]} continue
        lrem assignments $index
        if {[info exists place_assigned($place)]} continue

        catch {rm112_beer_log ASSIGN_ATTEMPT $gnome $place 0 $task}
        if {![call_method $gnome autoprodx_do $task]} {
            catch {rm112_beer_log ASSIGN_FAILED $gnome $place 0 $task}
            # ORIGINAL RP: failed assignment must release Bar/Bier reservations.
            call_method $place autoprod_stop
        } else {
            catch {rm112_beer_log ASSIGN_OK $gnome $place 0 $task}
        }
        set gnome_assigned($gnome) 1
        set place_assigned($place) 1
    }
    foreach task $tasks {
        set place [lindex $task 0]
        if {![info exists place_assigned($place)]} {
            call_method $place autoprod_stop
            set place_assigned($place) 1
        }
    }
}

# RM112 observational logging only. All callers catch errors.
proc rm112_beer_log {event actor bar item detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
    # RM185: all beer diagnostics disabled; planner unchanged.
    return
    set fields [list event $event t [gettime] actor $actor bar $bar item $item detail $detail]
    foreach pair [list [list actor $actor] [list place $bar] [list beer $item]] {
        set label [lindex $pair 0]
        set ref [lindex $pair 1]
        if {$ref==0 || ![obj_valid $ref]} {continue}
        set snap {}
        foreach cmd {get_objclass get_objname get_pos get_lock is_contained get_instore get_prodalloclock get_prodautoschedule get_prod_materialneed get_prod_schedule get_prod_enabled} {
            if {![catch {$cmd $ref} value]} {lappend snap $cmd $value}
        }
        if {$label!="beer"} {
            if {![catch {inv_list $ref} inv]} {
                set beers {}
                foreach x $inv {
                    if {[obj_valid $x] && [get_objclass $x]=="Bier"} {lappend beers $x}
                }
                lappend snap beer_refs $beers inventory $inv
            }
            foreach v {current_worker current_workplace current_worktask autoprod_items autoprod_planned_task} {
                if {![catch {ref_get $ref ::$v} value]} {lappend snap $v $value}
            }
        }
        lappend fields $label $snap
    }
    foreach path {RevisedMorale_1.0_DIAG.txt} {
        if {[catch {open $path a} fd]} {continue}
        set failed [catch {puts $fd [linsert $fields 0 RM10B]}]
        catch {close $fd}
        if {!$failed} {break}
    }
}
proc rm112_bar_tick {} {
    # RM184: routine beer stock polling disabled.
    return
    global rm112_bar_last_sig rm112_bar_last_time current_worker
    set signature [list [get_prodautoschedule this] [get_prod_materialneed this] [get_prod_schedule this] [get_prod_enabled this] [get_prod_slot_cnt this Barbetrieb] $current_worker [inv_list this]]
    set now [gettime]
    if {[info exists rm112_bar_last_sig] && [info exists rm112_bar_last_time] && $signature==$rm112_bar_last_sig && $now-$rm112_bar_last_time<30} {return}
    set rm112_bar_last_sig $signature
    set rm112_bar_last_time $now
    rm112_beer_log BAR_TICK [get_ref this] [get_ref this] 0 $signature
}

# beta1.79: read-only evidence at original material-release gates.
# Each read is independently caught, with explicit error information.
proc rm179_read {args} {
    if {[catch {eval $args} value]} {return [list ERROR $value]}
    return [list OK $value]
}
proc rm179_beer_state {event bar extra} {
    # RM184: detailed material-gate diagnosis completed.
    return
    global tttmaterial_Barbetrieb
    set data [list extra $extra owner [rm179_read get_owner $bar] local_player [rm179_read get_local_player] disable_old_autoprod [rm179_read get_disable_old_autoprod]]
    foreach cmd {get_boxed get_buildupstate get_prod_pack get_prod_unpack get_prod_buildup get_prod_enabled get_prod_schedule get_prodautoschedule get_prod_materialneed get_prodalloclock get_prod_task_list} {
        lappend data $cmd [rm179_read $cmd $bar]
    }
    set slots [rm179_read call_method $bar prod_items]
    lappend data prod_items $slots
    set names {Barbetrieb}
    if {[lindex $slots 0] == "OK"} {
        foreach slot [lindex $slots 1] {if {[lsearch -exact $names $slot] < 0} {lappend names $slot}}
    }
    set checks {}
    foreach slot $names {
        set row [list slot $slot]
        if {![catch {get_owner $bar} owner]} {lappend row owner_bp [rm179_read get_owner_attrib $owner Bp$slot]}
        if {![catch {get_local_player} local]} {lappend row local_bp [rm179_read get_owner_attrib $local Bp$slot]}
        foreach cmd {get_prod_slot_cnt get_prod_slot_invented get_prod_slot_inventable get_prod_slot_buildable} {
            lappend row $cmd [rm179_read $cmd $bar $slot]
        }
        lappend row materials [rm179_read call_method $bar prod_item_materials $slot]
        lappend checks $row
    }
    lappend data slot_checks $checks
    if {[info exists tttmaterial_Barbetrieb]} {lappend data global_recipe $tttmaterial_Barbetrieb} else {lappend data global_recipe UNSET}
    foreach v {current_worker current_itemtype job_finished autoprod_items autoprod_planned_task} {
        lappend data $v [rm179_read ref_get $bar ::$v]
    }
    set stack {}
    set depth [info level]
    for {set i 1} {$i < $depth && $i <= 8} {incr i} {
        if {![catch {info level [expr {-$i}]} frame]} {lappend stack $frame}
    }
    lappend data stack $stack
    rm112_beer_log $event $bar $bar 0 $data
}
