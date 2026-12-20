# First load: default bank settings. Every value can be edited from the Copper Panel.
# values: value of one coin of each type, in copper. mint.total: value created per session. mint.server: part that goes to the server vault (the rest goes to the admin).
data modify storage coins:bank config set value {values:{copper:1,copper_exposed:1,copper_weathered:1,copper_oxidized:1,iron:10,gold:100,diamond:1000},mint:{total:5000,server:3000},gift:{count:10,type:"gold"},tiers:[{min:1000,type:"iron",count:5},{min:5000,type:"iron",count:25}]}
data modify storage coins:bank kinds set value {}
data modify storage coins:bank order set value []
data modify storage coins:bank log set value []
data modify storage coins:bank bonus_version set value 0
