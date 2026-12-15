$data modify storage mmt:temp gms.entry set from storage mmt:global data.milestones[$(idx)]
$data modify storage mmt:temp gms.entry.trig set value $(trig)
$data modify storage mmt:temp gms.entry.num set value $(num)
function mmt:admin/send_group_tellraw with storage mmt:temp gms.entry