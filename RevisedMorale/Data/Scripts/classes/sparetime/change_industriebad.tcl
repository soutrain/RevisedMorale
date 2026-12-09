$start
$replace
	method is_wait_dummy {dummy} {
$with
	# RM152: FIFO storage in the building interpreter, never parse obj_eval output.
	# Lazy initialization also supports baths already built in old savegames.
	method rm152_bath_fifo_head {seat} {
		global rm152_bath_fifo0 rm152_bath_fifo1
		if {$seat==0} {set var rm152_bath_fifo0} elseif {$seat==1} {set var rm152_bath_fifo1} else {return 0}
		if {![info exists $var]} {set $var {}}
		set valid {}
		set now [gettime]
		foreach entry [set $var] {
			set who [lindex $entry 0]
			if {$who && [obj_valid $who] && [lindex $entry 1]>$now} {lappend valid $entry}
		}
		set $var $valid
		if {[llength $valid]} {return [lindex [lindex $valid 0] 0]}
		return 0
	}
	method rm152_bath_fifo_join {seat who until} {
		global rm152_bath_fifo0 rm152_bath_fifo1
		if {$seat==0} {set var rm152_bath_fifo0} elseif {$seat==1} {set var rm152_bath_fifo1} else {return 0}
		call_method this rm152_bath_fifo_head $seat
		foreach entry [set $var] {if {[lindex $entry 0]==$who} {return 1}}
		lappend $var [list $who $until]
		return 1
	}
	method rm152_bath_fifo_leave {seat who} {
		global rm152_bath_fifo0 rm152_bath_fifo1
		if {$seat==0} {set var rm152_bath_fifo0} elseif {$seat==1} {set var rm152_bath_fifo1} else {return 0}
		call_method this rm152_bath_fifo_head $seat
		set keep {}
		foreach entry [set $var] {if {[lindex $entry 0]!=$who} {lappend keep $entry}}
		set $var $keep
		return 1
	}
	method is_wait_dummy {dummy} {
$end

$start
$replace
	method is_wait_dummy {dummy} {
$with
	# RM157: separate approach/arrival FIFO, independent of internal action queues.
	# Each entry: dwarf, reserved ground point, expiration, arrived (0/1).
	method rm157_bath_inbound {op who x y z until} {
		# RM158: fixed arity and scalar arguments across the engine method boundary.
		set pos [list $x $y $z]
		global rm157_bath_inbound_list
		if {![info exists rm157_bath_inbound_list]} {set rm157_bath_inbound_list {}}
		set now [gettime]
		set valid {}
		foreach entry $rm157_bath_inbound_list {
			if {[obj_valid [lindex $entry 0]] && [lindex $entry 2]>$now} {lappend valid $entry}
		}
		set rm157_bath_inbound_list $valid
		set own {}
		set other {}
		foreach entry $valid {
			if {[lindex $entry 0]==$who} {set own $entry} else {lappend other $entry}
		}
		switch -- $op {
			count {return [llength $valid]}
			has {return [expr {[llength $own]>0}]}
			leave {set rm157_bath_inbound_list $other;return 1}
			join {
				if {[llength $own] || [llength $valid]>=2 || [llength $pos]!=3 || $until<=$now} {return 0}
				foreach entry $valid {
					if {[vector_dist $pos [lindex $entry 1]]<1.0} {return 0}
				}
				lappend rm157_bath_inbound_list [list $who $pos $until 0]
				return 1
			}
			arrive {
				if {![llength $own] || $until<=$now} {return 0}
				if {[lindex $own 3]} {return 1}
				# FIFO by actual arrival, not the distant initial selection.
				set rm157_bath_inbound_list $other
				lappend rm157_bath_inbound_list [list $who [lindex $own 1] $until 1]
				return 1
			}
			head {
				foreach entry $valid {if {[lindex $entry 3]} {return [lindex $entry 0]}}
				return 0
			}
		}
		return 0
	}
	method is_wait_dummy {dummy} {
$end
