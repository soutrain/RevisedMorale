$start
$replace
	tasklist_addfront this "beam_from_inv_to_pos $item \{$itempos\};play_anim bendb"
	tasklist_addfront this "play_anim benda"
	tasklist_addfront this "rotate_towards \{$itempos\}"
	tasklist_addfront this "walk_near_item \{$itempos\} 0.7"

	return true
}
$with
	tasklist_addfront this "beam_from_inv_to_pos $item \{$itempos\};play_anim bendb"
	tasklist_addfront this "play_anim benda"
	tasklist_addfront this "rotate_towards \{$itempos\}"
	tasklist_addfront this "walk_near_item \{$itempos\} 0.7 0.1 auto 1.25"

	return true
}
$end
$start
$replace
	tasklist_addfront this "beam_from_inv_to_pos $item \{$itempos\};play_anim bendb"
	tasklist_addfront this "play_anim benda"
	tasklist_addfront this "rotate_towards \{$itempos\}"
	tasklist_addfront this "walk_near_item \{$itempos\} 0.7"
	return true
}

$with
	tasklist_addfront this "beam_from_inv_to_pos $item \{$itempos\};play_anim bendb"
	tasklist_addfront this "play_anim benda"
	tasklist_addfront this "rotate_towards \{$itempos\}"
	tasklist_addfront this "walk_near_item \{$itempos\} 0.7 0.1 auto 1.25"
	return true
}

$end
$start
$replace
			return false
		}
	}
	tasklist_add this "walk_near_item \{$itempos\} 0.7"
	tasklist_add this "rotate_towards \{$itempos\}"
	tasklist_add this "play_anim benda" ;# prod_gnome_state this putdown $item
	tasklist_add this "beam_from_inv_to_pos $item \{$itempos\};set_roty $item [random 6.3];play_anim bendb"
$with
			return false
		}
	}
	tasklist_add this "walk_near_item \{$itempos\} 0.7 0.1 auto 1.25"
	tasklist_add this "rotate_towards \{$itempos\}"
	tasklist_add this "play_anim benda" ;# prod_gnome_state this putdown $item
	tasklist_add this "beam_from_inv_to_pos $item \{$itempos\};set_roty $item [random 6.3];play_anim bendb"
$end
$start
$replace

proc prod_heilen {artzt khaus_ref} {
	set patient [call_method $khaus_ref get_patient]
	if {$patient == 0} {
		set patient [prod_get_patient $khaus_ref]
		if {$patient == -1} {tasklist_add this "prod_leerlauf $khaus_ref"; return true}
		call_method $khaus_ref set_patient $patient
$with

proc prod_heilen {artzt khaus_ref} {
	set patient [call_method $khaus_ref get_patient]
	if {($patient == 0) || ![obj_valid $patient]} {
		set patient [prod_get_patient $khaus_ref]
		if {$patient == -1} {tasklist_add this "prod_leerlauf $khaus_ref"; return true}
		call_method $khaus_ref set_patient $patient
$end

$start
$replace
	if {$ok == 0} {
		// Item existiert nicht mehr oder ist nicht erreicht worden oder sonstwas
		log "store: failed to pick up item $item, continuing with next item"
		tasklist_clear this
		tasklist_add this "prod_store_collect_all_items"
		return 
	}
$with
	if {$ok == 0} {
		catch {rm104_worker_trace STORE_PRECHECK_FAILED $item [list target $pos] 1}
		catch {rm104_worker_trace PATH_GEOMETRY $item [rm105_geometry $item] 1}
		// Nach genau einem gescheiterten Versuch diesen Gegenstand im Lager sperren.
		// Unbekannte/verschwundene Gegenstaende werden nicht gesperrt.
		if {[obj_valid $item] && [obj_valid $current_workplace] && [get_objclass $current_workplace] == "Lager"} {
			call_method $current_workplace rm16_block_unreachable_item $item
		}
		log "store: failed to pick up item $item, continuing with next item"
		tasklist_clear this
		tasklist_add this "prod_store_collect_all_items"
		return 
	}
$end
$start
$replace
	pickup $item
	tasklist_add this "if {\[inv_find_obj this $item\] >= 0} {call_method $current_workplace add_collected_item $item}"
	tasklist_add this "prod_store_collect_all_items"
$with
	pickup $item
	catch {rm104_worker_trace STORE_PICKUP_QUEUED $item}
	// Auch einen gescheiterten nativen pickup-Befehl feststellen: nichts im Inventar.
	// Der Test ist wie im Original erst der naechste Tasklist-Schritt.
	tasklist_add this "catch {rm104_worker_trace STORE_PICKUP_RESULT $item}; if {\[inv_find_obj this $item\] >= 0} {call_method $current_workplace add_collected_item $item} else {if {\[obj_valid $item\] && \[obj_valid $current_workplace\] && \[get_objclass $current_workplace\] == {Lager}} {call_method $current_workplace rm16_block_unreachable_item $item}}"
	tasklist_add this "prod_store_collect_all_items"
$end

$start
$replace
	log "LAGER: take $next_item"
$with
	log "LAGER: take $next_item"
	catch {rm104_worker_trace STORE_SELECTED $next_item [list queue $itemlist target [get_posbottom $next_item] target_raw [get_pos $next_item]]}
$end

$start
$replace
	if {[inv_check this $next_item] == 0} {
$with
	if {[inv_check this $next_item] == 0} {
		catch {rm104_worker_trace STORE_REJECT $next_item carrier_capacity}
$end

$start
$replace
	if {[call_method $current_workplace is_storable $next_item] == 0} {
$with
	if {[call_method $current_workplace is_storable $next_item] == 0} {
		catch {rm104_worker_trace STORE_REJECT $next_item storage_capacity}
$end

$start
$replace
proc store_pickup_item {item} {
	global current_workplace
$with
proc store_pickup_item {item} {
	global current_workplace
	catch {rm104_worker_trace STORE_ARRIVAL $item}
	catch {if {[obj_valid $item] && [get_owner this] == [get_local_player] && [get_objclass $item] == "Schatzbuch"} {rm104_worker_trace STORE_GROUND_LEGACY $item [list store $current_workplace] 1}}
$end

$start
$replace
proc prod_beam_to_store_slot {item slotidx} {
	global current_workplace
$with
proc prod_beam_to_store_slot {item slotidx} {
	global current_workplace
	catch {rm104_worker_trace STORE_DEPOSIT $item [list slot $slotidx]}
$end

$start
$replace
	set slotidx [call_method $current_workplace find_slot_for_storing [get_objclass $next_item]]
$with
	set slotidx [call_method $current_workplace find_slot_for_storing [get_objclass $next_item]]
	catch {rm104_worker_trace STORE_SLOT $next_item [list slot $slotidx]}
$end

$start
$replace
	set dummy [call_method $store get_slot_dummy $slotidx]
	tasklist_add this "walk_dummy $store $dummy"
	tasklist_add this "prod_turnback"
	set anim [call_method $store get_slot_anim $slotidx]
	tasklist_add this "prod_anim $anim"
$with
	set dummy [call_method $store get_slot_dummy $slotidx]
	tasklist_add this "walk_dummy $store $dummy"
	tasklist_add this "prod_turnback"
	set anim [call_method $store get_slot_anim $slotidx]
	tasklist_add this "prod_anim $anim"
	if {[string compare [get_objclass $item] Schubkarren] == 0} {
		set rm109_prior {}
		catch {set rm109_prior [lindex [call_method $store get_slotlist] $slotidx]}
		tasklist_add this "call_method $store retrieve_item $slotidx $item; beamto_inv $item; catch {call_method $store rm109_after_beam $slotidx $item {$rm109_prior}}"
		return true
	}
$end

$start
$replace
proc prod_store_collect_all_items {} {
$with
# RM186: separate ground approach for warehouse books; no global path changes.
# Keep the native work queue, lock, animation and take_item routines.
proc rm186_store_context {store} {
    global current_workplace
    if {$current_workplace != $store || ![obj_valid $store]} {return 0}
    return [expr {[get_objclass $store] == "Lager" && [get_owner this] == [get_local_player]}]
}
proc rm186_store_ready {item store {reserved 0}} {
    global current_lock_obj
    if {![rm186_store_context $store]} {return context_changed}
    if {![obj_valid $item]} {return invalid}
    if {[get_objclass $item] != "Schatzbuch" || [is_contained $item] || [get_instore $item] || [get_boxed $item] || ![get_storable $item]} {return item_changed}
    set owner [get_owner $item]
    if {$owner != [get_owner this] && $owner != -1} {return owner_changed}
    if {$reserved} {
        if {$current_lock_obj != $item || ![get_lock $item]} {return reservation_lost}
    } elseif {[get_lock $item]} {return locked}
    if {![inv_check this $item] || ![call_method $store is_storable $item]} {return capacity}
    return ok
}
proc rm186_store_near {item} {
    if {[get_gnomeposition this]} {return 0}
    return [expr {[vector_dist3d [get_pos this] [get_pos $item]] <= 1.0}]
}
proc rm186_store_next {store} {
    if {[rm186_store_context $store]} {tasklist_add this "prod_store_collect_all_items"}
}
proc rm186_store_fail {item store reason {block 0} {release 0}} {
    global current_lock_obj
    catch {rm104_worker_trace STORE_GROUND_FAILED $item [list reason $reason block $block] 1}
    if {$release && $current_lock_obj == $item} {unlock_item}
    if {$block && [rm186_store_context $store] && [obj_valid $item] && ![is_contained $item] && ![get_instore $item] && ![get_lock $item]} {
        call_method $store rm16_block_unreachable_item $item
    }
    rm186_store_next $store
}
proc rm186_store_ground_start {item store} {
    catch {rm104_worker_trace STORE_GROUND_ENTER $item [list store $store] 1}
    set ready [rm186_store_ready $item $store]
    if {$ready != "ok"} {rm186_store_fail $item $store $ready; return}
    # Recompute at execution, not when the item was queued.
    set center [get_posbottom $item]
    set here [get_pos this]
    if {[catch {set raw [get_place -center $center -nearpos $here -mindist 0.6 -circle 2.6 -except this]} err]} {
        rm186_store_fail $item $store [list get_place_error $err] 1
        return
    }
    # Reject the native invalid-position sentinel BEFORE vector_fix.
    if {[llength $raw] != 3 || [lindex $raw 0] < 0} {
        rm186_store_fail $item $store [list no_ground_target $raw] 1
        return
    }
    if {[catch {set target [vector_fix $raw]; set distance [vector_dist3d $target [get_pos $item]]} err]} {
        rm186_store_fail $item $store [list vector_fix_error $err] 1
        return
    }
    if {[llength $target] != 3 || [lindex $target 0] < 0 || $distance > 1.0} {
        rm186_store_fail $item $store [list invalid_ground_target $target distance $distance] 1
        return
    }
    catch {rm104_worker_trace STORE_GROUND_TARGET $item [list raw $raw target $target center $center distance $distance] 1}
    # Use the same completion handling as the original storage approach.
    # The arrival task independently checks the engine result AND position.
    tasklist_add this [list rm186_store_ground_arrival $item $store $target]
    state_disable this
    walk_action [list -target $target -forcetarget 0 -canclimb 0] {state_enable this}
}
proc rm186_store_ground_arrival {item store target} {
    set result [get_walkresult this]
    catch {rm104_worker_trace STORE_GROUND_ARRIVAL $item [list target $target result $result] 1}
    set ready [rm186_store_ready $item $store]
    if {$ready != "ok"} {rm186_store_fail $item $store $ready; return}
    if {$result != 4 || ![rm186_store_near $item]} {
        rm186_store_fail $item $store [list arrival_failed result $result target $target] 1
        return
    }
    # Same native pickup tail, but omit the redundant walk_near_item.
    lock_item $item
    tasklist_add this "rotate_towards $item"
    tasklist_add this "play_anim_pickup $item"
    tasklist_add this [list rm186_store_ground_take $item $store]
}
proc rm186_store_ground_take {item store} {
    set ready [rm186_store_ready $item $store 1]
    if {$ready != "ok"} {rm186_store_fail $item $store $ready 0 1; return}
    if {![rm186_store_near $item]} {rm186_store_fail $item $store moved_after_arrival 1 1; return}
    set taken [take_item $item]
    set index [inv_find_obj this $item]
    catch {rm104_worker_trace STORE_GROUND_PICKUP $item [list native_result $taken inventory_index $index] 1}
    if {$index >= 0} {
        if {[rm186_store_context $store]} {call_method $store add_collected_item $item}
        rm186_store_next $store
    } elseif {$taken} {
        rm186_store_fail $item $store pickup_not_in_inventory 1 1
    } else {
        # Native take_item failure has already cleared work/tasks; do not restart it.
        global current_lock_obj
        if {$current_lock_obj == $item} {unlock_item}
        catch {rm104_worker_trace STORE_GROUND_FAILED $item native_take_failed 1}
    }
}

proc prod_store_collect_all_items {} {
$end

$start
$replace
	// erstmal hinlaufen und dann nochmal checken
$with
	// erstmal hinlaufen und dann nochmal checken
	# RM187: insert BEFORE the native walk. Compatible with either native target expression.
	if {[get_owner this] == [get_local_player] && [get_objclass $current_workplace] == "Lager" && [get_objclass $next_item] == "Schatzbuch"} {
		catch {rm104_worker_trace STORE_GROUND_DISPATCH $next_item [list store $current_workplace] 1}
		tasklist_add this "rm186_store_ground_start $next_item $current_workplace"
		return true
	}
$end

$start
$replace
	call_method $current_workplace store_item $slotidx $item
}
$with
	call_method $current_workplace store_item $slotidx $item
	catch {if {[get_owner this] == [get_local_player] && [obj_valid $item] && [get_objclass $item] == "Schatzbuch"} {rm104_worker_trace STORE_GROUND_DEPOSIT $item [list slot $slotidx instore [get_instore $item]] 1}}
}
$end
