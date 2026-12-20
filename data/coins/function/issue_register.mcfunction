$data modify storage coins:bank kinds.$(key) set value {portrait:"$(portrait)",type:"$(type)",value:$(value),supply:$(supply),vault:$(vault),deposits:0}
$function coins:bank/grp_set {key:"$(key)"}
$data modify storage coins:bank order append value "$(key)"
$data modify storage coins:bank log append value {event:"issue",key:"$(key)",supply:$(supply),vault:$(vault),admin:$(admin)}
$data modify storage coins:temp give set value {count:$(admin),portrait:"$(portrait)",type:"$(type)"}
function coins:give with storage coins:temp give
$tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Issued $(supply) coins of $(portrait) $(type): $(vault) to the server vault, $(admin) to you.","color":"white"}]
