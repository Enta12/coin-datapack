# Adds the button text in coins:temp ui.p to the list in ui.s.
data modify storage coins:temp ui.c set value {}
data modify storage coins:temp ui.c.s set from storage coins:temp ui.s
data modify storage coins:temp ui.c.p set from storage coins:temp ui.p
function coins:ui/append2 with storage coins:temp ui.c
