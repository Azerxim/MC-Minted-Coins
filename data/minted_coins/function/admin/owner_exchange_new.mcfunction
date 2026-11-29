# $action = 1000000 + id, from an owner: places an exchange office of their bank 2 blocks in front of them, with the default
# rate of the new exchange office dialog (10 coins given, 9 given back) and every other bank as a partner
scoreboard players operation $target minted_coins.data = $action minted_coins.data
scoreboard players remove $target minted_coins.data 1000000
execute unless function minted_coins:admin/owns_target run return run tellraw @s {translate:"chat.minted_coins.operators_only",fallback:"Only operators can do this.",color:"red"}
execute store success score $ok minted_coins.data run function minted_coins:admin/select_bank
execute unless score $ok minted_coins.data matches 1 run return fail
function minted_coins:admin/defaults
data modify storage minted_coins:tmp bank set from storage minted_coins:tmp entry
data modify storage minted_coins:tmp partners set value []
data modify storage minted_coins:tmp partners append from storage minted_coins:registry banks[].id
function minted_coins:exchange/clean
execute unless data storage minted_coins:tmp partners[0] run return run tellraw @s {translate:"dialog.minted_coins.exchange_form.alone",fallback:"There is no other bank yet: create one first, then tick it here.",color:"red"}
data modify storage minted_coins:tmp mint set value {kind:"exchange",give:10,back:9,name:{translate:"name.minted_coins.default_exchange",fallback:"Exchange office of %s",with:[]}}
data modify storage minted_coins:tmp mint.bank set from storage minted_coins:tmp bank.id
data modify storage minted_coins:tmp mint.partners set from storage minted_coins:tmp partners
data modify storage minted_coins:tmp mint.name.with append from storage minted_coins:tmp bank.name
function minted_coins:mint/create
