$start
$replace
		}
		proc worker_break {who} {
			global progress worker_inplace breaked guest
			if {$progress||$breaked} {
				set step [hmax $progress $breaked]
				set rlst [list]
$with
		}
		proc worker_break {who} {
			global progress worker_inplace breaked guest
			set worker_inplace 0
			if {$progress||$breaked} {
				set step [hmax $progress $breaked]
				set rlst [list]
$end

$start
$replace
	method set_progress {int} {set progress $int}
$with
	method set_progress {int} {
        set progress $int
        if {$int!=4} {rm197_release_all progress_change}
    }
    method rm197_bed_active {who role} {
        global rm197_bed_people progress current_worker guest bed_open
        if {![info exists rm197_bed_people] || [lsearch -exact $rm197_bed_people $who]==-1 || $progress!=4 || $bed_open} {return 0}
        if {$role=="worker"} {return [expr {$current_worker==$who}]}
        return [expr {$guest==$who}]
    }
    method deinit_production {} {rm197_release_all production_end}
$end

$start
$replace
		proc shake_bed {} {
			global bed_open current_worker guest
			if {$bed_open} {
				action this anim bordell.schliessen {
					set_anim this bordell.bett_anim 0 2
				}
				set bed_open 0
				foreach g "$current_worker $guest" {switch_visibility $g 0}
			}
		}
		proc switch_visibility {who bool} {
			if {$who} {
				set_visibility $who $bool
				set m [call_method $who get_muetze_ref]
				set_visibility $m $bool
			}
		}
$with
        proc rm197_release_all {reason} {
            global rm197_bed_people
            if {![info exists rm197_bed_people]} {return}
            set old $rm197_bed_people
            # Invalidate the lease before callbacks; actor watchdog retries failed restores.
            set rm197_bed_people {}
            foreach who $old {
                catch {if {$who && [obj_valid $who]} {call_method $who rm197_bed_show [get_ref this] $reason}}
            }
        }
        proc rm197_hide_pair {worker visitor} {
            global rm197_bed_people
            rm197_release_all new_pair
            set rm197_bed_people {}
            if {!$worker || !$visitor || $worker==$visitor || ![obj_valid $worker] || ![obj_valid $visitor]} {return}
            foreach {who role} [list $worker worker $visitor guest] {
                # Save the reference before executing any visibility callback.
                lappend rm197_bed_people $who
                catch {call_method $who rm197_bed_hide [get_ref this] $role}
            }
        }
        proc shake_bed {} {
            global bed_open current_worker guest progress
            if {$bed_open} {
                set oldworker $current_worker;set oldguest $guest
                action this anim bordell.schliessen {
                    set_anim this bordell.bett_anim 0 2
                }
                # Never hide a replacement worker/guest after a state change.
                if {$progress==4 && $current_worker==$oldworker && $guest==$oldguest} {
                    set bed_open 0
                    rm197_hide_pair $oldworker $oldguest
                }
            }
        }
$end

$start
$replace
		proc open_bed {} {
			global bed_open
$with
		proc open_bed {} {
			global bed_open
            rm197_release_all bed_open
$end

$start
$replace
				5 {
					switch_visibility $current_worker 1
$with
				5 {
                    rm197_release_all worker_complete
$end

$start
$replace
				default {
					switch_visibility $current_worker 1
$with
				default {
                    rm197_release_all worker_default
$end

$start
$replace
				5 {
					switch_visibility $guest 1
$with
				5 {
                    rm197_release_all guest_complete
$end

$start
$replace
		proc worker_break {who} {
			global progress worker_inplace breaked guest
$with
		proc worker_break {who} {
			global progress worker_inplace breaked guest
            rm197_release_all worker_break
$end

$start
$replace
				switch_visibility $who 1
				if {$breaked==4} {
$with
				if {$breaked==4} {
$end

$start
$replace
		proc guest_break {who} {
			global guest progress breaked current_worker finished
$with
		proc guest_break {who} {
			global guest progress breaked current_worker finished
            rm197_release_all guest_break
$end

$start
$replace
					switch_visibility $who 1
					lappend rlst "play_anim brothelcstop"
$with
					lappend rlst "play_anim brothelcstop"
$end

$start
$replace
	obj_exit {
		sparetime this disannounce
$with
	obj_exit {
        rm197_release_all building_exit
		sparetime this disannounce
$end
