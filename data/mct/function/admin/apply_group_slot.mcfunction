$data modify storage mct:temp gslot set from storage mct:global data.milestones[$(idx)]
$data modify storage mct:temp gslot.slot set value "$(slot)"
$data modify storage mct:temp gslot.score set value $(score)
function mct:admin/write_group_slot with storage mct:temp gslot