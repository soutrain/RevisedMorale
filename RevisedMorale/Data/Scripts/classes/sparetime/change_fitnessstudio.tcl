
$start
$replace
	method set_animstate {bit st gnome} {
		global userstates anim_state
$with
	method set_animstate {bit st gnome} {
		global userstates anim_state
		if {$bit!=1 && $bit!=2} {return 0}
		set owner [lindex $userstates $bit]
		if {$st && $owner && $owner!=$gnome} {return 0}
		if {!$st && $owner!=$gnome} {return 0}
$end

$start
$replace
		set stidx [lsearch $userstates $gnome]
		if {$stidx>0} {
			call_method this set_animstate $stidx 0 $gnome
			if {$stidx==2} {
				lappend ret "play_anim handlestemstopb"
			}
		}
$with
		global anim_state
		set before $anim_state
		foreach stidx {1 2} {
			if {[lindex $userstates $stidx]==$gnome} {
				call_method this set_animstate $stidx 0 $gnome
				if {$stidx==2} {lappend ret "play_anim handlestemstopb"}
			}
		}
		catch {call_method $gnome rm143_theater_diag RM157_FIT_RELEASE "ref=[get_ref this] seat=$id state=[lindex $gueststates $id] flags_before=$before flags_after=$anim_state owners=[list $userstates]"}
$end

$start
$replace
	method ask_for_seat {} {
		if {[prod_guest guestfree this]==-1}
$with
	method rm157_sport_release {gnome} {
		global guests
		if {[lsearch -exact $guests $gnome]<0} {return {}}
		return [call_method this remove_from_guestlist $gnome]
	}
	# Recover stale script-only ownership without touching another registered guest.
	method rm157_fit_prune {} {
		global guests users userstates used_stations anim_state prod_guest_seats
		set native {}
		for {set i 0} {$i<$prod_guest_seats} {incr i} {lappend native [prod_guest guestget this $i]}
		foreach who $guests {
			if {$who && [lsearch -exact $native $who]<0} {call_method this remove_from_guestlist $who}
		}
		for {set i [expr {[llength $users]-1}]} {$i>=0} {incr i -1} {
			if {[lsearch -exact $native [lindex $users $i]]<0} {lrem users $i;lrem used_stations $i}
		}
		foreach bit {1 2} {
			set who [lindex $userstates $bit]
			if {$who && [lsearch -exact $native $who]<0} {call_method this set_animstate $bit 0 $who}
			if {!$who && ($anim_state & $bit)} {
				set anim_state [expr {$anim_state & ~$bit}];if {[get_buildupstate this] && ![get_boxed this]} {studio_anim}
			}
		}
	}
	method rm141_guest_snapshot {gnome} {
		global guests gueststates guesttimer users userstates used_stations anim_state
		return "slots=[list $guests] states=[list $gueststates] flags=$anim_state users=[list $users] owners=[list $userstates] stations=[list $used_stations]"
	}
	method rm157_fit_done {gnome} {
		global guests gueststates anim_state userstates
		set i [lsearch -exact $guests $gnome]
		if {$i>=0 && [prod_guest guestget this $i]==$gnome && [lindex $gueststates $i]==2} {
			catch {call_method $gnome rm143_theater_diag RM157_FIT_SEQUENCE_DONE "ref=[get_ref this] seat=$i flags=$anim_state owners=[list $userstates]"}
		}
	}
	method ask_for_seat {} {
		call_method this rm157_fit_prune
		if {[prod_guest guestfree this]==-1}
$end

$start
$replace
	method get_next_action {gnome} {
		return [get_next_guest_action $gnome]
$with
	method get_next_action {gnome} {
		call_method this rm157_fit_prune
		return [get_next_guest_action $gnome]
$end

$start
$replace
						set_guest_state $gid 2
						lappend rlst "sparetime_place_end"
$with
						set_guest_state $gid 2
						catch {call_method $gnome rm143_theater_diag RM157_FIT_SEQUENCE_START "ref=$myref seat=$gid stations=$otherstation,$endstation"}
						lappend rlst "call_method $myref rm157_fit_done $gnome"
						lappend rlst "sparetime_place_end"
$end

$start
$replace
		studio_anim
	}
	method rm157_sport_release
$with
		if {[get_buildupstate this] && ![get_boxed this]} {studio_anim}
	}
	method rm157_sport_release
$end

$start
$replace
		log "leaving FStudio: [get_objname $gnome] ($gnome) ($guests) ($gueststates)"
$with
		catch {log "leaving FStudio: [get_objname $gnome] ($gnome) ($guests) ($gueststates)"}
$end
