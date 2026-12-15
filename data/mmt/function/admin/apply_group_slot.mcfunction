$data modify storage mmt:temp gslot set from storage mmt:global data.milestones[$(idx)]
$data modify storage mmt:temp gslot.slot set value "$(slot)"
$data modify storage mmt:temp gslot.score set value $(score)
function mmt:admin/write_group_slot with storage mmt:temp gslot