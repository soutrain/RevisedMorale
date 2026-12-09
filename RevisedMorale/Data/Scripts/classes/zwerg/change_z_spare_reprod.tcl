
$start
$replace
	method reprod_checkattribs {} {
		if { !$willing_to_reprod || $sparetime_emergency } {return 0}
$with
	method reprod_checkattribs {} {
        if {[rm192_sleep_pending] || [rm193_food_rescue_active]} {return 0}
		if { !$willing_to_reprod || $sparetime_emergency } {return 0}
$end

$start
$replace
        if {[rm192_sleep_pending] || [rm193_food_rescue_active]} {return 0}
$with
        if {[rm192_sleep_pending] || [rm193_food_rescue_active]} {return 0}
        if {[rm198_disco_min_active] && [get_remaining_sparetime this]>0.0 && [rm198_disco_emergency]==""} {return 0}
$end

$start
$replace
if {[rm198_disco_min_active] && [get_remaining_sparetime this]>0.0 && [rm198_disco_emergency]==""} {return 0}
$with
if {[rm198_disco_min_active] && [rm198_disco_emergency]==""} {return 0}
$end
