$data modify storage elmulti:temp ms.entry set from storage elmulti:players p$(id).milestones[$(idx)]
$data modify storage elmulti:temp ms.entry.trig set value $(trig)
$data modify storage elmulti:temp ms.entry.num set value $(num)
function elmulti:milestones/send_picker_tellraw with storage elmulti:temp ms.entry