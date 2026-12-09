$start
$replace
							if {[lsearch [tasklist_list $current_bowler] "sparetime_place_relief bowllose *"]/2==0} {
								set ranim boo
								set rmood 0.02
							} elseif {[lsearch [tasklist_list $current_bowler] "sparetime_place_relief bowlwin *"]/2==0} {
								set ranim [lindex {applaud cheer} [irandom 2]]
								set rmood 0.02
							} else {
$with
							if {[lsearch [tasklist_list $current_bowler] "sparetime_place_relief bowllose *"]/2==0} {
								set ranim boo
								set rmood 0.024
							} elseif {[lsearch [tasklist_list $current_bowler] "sparetime_place_relief bowlwin *"]/2==0} {
								set ranim [lindex {applaud cheer} [irandom 2]]
								set rmood 0.024
							} else {
$end

$start
$replace
							set rmood [expr {0.05+$win*0.25}]
$with
							set rmood [expr {0.06+$win*0.30}]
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
	method ask_for_seat {} {
		return [ask_for_free_seat]
$with
	method rm157_sport_release {gnome} {
		global guests
		if {[lsearch -exact $guests $gnome]<0} {return {}}
		return [call_method this remove_from_guestlist $gnome]
	}
	# RM157: clear only the old building-ID sentinel, never a real dwarf's claim.
	method rm157_bow_prune {} {
		global guests myref prod_guest_seats prod_guest_waits current_bowler
		for {set i 0} {$i<$prod_guest_waits} {incr i} {
			set who [lindex $guests $i]
			set native [prod_guest guestget this $i]
			if {$i<$prod_guest_seats && $native==$myref && ($who==0 || $who==$myref)} {
				prod_guest guestremove this $myref
				if {[prod_guest guestget this $i]==0} {prod_guest resetorder this $i;remove_guest $i;log "RM157 Bowling: released stale building sentinel seat $i"}
			} elseif {$who && $who!=$myref && $who!=$native} {
				remove_guest $i
			} elseif {$who==$myref && $native!=$myref} {
				remove_guest $i
			}
		}
	}
	method rm157_bow_transfer {gnome target} {
		global guests gueststates guesttimer wincount prod_guest_seats prod_guest_waits myref
		call_method this rm157_bow_prune
		set old [lsearch -exact $guests $gnome]
		if {$old<$prod_guest_seats || $old>=$prod_guest_waits || [prod_guest guestget this $old]!=$gnome} {return 0}
		if {$target<0 || $target>=$prod_guest_seats || [prod_guest guestget this $target]} {
			lrep gueststates $old 1
			return 0
		}
		prod_guest guestremove this $gnome
		prod_guest resetorder this $old
		prod_guest guestset this $target $gnome
		if {[prod_guest guestget this $target]!=$gnome} {
			if {![prod_guest guestget this $old]} {prod_guest guestset this $old $gnome}
			lrep gueststates $old 1
			return 0
		}
		prod_guest resetorder this $target
		remove_guest $old
		lrep guests $target $gnome
		set_guest_state $target 2
		return 1
	}
	method rm157_bow_done {gnome win} {
		global current_bowler guests wincount
		set i [lsearch -exact $guests $gnome]
		if {$current_bowler==$gnome && $i>=0 && [prod_guest guestget this $i]==$gnome} {
			catch {call_method $gnome rm143_theater_diag RM157_BOWL_THROW_DONE "ref=[get_ref this] seat=$i win=$win count=[lindex $wincount $i]"}
		}
	}
	method ask_for_seat {} {
		call_method this rm157_bow_prune
		return [ask_for_free_seat]
$end

$start
$replace
	method ask_for_reserve {} {
$with
	method ask_for_reserve {} {
		call_method this rm157_bow_prune
$end

$start
$replace
	method reserve_seat {ref} {
$with
	method reserve_seat {ref} {
		call_method this rm157_bow_prune
$end

$start
$replace
	method ask_seat_cnt {} {
$with
	method ask_seat_cnt {} {
		call_method this rm157_bow_prune
$end

$start
$replace
	method get_next_action {gnome} {
$with
	method get_next_action {gnome} {
		call_method this rm157_bow_prune
$end

$start
$replace
						// 0 means: get first free place - good enough to fix the issue that guests cannot find a free place
						// -1 could work, but get_random_seat is needed as a method (not as proc)
						// place cannot be stolen by another one, because first command of $rlst is called directly instead of added to the task list like the following entries
						lappend rlst "sparetime_take_seat $myref 0 2"
$with
						set i [get_random_seat]
						lappend rlst "rm157_bow_take_seat $myref $i"
$end

$start
$replace
			if {[lindex $guests $id]==$current_bowler} {set current_bowler 0}
$with
			if {$current_bowler && [lindex $guests $id]==$current_bowler} {
				set who $current_bowler
				set current_bowler 0
				# No other player owns the single active lane.
				if {[get_buildupstate this] && ![get_boxed this]} {set_anim this bowlingbahn.standard 0 0}
				catch {call_method $who rm143_theater_diag RM157_BOWL_LANE_RELEASE "ref=[get_ref this] seat=$id"}
			}
$end

$start
$replace
							set rmood [expr {0.06+$win*0.30}]
$with
							catch {call_method $gnome rm143_theater_diag RM157_BOWL_THROW_START "ref=$myref seat=$gid win=$win count=[lindex $wincount $gid]"}
							set rmood [expr {0.06+$win*0.30}]
$end

$start
$replace
							lappend rlst "walk_dummy $myref $gdy"
$with
							lappend rlst "call_method $myref rm157_bow_done $gnome $win"
							lappend rlst "walk_dummy $myref $gdy"
$end

$start
$replace
	method rm141_guest_snapshot {gnome} {
		global guests gueststates guesttimer
$with
	method rm141_guest_snapshot {gnome} {
		global guests gueststates guesttimer wincount current_bowler
$end

$start
$replace
log "RM157 Bowling: released stale building sentinel seat $i"
$with
if {![catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] && $rm_release_diag} {log "RevisedMorale Bowling: released stale building sentinel seat $i"}
$end
