# /function minted_coins:admin/owner_add {bank:B,name:"N"}, sent by the owners page of bank B (operators only, like any /function):
# the online player N becomes an owner of the bank (see minted_coins:admin/dispatch_owner)
execute unless entity @s[type=minecraft:player] run return fail
scoreboard players set @s minted_coins.op 1
$scoreboard players set $target minted_coins.data $(bank)
execute store success score $ok minted_coins.data run function minted_coins:admin/select_bank
execute unless score $ok minted_coins.data matches 1 run return fail
data remove storage minted_coins:tmp new_owner
$execute as @a[name="$(name)",limit=1] run function minted_coins:admin/owner_found
$execute unless data storage minted_coins:tmp new_owner run tellraw @s {translate:"chat.minted_coins.owner.not_found",fallback:"No player called %s is online.",with:["$(name)"],color:"red"}
execute unless data storage minted_coins:tmp new_owner run return run function minted_coins:admin/owners_page
$data modify storage minted_coins:tmp new_owner.name set value "$(name)"
data modify storage minted_coins:tmp check set value {}
data modify storage minted_coins:tmp check.id set from storage minted_coins:tmp entry.id
data modify storage minted_coins:tmp check.uuid set from storage minted_coins:tmp new_owner.uuid
$execute if function minted_coins:admin/owner_check run tellraw @s {translate:"chat.minted_coins.owner.already",fallback:"%s already owns this bank.",with:["$(name)"],color:"yellow"}
execute if function minted_coins:admin/owner_check run return run function minted_coins:admin/owners_page
function minted_coins:admin/owner_append with storage minted_coins:tmp check
$tellraw @s {translate:"chat.minted_coins.owner.added",fallback:"✔ %s now owns the bank %s",color:"green",with:[{text:"$(name)",color:"gold"},{nbt:"entry.name",storage:"minted_coins:tmp",interpret:true,color:"gold"}]}
$execute as @a[name="$(name)",limit=1] run tellraw @s ["",{translate:"chat.minted_coins.owner.welcome",fallback:"You now own the bank %s: you can place and remove its mints and exchange offices.",color:"gold",with:[{nbt:"entry.name",storage:"minted_coins:tmp",interpret:true}]}," ",{translate:"chat.minted_coins.owner.open",fallback:"[Open the menu]",color:"aqua",click_event:{action:"run_command",command:"trigger minted_coins.mint.menu set 1"}}]
function minted_coins:admin/owners_page
