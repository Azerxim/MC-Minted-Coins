# $action = 1200000 + id, from an owner: removes the shop if one of their banks issued its licence
scoreboard players operation $target minted_coins.data = $action minted_coins.data
scoreboard players remove $target minted_coins.data 1200000
data remove storage minted_coins:tmp shop
data modify storage minted_coins:tmp args set value {}
execute store result storage minted_coins:tmp args.id int 1 run scoreboard players get $target minted_coins.data
function minted_coins:shop/load with storage minted_coins:tmp args
execute unless data storage minted_coins:tmp shop run return run tellraw @s {translate:"chat.minted_coins.shop.unknown",fallback:"Unknown shop.",color:"red"}
execute store result score $target minted_coins.data run data get storage minted_coins:tmp shop.bank
execute unless function minted_coins:admin/owns_target run return run tellraw @s {translate:"chat.minted_coins.operators_only",fallback:"Only operators can do this.",color:"red"}
function minted_coins:admin/shop_remove
