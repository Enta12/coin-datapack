$data modify storage coins:bank kinds.$(key) set value {portrait:"$(portrait)",type:"$(type)",value:$(value),supply:$(supply),vault:0,deposits:0}
$data modify storage coins:bank order append value "$(key)"
$data modify storage coins:bank log append value {event:"adopt",key:"$(key)",supply:$(supply)}
$scoreboard objectives add coins.b.$(key) dummy
$tellraw @s [{"text":"[Bank] ","color":"gold","bold":true},{"text":"Registered $(supply) existing $(portrait) $(type) coins. Players can now deposit them.","color":"white"}]
