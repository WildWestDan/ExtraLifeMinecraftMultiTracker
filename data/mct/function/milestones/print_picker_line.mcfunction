$data modify storage mct:temp ms.entry set from storage mct:players p$(id).milestones[$(idx)]
$data modify storage mct:temp ms.entry.trig set value $(trig)
$data modify storage mct:temp ms.entry.num set value $(num)
function mct:milestones/send_picker_tellraw with storage mct:temp ms.entry