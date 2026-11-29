# /function minted_coins:admin/owner_remove {bank:B,uuid:[I;…]}, sent by the owners page of bank B (operators only, like any /function):
# this player no longer owns the bank
execute unless entity @s[type=minecraft:player] run return fail
scoreboard players set @s minted_coins.op 1
$scoreboard players set $target minted_coins.data $(bank)
data remove storage minted_coins:tmp old_owner
$data modify storage minted_coins:tmp old_owner set from storage minted_coins:registry banks[{id:$(bank)}].owners[{uuid:$(uuid)}]
$data remove storage minted_coins:registry banks[{id:$(bank)}].owners[{uuid:$(uuid)}]
execute if data storage minted_coins:tmp old_owner run tellraw @s {translate:"chat.minted_coins.owner.removed",fallback:"✔ %s no longer owns this bank",color:"green",with:[{nbt:"old_owner.name",storage:"minted_coins:tmp",color:"gold"}]}
function minted_coins:admin/owners_page
