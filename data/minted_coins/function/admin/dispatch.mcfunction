# trigger values:
#   1            open the menu (an owner who is not an operator: the list of their banks)
#   2            show the banks list, from its first page
#   3 / 4        next / previous page of the list shown
#   5            show the list shown again, at the same page
#   6            show the banks list again, at the same page
#   100000 + id  teleport to a mint
#   300000 + id  remove a mint
#   500000 + id  edit a mint
#   600000 + id  show the page of a bank
#   700000 + id  edit a bank
#   800000 + id  remove a bank and its mints
#   900000 + id  new mint of a bank
#   1000000 + id new exchange office of a bank
#   1100000 + id teleport to a shop
#   1200000 + id remove a shop
#   1300000 + id show the mints and exchange offices of a bank
#   1400000 + id show the shops of a bank
#   1500000 + id show the owners of a bank
# Operators can do everything. The owners of a bank (minted_coins:admin/owner_add) see it, place and remove its mints and
# exchange offices (with the default settings) and remove its shops: minted_coins:admin/dispatch_owner.
scoreboard players operation $action minted_coins.data = @s minted_coins.mint.menu
scoreboard players set @s minted_coins.mint.menu 0
execute store result score $op minted_coins.data run scoreboard players get @s minted_coins.op
data modify storage minted_coins:tmp me set value {}
data modify storage minted_coins:tmp me.uuid set from entity @s UUID
execute store result score $owner minted_coins.data run function minted_coins:admin/owner_any with storage minted_coins:tmp me
execute unless score $op minted_coins.data matches 1 unless score $owner minted_coins.data matches 1.. run return run tellraw @s {translate:"chat.minted_coins.not_operator",fallback:"Only operators and bank owners can open the Minted Coins menu. An operator opens it once with /function minted_coins:mint/menu; after that, /trigger minted_coins.mint.menu is enough.",color:"red"}
execute unless score $op minted_coins.data matches 1 run return run function minted_coins:admin/dispatch_owner
execute if score $action minted_coins.data matches 1 run return run dialog show @s minted_coins:menu
execute if score $action minted_coins.data matches 2..6 run return run function minted_coins:admin/view
execute if score $action minted_coins.data matches 100001..199999 run return run function minted_coins:admin/goto
execute if score $action minted_coins.data matches 300001..399999 run return run function minted_coins:admin/mint_remove
execute if score $action minted_coins.data matches 500001..599999 run return run function minted_coins:admin/mint_edit_ask
execute if score $action minted_coins.data matches 600001..699999 run scoreboard players operation $target minted_coins.data = $action minted_coins.data
execute if score $action minted_coins.data matches 600001..699999 run scoreboard players remove $target minted_coins.data 600000
execute if score $action minted_coins.data matches 600001..699999 run return run function minted_coins:admin/bank_page
execute if score $action minted_coins.data matches 700001..799999 run return run function minted_coins:admin/bank_edit_ask
execute if score $action minted_coins.data matches 800001..899999 run return run function minted_coins:admin/bank_remove
execute if score $action minted_coins.data matches 900001..999999 run return run function minted_coins:admin/mint_new
execute if score $action minted_coins.data matches 1000001..1099999 run return run function minted_coins:admin/exchange_new
execute if score $action minted_coins.data matches 1100001..1199999 run return run function minted_coins:admin/shop_goto
execute if score $action minted_coins.data matches 1200001..1299999 run return run function minted_coins:admin/shop_remove
execute if score $action minted_coins.data matches 1300001..1599999 run return run function minted_coins:admin/view
