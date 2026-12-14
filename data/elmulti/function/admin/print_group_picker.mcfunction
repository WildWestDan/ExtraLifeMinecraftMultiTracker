$data modify storage elmulti:temp gms.entry set from storage elmulti:global data.milestones[$(idx)]
$data modify storage elmulti:temp gms.entry.trig set value $(trig)
$data modify storage elmulti:temp gms.entry.num set value $(num)
function elmulti:admin/send_group_tellraw with storage elmulti:temp gms.entry