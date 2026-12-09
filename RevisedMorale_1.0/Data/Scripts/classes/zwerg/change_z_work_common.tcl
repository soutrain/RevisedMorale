$start
$replace
proc prod_autopack {prodplace} {
	global current_workplace current_worklist
$with
proc prod_autopack {prodplace} {
	global current_workplace current_worklist
	catch {rm155_pack_trace assigned $prodplace}
$end

$start
$replace
proc prod_builddown {item} {
	if {![obj_valid $item]} {
$with
proc prod_builddown {item} {
	catch {rm155_pack_trace builddown_enter $item}
	if {![obj_valid $item]} {
$end

$start
$replace
proc prod_builddown_rep {item} {
	global tttgain_buildup
$with
proc prod_builddown_rep {item} {
	global tttgain_buildup
	catch {rm155_pack_trace builddown_step $item}
$end


$start
$replace
proc prod_transfertoprod {item prodplace pos} {
	global current_lock_obj
$with
proc prod_transfertoprod {item prodplace pos} {
	global current_lock_obj
	catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log TRANSFER_BEFORE [get_ref this] $prodplace $item [list target $pos]}}
$end

$start
$replace
	set_pos $item $pos
	if {$item==$current_lock_obj} {
$with
	set_pos $item $pos
	catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log TRANSFER_AFTER [get_ref this] $prodplace $item [list target $pos]}}
	if {$item==$current_lock_obj} {
$end

$start
$replace
proc prod_bringtoprod {item prodplace} {
	if {[check_method
$with
proc prod_bringtoprod {item prodplace} {
	catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log BRING_ENTER [get_ref this] $prodplace $item {}}}
	if {[check_method
$end

$start
$replace
				log "itempos not found! - prod_bringtoprod"
$with
				catch {if {[get_objclass $item]=="Bier"} {rm112_beer_log NO_DELIVERY_POSITION [get_ref this] $prodplace $item $itempos}}
				log "itempos not found! - prod_bringtoprod"
$end
