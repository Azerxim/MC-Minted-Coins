# as the player, with their selected shop in minted_coins:tmp shop: shows or hides its name above its merchant
# (shop.show_name; hidden by default), saves the shop and applies it to its villager when loaded; unloaded ones follow
# at their next check
execute store success score $shown minted_coins.data if data storage minted_coins:tmp shop{show_name:1b}
execute if score $shown minted_coins.data matches 1 run data remove storage minted_coins:tmp shop.show_name
execute if score $shown minted_coins.data matches 0 run data modify storage minted_coins:tmp shop.show_name set value 1b
function minted_coins:shop/save with storage minted_coins:tmp shop
scoreboard players operation $sel minted_coins.data = @s minted_coins.shop_sel
execute as @e[type=minecraft:villager,tag=minted_coins.shop] if score @s minted_coins.id = $sel minted_coins.data run function minted_coins:shop/name_visible
