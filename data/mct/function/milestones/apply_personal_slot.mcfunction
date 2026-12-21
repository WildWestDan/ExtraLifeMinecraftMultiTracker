$data modify storage mct:temp slot_data set from storage mct:players p$(id).milestones[$(idx)]
$data modify storage mct:temp slot_data.id set value $(id)
$data modify storage mct:temp slot_data.slot set value "$(slot)"
$data modify storage mct:temp slot_data.score set value $(score)

function mct:milestones/write_personal_slot with storage mct:temp slot_data