$data modify storage mct:temp gms.entry set from storage mct:global data.milestones[$(idx)]
$data modify storage mct:temp gms.entry.trig set value $(trig)
$data modify storage mct:temp gms.entry.num set value $(num)
function mct:admin/send_group_tellraw with storage mct:temp gms.entry