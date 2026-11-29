# $action = 2..6, or 1300000 / 1400000 / 1500000 + id: the lists of the menu and their pages (see minted_coins:admin/dispatch)
execute if score $action minted_coins.data matches 2 run scoreboard players set @s minted_coins.list_page 0
execute if score $action minted_coins.data matches 2 run return run function minted_coins:admin/list
execute if score $action minted_coins.data matches 6 run return run function minted_coins:admin/list
execute if score $action minted_coins.data matches 3 if score @s minted_coins.view matches 2..3 run scoreboard players add @s minted_coins.view_page 1
execute if score $action minted_coins.data matches 3 unless score @s minted_coins.view matches 2..3 run scoreboard players add @s minted_coins.list_page 1
execute if score $action minted_coins.data matches 4 if score @s minted_coins.view matches 2..3 run scoreboard players remove @s minted_coins.view_page 1
execute if score $action minted_coins.data matches 4 unless score @s minted_coins.view matches 2..3 run scoreboard players remove @s minted_coins.list_page 1
execute if score $action minted_coins.data matches 3..5 run return run function minted_coins:admin/view_show
scoreboard players operation $target minted_coins.data = $action minted_coins.data
execute if score $action minted_coins.data matches 1500001..1599999 run scoreboard players remove $target minted_coins.data 1500000
execute if score $action minted_coins.data matches 1500001..1599999 run return run function minted_coins:admin/owners_page
execute if score $action minted_coins.data matches 1300001..1399999 run scoreboard players remove $target minted_coins.data 1300000
execute if score $action minted_coins.data matches 1300001..1399999 run scoreboard players set @s minted_coins.view 2
execute if score $action minted_coins.data matches 1400001..1499999 run scoreboard players remove $target minted_coins.data 1400000
execute if score $action minted_coins.data matches 1400001..1499999 run scoreboard players set @s minted_coins.view 3
scoreboard players operation @s minted_coins.view_id = $target minted_coins.data
scoreboard players set @s minted_coins.view_page 0
function minted_coins:admin/view_show
