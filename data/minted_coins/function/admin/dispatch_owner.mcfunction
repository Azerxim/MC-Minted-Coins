# minted_coins:admin/dispatch, for an owner of a bank who is not an operator: they see their banks, place and remove their
# mints and exchange offices (with the default settings) and remove their shops; every page checks that they own the bank
execute if score $action minted_coins.data matches 1 run scoreboard players set @s minted_coins.list_page 0
execute if score $action minted_coins.data matches 1 run return run function minted_coins:admin/list
execute if score $action minted_coins.data matches 2..6 run return run function minted_coins:admin/view
execute if score $action minted_coins.data matches 600001..699999 run scoreboard players operation $target minted_coins.data = $action minted_coins.data
execute if score $action minted_coins.data matches 600001..699999 run scoreboard players remove $target minted_coins.data 600000
execute if score $action minted_coins.data matches 600001..699999 run return run function minted_coins:admin/bank_page
execute if score $action minted_coins.data matches 1300001..1499999 run return run function minted_coins:admin/view
execute if score $action minted_coins.data matches 300001..399999 run return run function minted_coins:admin/owner_mint_remove
execute if score $action minted_coins.data matches 900001..999999 run return run function minted_coins:admin/owner_mint_new
execute if score $action minted_coins.data matches 1000001..1099999 run return run function minted_coins:admin/owner_exchange_new
execute if score $action minted_coins.data matches 1200001..1299999 run return run function minted_coins:admin/owner_shop_remove
tellraw @s {translate:"chat.minted_coins.operators_only",fallback:"Only operators can do this.",color:"red"}
