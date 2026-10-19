# /function coins:give {count:10,portrait:"AnyName",type:"netherite"}
# item_model = coins:coin_<portrait en minuscules>_<type>
# Yasuu19 + netherite -> coins:coin_yasuu19_netherite

$data modify storage coins:temp portrait set value "$(portrait)"
$data modify storage coins:temp type set value "$(type)"
$data modify storage coins:temp count set value $(count)
data modify storage coins:temp model set value ""
data modify storage coins:temp rest set from storage coins:temp portrait
function coins:model/build
function coins:give_item with storage coins:temp
