

$start
$replace
	proc evt_autoprod_pickup_proc {} {
$with
	proc evt_autoprod_pickup_proc {} {
		catch {rm104_worker_trace NATIVE_PICKUP_EVENT [event_get this -subject1]}
$end

$start
$replace
	proc evt_autoprod_pickup_store_proc {} {
$with
	proc evt_autoprod_pickup_store_proc {} {
		catch {rm104_worker_trace NATIVE_STORE_PICKUP_EVENT [event_get this -subject1]}
$end

$start
$replace
		set is_dying 1
		set pos [get_pos this]
$with
		set is_dying 1
		catch {rm104_death_trace DEATH_EVENT [inv_list this]}
		set pos [get_pos this]
$end

$start
$replace
	proc evt_zwerg_attribupdate_proc {} {
$with
	proc evt_zwerg_attribupdate_proc {} {
        catch {rm111_f9_watch_tick}
$end

$start
$replace
	proc evt_task_dropall_proc {} {
$with
	proc evt_task_dropall_proc {} {
        catch {rm104_death_trace F9_EVENT [inv_list this]}
$end

$start
$replace
	handle_event evt_zwerg_attribupdate {
		evt_zwerg_attribupdate_proc
$with
	handle_event evt_zwerg_attribupdate {
        catch {if {[info exists rm197_bed_hidden] && [llength $rm197_bed_hidden]==5} {call_method this rm197_bed_check}}
		evt_zwerg_attribupdate_proc
$end
