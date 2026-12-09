$start
$replace
	method find_items_to_store {} {
$with
	// RevisedMoral beta1.6: per-Lager-Sperre fuer einmal erfolglos aufgenommene Objekte.
	// 1800 Sekunden entsprechen einem vollen Spieltag; sechs Tage > fuenf Schichten.
	method rm16_block_unreachable_item {item} {
		global rm16_storage_blocked storage_list
		if {![obj_valid $item]} {return 0}
		set now [gettime]
		set expires [expr {$now + 6*1800}]
		set keep [list]
		if {[info exists rm16_storage_blocked]} {
			foreach entry $rm16_storage_blocked {
				set ref [lindex $entry 0]
				set until [lindex $entry 1]
				if {$ref != $item && [obj_valid $ref] && $until > $now} {
					lappend keep $entry
				}
			}
		}
		lappend keep [list $item $expires]
		set rm16_storage_blocked $keep
		catch {rm104_emit BLACKLIST_ADD [list item [rm104_item_fields $item] expires $expires]}
		// Bereits vorgemerkte Eintraege fuer dieses Objekt ebenfalls entfernen.
		if {[info exists storage_list] && $storage_list != 0} {
			set idx [lsearch $storage_list $item]
			if {$idx >= 0} {lrem storage_list $idx}
		}
		return 1
	}

	method rm16_item_blocked {item} {
		global rm16_storage_blocked
		if {![info exists rm16_storage_blocked]} {return 0}
		set now [gettime]
		set keep [list]
		set blocked 0
		foreach entry $rm16_storage_blocked {
			set ref [lindex $entry 0]
			set until [lindex $entry 1]
			if {[obj_valid $ref] && $until > $now} {
				lappend keep $entry
				if {$ref == $item} {set blocked 1}
			} else {
				catch {if {[rm104_basket $ref]} {rm104_emit BLACKLIST_EXPIRE [list item $ref until $until]}}
			}
		}
		set rm16_storage_blocked $keep
		return $blocked
	}

	method rm109_after_beam {slotidx item prior} {
		catch {rm108_slot_snapshot BARROW_AFTER_BEAM $slotidx $item $prior}
		if {[catch {rm110_restore_barrows beam} rm110_error]} {catch {rm104_emit BARROW_POSITION_ERROR [list source beam error $rm110_error]}}
	}
	method rm105_emit {event detail} {
		if {[lsearch -exact {SCAN_ERROR BARROW_POSITION_ERROR} $event]<0} {return}
		if {[catch {set line [list RM10P t [gettime] actor [get_ref this] class [get_objclass this] name [get_objname this] owner [get_owner this] event $event detail $detail]}]} {return}
		foreach path {RevisedMorale_1.0_DIAG.txt} {
			if {![catch {set fd [open $path a]}]} {
				set failed [catch {puts $fd $line}]
				catch {close $fd}
				if {!$failed} {return}
			}
		}
	}
	method rm105_scan {source} {
		global rm105_scan_at store_range items_list old_items_list storable_items_list storage_list rm16_storage_blocked store_tools slottypes slotlist
		set now [gettime]
		if {[info exists rm105_scan_at] && $now >= $rm105_scan_at && $now-$rm105_scan_at<120} {return}
		set rm105_scan_at $now
		if {[catch {rm110_restore_barrows scan} rm110_error]} {catch {rm104_emit BARROW_POSITION_ERROR [list source scan error $rm110_error]}}
		# RM184: keep the repair above; disable read-only periodic scan below.
		return
		call_method this rm105_emit STORAGE_SCAN_BEGIN [list source $source]
		set fields [list source $source]
		foreach var {store_range store_tools items_list old_items_list storable_items_list storage_list rm16_storage_blocked slottypes slotlist} {
			set v ?
			catch {set v [set $var]}
			lappend fields $var $v
		}
		set classes ?
		if {[catch {set classes [get_classes_to_store]} err]} {lappend fields classes_error $err}
		lappend fields classes $classes
		set kinds {Holzkiepe Grosse_Holzkiepe Holzkiepe_ Grosse_Holzkiepe_ Schubkarren Hamsterkarren}
		set q [list -class $kinds]
		set raw {}
		if {[catch {set raw [obj_query this $q]} err]} {lappend fields raw_error $err}
		set near {}
		if {[catch {set near [obj_query this [concat $q [list -range $store_range]]]} err]} {lappend fields near_error $err}
		lappend fields raw $raw nearby $near
		call_method this rm105_emit STORAGE_SCAN $fields
		for {set rm108_i 0} {$rm108_i < [llength $slottypes]} {incr rm108_i} {
			if {[string compare [lindex $slottypes $rm108_i] Schubkarren] == 0} {
				catch {rm108_slot_snapshot BARROW_SLOT_SCAN $rm108_i 0}
			}
		}
		set seen {}
		foreach item [concat $raw $near] {
			if {$item == 0 || [lsearch -exact $seen $item]>=0 || ![obj_valid $item]} {continue}
			lappend seen $item
			set rm107_scan_code [catch {
				set cls [get_objclass $item]
				if {[lsearch -exact $kinds $cls]<0 || [is_contained $item] || [get_instore $item]} {continue}
				set d [list ref $item class $cls]
				foreach {key cmd} {name get_objname owner get_owner pos get_pos bottom get_posbottom locked get_lock contained is_contained instore get_instore storable get_storable alloclock get_prodalloclock visibility get_visibility selectable get_selectable} {
					set v ?
					catch {set v [$cmd $item]}
					lappend d $key $v
				}
				lappend d nearby [expr {[lsearch -exact $near $item]>=0}] class_enabled [expr {[lsearch -exact $classes $cls]>=0}]
				set until 0
				if {[info exists rm16_storage_blocked]} {
					foreach e $rm16_storage_blocked {if {[lindex $e 0]==$item} {set until [lindex $e 1]}}
				}
				lappend d blocked_until $until blocked_now [expr {$until>$now}]
				foreach {key var} {eligible storable_items_list assigned storage_list} {
					set v ?
					catch {set v [expr {[lsearch -exact [set $var] $item]>=0}]}
					lappend d $key $v
				}
				set slot ?
				catch {set slot [call_method this find_slot_for_storing $cls]}
				set cap ?
				catch {set cap [is_storable_itemtypelist [list $cls]]}
				set mapped ?
				if {[lsearch -exact {Holzkiepe Grosse_Holzkiepe} $cls] >= 0} {catch {set mapped [is_storable_itemtypelist [list ${cls}_]]}}
				lappend d slot $slot capacity $cap mapped_capacity $mapped
				call_method this rm105_emit TRANSPORT_SCAN $d
			} err]
			# catch returns 4 for continue; only genuine errors are reported.
			if {$rm107_scan_code == 1} {call_method this rm105_emit SCAN_ITEM_ERROR [list item $item error $err]}
		}
	}
	method find_items_to_store {} {
$end

$start
$replace
			return [land $close_items $storable_items_list]
$with
			set close_items [land $close_items $storable_items_list]
			set allowed [list]
			foreach item $close_items {
				if {![call_method this rm16_item_blocked $item]} {
					lappend allowed $item
				}
			}
			catch {rm104_storage_choice $close_items $allowed}
			return $allowed
$end

$start
$replace
		proc find_items_to_store {} {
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
		    if {[lsearch -exact {BLACKLIST_ADD BLACKLIST_EXPIRE BARROW_POSITION_ERROR} $event]<0} {return}
		    if {[catch {set line [list RM10P t [gettime] actor [get_ref this] class [get_objclass this] name [get_objname this] owner [get_owner this] event $event detail $detail]}]} {return}
		    foreach path {RevisedMorale_1.0_DIAG.txt} {
		        if {![catch {set fd [open $path a]}]} {
		            set failed [catch {puts $fd $line}]
		            catch {close $fd}
		            if {!$failed} {return}
		        }
		    }
		}
		# RM108: report every member of a barrow slot, including invisible/invalid refs.
		proc rm108_slot_snapshot {phase slotidx item {prior {}}} {
			# RM184: detailed wheelbarrow stack diagnosis disabled.
			return
			global slotlist slottypes
			set refs [lindex $slotlist $slotidx]
			set members [list]
			set inv [inv_list this]
			set seen {}
			foreach ref [concat $refs $prior] {
				if {[lsearch -exact $seen $ref]>=0} {continue}
				lappend seen $ref
				if {$ref == 0} {continue}
				set fields [list ref $ref]
				catch {set fields [rm104_item_fields $ref]}
				lappend fields in_warehouse [expr {[lsearch -exact $inv $ref]>=0}]
				lappend members $fields
			}
			rm104_emit $phase [list slot $slotidx item $item slot_type [lindex $slottypes $slotidx] refs $refs members $members warehouse_inventory $inv]
		}
		# RM110: restore only off-world wheelbarrows still owned by this shelf inventory.
		# No inventory transfer, no new object, no unlock, no change to capacity.
		proc rm110_restore_barrows {source} {
			global slotlist slottypes slotx sloty
			if {[lsearch -exact $slottypes Schubkarren] < 0} {return}
			set inventory [inv_list this]
			for {set si 0} {$si < [llength $slottypes]} {incr si} {
				if {[string compare [lindex $slottypes $si] Schubkarren] != 0} {continue}
				set members [lindex $slotlist $si]
				set changed 0
				set j -1
				foreach ref $members {
					incr j
					if {$ref == 0 || [lsearch -exact $inventory $ref] < 0 || ![obj_valid $ref]} {continue}
					set code [catch {
						if {[string compare [get_objclass $ref] Schubkarren] == 0 && [is_contained $ref] && [get_instore $ref] && ![get_physic $ref]} {
							set p [get_pos $ref]
							if {[lindex $p 0] == -100 && [lindex $p 1] == -100} {
								set dx [expr {[lindex $slotx [expr {$si % 6}]] - 0.12 + 0.03*($j % 9)}]
								set dy [lindex $sloty [expr {$si / 6}]]
								set target [vector_add [get_pos this] [list $dx $dy 0]]
								set_pos $ref $target
								set_visibility $ref 1
								set changed 1
								rm104_emit BARROW_POSITION_RESTORE [list source $source slot $si ref $ref before $p target $target after [get_pos $ref]]
							}
						}
					} err]
					if {$code == 1} {catch {rm104_emit BARROW_POSITION_ERROR [list source $source slot $si ref $ref error $err]}}
				}
				if {$changed} {catch {rm108_slot_snapshot BARROW_POSITION_RESULT $si 0}}
			}
		}
		proc rm104_storage_choice {close allowed} {
		    return
		    set relevant {}
		    foreach item $close {if {[rm104_basket $item]} {lappend relevant [list $item [expr {[lsearch -exact $allowed $item]>=0}]]}}
		    if {[llength $relevant]} {rm104_emit STORAGE_CHOICE [list baskets $relevant]}
		}
		proc find_items_to_store {} {
$end

$start
$replace
    	if {[llength $storable_items_list] > 0} {
$with
		if {[catch {call_method this rm105_scan timer} rm105_error]} {catch {call_method this rm105_emit SCAN_ERROR [list source timer error $rm105_error]}}
    	if {[llength $storable_items_list] > 0} {
$end

$start
$replace
		proc store_item {slotidx item} {
			global slotlist slottypes slotx sloty
$with
		proc store_item {slotidx item} {
			global slotlist slottypes slotx sloty
			set rm104_source $item
			catch {if {[rm104_basket $item]} {rm104_emit STORE_ITEM_BEGIN [list slot $slotidx item [rm104_item_fields $item]]}}
$end

$start
$replace
			set slotlist [lreplace $slotlist $slotidx $slotidx $slot]
//			log "lager.tcl: store_item: new slotlist $slotlist"
$with
			set slotlist [lreplace $slotlist $slotidx $slotidx $slot]
			catch {if {[rm104_basket $item] || [rm104_basket $rm104_source]} {rm104_emit STORE_ITEM_DONE [list slot $slotidx original [rm104_item_fields $rm104_source] stored [rm104_item_fields $item]]}}
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_STORE_AFTER $slotidx $item}}
			if {[catch {rm110_restore_barrows store} rm110_error]} {catch {rm104_emit BARROW_POSITION_ERROR [list source store error $rm110_error]}}
//			log "lager.tcl: store_item: new slotlist $slotlist"
$end

$start
$replace
	method get_storage_list {} {
		global storage_list
$with
	method get_storage_list {} {
		global storage_list
		if {[catch {call_method this rm105_scan collection} rm105_error]} {catch {call_method this rm105_emit SCAN_ERROR [list source collection error $rm105_error]}}
$end

$start
$replace
			return $classes
		}
$with
			# RM106: wheelbarrows belong to the tools storage category.
			# In the unextended warehouse the corresponding switch is store_misc.
			global store_tools store_misc
			set rm106_tools_enabled 0
			if {[info exists store_tools]} {
				set rm106_tools_enabled $store_tools
			} elseif {[info exists store_misc]} {
				set rm106_tools_enabled $store_misc
			}
			if {$rm106_tools_enabled && [lsearch -exact $classes Schubkarren] < 0} {
				lappend classes Schubkarren
			}
			return $classes
		}
$end

$start
$replace
			log "item $item [get_objname $item] retrieved from lager"
			return 1
$with
			catch {if {[string compare [get_objclass $item] "Schubkarren"] == 0} {
				rm108_slot_snapshot BARROW_RETRIEVE_AFTER $slotidx $item $rm109_before
				call_method this rm105_emit BARROW_RETRIEVED [list slot $slotidx item [rm104_item_fields $item]]
			}}
			if {[catch {rm110_restore_barrows retrieve} rm110_error]} {catch {rm104_emit BARROW_POSITION_ERROR [list source retrieve error $rm110_error]}}
			log "item $item [get_objname $item] retrieved from lager"
			return 1
$end



$start
$replace
		proc retrieve_item {slotidx item} {
			global slotlist slottypes
			set slot [lindex $slotlist $slotidx]
$with
		proc retrieve_item {slotidx item} {
			global slotlist slottypes
			set slot [lindex $slotlist $slotidx]
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {set rm109_before $slot; rm108_slot_snapshot BARROW_RETRIEVE_BEFORE $slotidx $item}}
$end

$start
$replace
			set_physic $item 1
			set_instore $item 0
			inv_rem this $item
$with
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_RETRIEVE_LIST_UPDATED $slotidx $item $rm109_before}}
			set_physic $item 1
			catch {if {[info exists rm109_before]} {rm108_slot_snapshot BARROW_AFTER_PHYSIC $slotidx $item $rm109_before}}
			set_instore $item 0
			catch {if {[info exists rm109_before]} {rm108_slot_snapshot BARROW_AFTER_INSTORE $slotidx $item $rm109_before}}
			inv_rem this $item
$end


$start
$replace
			inv_add this $item
			set_visibility $item 1
$with
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_STORE_BEFORE_INV_ADD $slotidx $item}}
			inv_add this $item
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_STORE_AFTER_INV_ADD $slotidx $item}}
			set_visibility $item 1
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_STORE_AFTER_VISIBILITY $slotidx $item}}
$end

$start
$replace
			if {![get_boxed $item]} {
				set_roty $item [random 3.141]
$with
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_STORE_AFTER_POSITION $slotidx $item}}
			if {![get_boxed $item]} {
				set_roty $item [random 3.141]
$end

$start
$replace
			set_physic $item 0
			set_instore $item 1
$with
			set_physic $item 0
			catch {if {[string compare [get_objclass $item] Schubkarren] == 0} {rm108_slot_snapshot BARROW_STORE_AFTER_PHYSIC $slotidx $item}}
			set_instore $item 1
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
method rm105_emit {event detail} {
$with
method rm105_emit {event detail} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end
