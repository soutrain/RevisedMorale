$start
$replace
	set was_baby 1

	set birthtime [expr {[gettime]-$age}]
	set_attrib this GnomeAge $birthtime
$with
	set was_baby 1

	set birthtime [expr {[gettime]-$age}]
	set_attrib this GnomeAge $birthtime
	# Actual adult transition (including delayed grow-up).
	set ::rm131_adult_since [gettime]
$end

$start
$replace
method get_muetze_ref {} {
$with
# RM197: only undo visibility changes actually made by a Bordell bed.
method rm197_bed_log {event bed role reason} {
    catch {
        if {[get_owner this]!=[get_local_player]} {return}
        set fd [open RevisedMorale_1.0_DIAG.txt a]
        catch {puts $fd [list RM10V t [gettime] actor [get_ref this] name [get_objname this] event $event bed $bed role $role reason $reason visibility [get_visibility this] state [state_get this]]}
        catch {close $fd}
    }
}
method rm197_bed_hide {bed role} {
    global rm197_bed_hidden current_muetze_ref
    if {[info exists rm197_bed_hidden] && [llength $rm197_bed_hidden]==5} {
        if {[lindex $rm197_bed_hidden 0]==$bed} {return 1}
        call_method this rm197_bed_show [lindex $rm197_bed_hidden 0] new_bed
        if {[llength $rm197_bed_hidden]!=0} {return 0}
    }
    # A pre-existing invisible object is not ours to restore.
    if {![get_visibility this]} {return 0}
    set cap 0;set capvis 0
    catch {if {$current_muetze_ref && [obj_valid $current_muetze_ref]} {set cap $current_muetze_ref;set capvis [get_visibility $cap]}}
    set rm197_bed_hidden [list $bed $role $cap $capvis [gettime]]
    if {[catch {set_visibility this 0}]} {
        call_method this rm197_bed_show $bed hide_error
        return 0
    }
    if {$cap && $capvis} {catch {set_visibility $cap 0}}
    call_method this rm197_bed_log BED_HIDE $bed $role closed
    return 1
}
method rm197_bed_show {bed reason} {
    global rm197_bed_hidden current_muetze_ref
    if {![info exists rm197_bed_hidden] || [llength $rm197_bed_hidden]!=5 || [lindex $rm197_bed_hidden 0]!=$bed} {return 0}
    set role [lindex $rm197_bed_hidden 1];set cap [lindex $rm197_bed_hidden 2];set capvis [lindex $rm197_bed_hidden 3]
    if {[catch {set_visibility this 1}] || ![get_visibility this]} {
        call_method this rm197_bed_log BED_SHOW_RETRY $bed $role $reason
        return 0
    }
    # Restore only the very same hat; a new hat is managed by the original game.
    if {$cap && $capvis && [info exists current_muetze_ref] && $current_muetze_ref==$cap && [obj_valid $cap]} {
        if {[catch {set_visibility $cap 1}] || ![get_visibility $cap]} {
            call_method this rm197_bed_log BED_SHOW_RETRY $bed $role cap
            return 0
        }
    }
    set rm197_bed_hidden {}
    call_method this rm197_bed_log BED_SHOW $bed $role $reason
    return 1
}
method rm197_bed_check {} {
    global rm197_bed_hidden current_workplace sparetime_current_place_ref sparetime_fun_mode
    if {![info exists rm197_bed_hidden] || [llength $rm197_bed_hidden]!=5} {return}
    set bed [lindex $rm197_bed_hidden 0];set role [lindex $rm197_bed_hidden 1]
    set active 0
    if {[obj_valid $bed] && [get_objclass $bed]=="Bordell"} {
        catch {set active [call_method $bed rm197_bed_active [get_ref this] $role]}
    }
    if {!$active} {call_method this rm197_bed_show $bed inactive_bed;return}
    set state [state_get this]
    if {$role=="worker"} {
        if {$state!="work_dispatch" || ![info exists current_workplace] || $current_workplace!=$bed} {call_method this rm197_bed_show $bed worker_left}
    } else {
        if {$state!="sparetime_dispatch" || ![info exists sparetime_current_place_ref] || $sparetime_current_place_ref!=$bed || ![info exists sparetime_fun_mode] || $sparetime_fun_mode!="sex"} {call_method this rm197_bed_show $bed guest_left}
    }
}
method get_muetze_ref {} {
$end

$start
$replace
method rm197_bed_log {event bed role reason} {
$with
method rm197_bed_log {event bed role reason} {
    if {[catch {expr {[file exists RevisedMorale_DIAGNOSTICS_ON.txt] || [file exists Data/RevisedMorale_DIAGNOSTICS_ON.txt]}} rm_release_diag] || !$rm_release_diag} {return}
$end
