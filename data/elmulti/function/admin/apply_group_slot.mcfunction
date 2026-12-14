$data modify storage elmulti:temp gslot set from storage elmulti:global data.milestones[$(idx)]
$data modify storage elmulti:temp gslot.slot set value "$(slot)"
$data modify storage elmulti:temp gslot.score set value $(score)
function elmulti:admin/write_group_slot with storage elmulti:temp gslot