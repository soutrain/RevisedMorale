$start
$replace
// genericprod.tcl

if {[in_class_def]} {
// class definition part

$with
// genericprod.tcl

call scripts/misc/prod_autoprod.tcl


if {[in_class_def]} {
// class definition part

$end
$start
$replace
		} else {
			free_unneeded_items
		}
	}


$with
		} else {
			catch {if {[get_objclass this] == "Bar"} {rm179_beer_state BUTTON_BEFORE_FREE [get_ref this] {}}}
			free_unneeded_items
		}
		if {[get_disable_old_autoprod]} {
			autoprod_ex_prodchanged
		} elseif {[get_objclass this] == "Bar" && [get_owner this] == [get_local_player]} {
			# Original 0.5s RP production-change trigger, Bar only.
			action this wait 0.5 {rm111_bar_autoprod_ex [get_owner this]}
		}
	}


$end
$start
$replace
		}
		append meth_def "\}"
		method prod_item_materials {item} $meth_def
		//method prod_item_materials {item} "
		//	global tttmaterial_$item
		//	return [subst \$tttmaterial_$item]
		//}
$with
		}
		append meth_def "\}"
		method prod_item_materials {item} $meth_def
		//method prod_item_materials {item} {
		//	global tttmaterial_$item
		//	return [subst \$tttmaterial_$item]
		//}
$end
$start
$replace

	method get_itemtasklist {itemtype gnomeref} {
		set current_worker $gnomeref
		if {[string range $itemtype 0 1]=="Bp"} {
			set current_itemtype [string range $itemtype 2 end]
		} else {
$with

	method get_itemtasklist {itemtype gnomeref} {
		set current_worker $gnomeref
		set last_worker $gnomeref
		if {[string range $itemtype 0 1]=="Bp"} {
			set current_itemtype [string range $itemtype 2 end]
		} else {
$end
$start
$replace
		global current_worker
		return $current_worker
	}

	method get_build_dummy {index} {
		global build_dummys
$with
		global current_worker
		return $current_worker
	}
	
	method get_last_worker {} {
		global last_worker
		if {$last_worker == 0} {return 0}
		log "@@@ checking $last_worker"
		if {![obj_valid $last_worker]} {
			set last_worker 0
		} else {
			log "@@@ ([ref_get $last_worker ::current_workplace] != [get_ref this])"
			set workplace [ref_get $last_worker ::current_workplace]
			if {($workplace != [get_ref this]) && ($workplace != 0)} {
				set last_worker 0
			}
		}
		log "@@@ -> $last_worker"
		return $last_worker
	}

	method get_build_dummy {index} {
		global build_dummys
$end
$start
$replace
	set max_buildup_step 	0
	set damage_dummys 		0
	set current_worker 		0
	set current_itemtype 	0
	set job_finished		0				;// wird gesetzt, wenn die Aufgabe eigentlich erledigt ist, Produktion aber noch läuft
	set info_string 		""
$with
	set max_buildup_step 	0
	set damage_dummys 		0
	set current_worker 		0
	set last_worker			0
	set current_itemtype 	0
	set job_finished		0				;// wird gesetzt, wenn die Aufgabe eigentlich erledigt ist, Produktion aber noch läuft
	set info_string 		""
$end

$start
$replace
		set opos [get_pos $item]
		inv_rem this $item
$with
		catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log RELEASE_BEFORE [get_ref this] [get_ref this] $item {}}}
		set opos [get_pos $item]
		inv_rem this $item
$end

$start
$replace
		set_pos $item $opos

		return true
$with
		set_pos $item $opos
		catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log RELEASE_AFTER [get_ref this] [get_ref this] $item {}}}

		return true
$end

$start
$replace
		foreach item $itemhavelist {
			release_itemtype $item
$with
		catch {if {[get_objclass this]=="Bar" && [lsearch -exact $itemhavelist Bier]>=0} {rm112_beer_log FREE_UNNEEDED [get_ref this] [get_ref this] 0 [list need $itemneedlist release $itemhavelist]}}
		foreach item $itemhavelist {
			release_itemtype $item
$end

$start
$replace
		set pos [get_pos $item]
		inv_add this $item
$with
		catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log BUILDING_TAKE_BEFORE [get_ref this] [get_ref this] $item {}}}
		set pos [get_pos $item]
		inv_add this $item
$end

$start
$replace
		set_pos $item $pos
		set_hoverable $item 0
		set_selectable $item 0
		set_visibility $item 1
$with
		set_pos $item $pos
		set_hoverable $item 0
		set_selectable $item 0
		set_visibility $item 1
		catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log BUILDING_TAKE_AFTER [get_ref this] [get_ref this] $item {}}}
$end

$start
$replace
	proc free_unneeded_items {} {
		global current_worker
$with
	proc free_unneeded_items {} {
		global current_worker
		catch {if {[get_objclass this] == "Bar"} {rm179_beer_state FREE_ENTER [get_ref this] {}}}
$end

$start
$replace
		set myowner [get_owner this]
		foreach slot [call_method this prod_items] {
$with
		set myowner [get_owner this]
		catch {if {[get_objclass this] == "Bar"} {rm179_beer_state FREE_GATES [get_ref this] [list myowner $myowner]}}
		foreach slot [call_method this prod_items] {
$end

$start
$replace
		set itemhavelist [get_inv_class_list]
$with
		set itemhavelist [get_inv_class_list]
		catch {if {[get_objclass this] == "Bar"} {rm179_beer_state FREE_CALCULATED [get_ref this] [list need $itemneedlist have $itemhavelist]}}
$end

$start
$replace
	proc stop_production {{complete 0}} {
		global int_task_list workers_list current_worker current_itemtype ANIM_LOOP job_finished
$with
	proc stop_production {{complete 0}} {
		global int_task_list workers_list current_worker current_itemtype ANIM_LOOP job_finished
		catch {if {[get_objclass this] == "Bar"} {rm179_beer_state STOP_ENTER [get_ref this] [list complete $complete worker $current_worker itemtype $current_itemtype job_finished $job_finished]}}
$end

$start
$replace
		free_unneeded_items

        if {$complete} {
$with
		catch {if {[get_objclass this] == "Bar"} {rm179_beer_state STOP_BEFORE_FREE [get_ref this] [list complete $complete]}}
		free_unneeded_items

        if {$complete} {
$end

$start
$replace
			if {[get_owner_attrib $myowner Bp$slot] > 0} {
$with
			# Use the same invention state as the isolated Bar planner.
			# All other slots retain the original owner-blueprint check.
			if {[get_objclass this] == "Bar" && $slot == "Barbetrieb" && $myowner == [get_local_player] && ![get_disable_old_autoprod] && ![get_prodautoschedule this]} {
				set rm180_invented [get_prod_slot_invented this $slot]
			} else {
				set rm180_invented [expr {[get_owner_attrib $myowner Bp$slot] > 0}]
			}
			if {$rm180_invented} {
$end
