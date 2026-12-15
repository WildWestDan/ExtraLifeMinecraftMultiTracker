$data modify storage mmt:temp ms.entry set from storage mmt:players p$(id).milestones[$(idx)]
$data modify storage mmt:temp ms.entry.trig set value $(trig)
$data modify storage mmt:temp ms.entry.num set value $(num)
function mmt:milestones/send_picker_tellraw with storage mmt:temp ms.entry