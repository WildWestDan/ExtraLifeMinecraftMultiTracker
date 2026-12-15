$data modify storage mmt:temp slot_data set from storage mmt:players p$(id).milestones[$(idx)]
$data modify storage mmt:temp slot_data.id set value $(id)
$data modify storage mmt:temp slot_data.slot set value "$(slot)"
$data modify storage mmt:temp slot_data.score set value $(score)

function mmt:milestones/write_personal_slot with storage mmt:temp slot_data