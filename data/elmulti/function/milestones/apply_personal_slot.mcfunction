$data modify storage elmulti:temp slot_data set from storage elmulti:players p$(id).milestones[$(idx)]
$data modify storage elmulti:temp slot_data.id set value $(id)
$data modify storage elmulti:temp slot_data.slot set value "$(slot)"
$data modify storage elmulti:temp slot_data.score set value $(score)

function elmulti:milestones/write_personal_slot with storage elmulti:temp slot_data