# shows the page of bank $target: its rates, then a button for its mints and exchange offices, one for its shops and, for an
# operator, Owners…, Edit bank… and Remove bank…. The lists have their own pages (minted_coins:admin/mints_page, shops_page).
execute store success score $ok minted_coins.data run function minted_coins:admin/select_bank
execute unless score $ok minted_coins.data matches 1 run return fail
execute unless function minted_coins:admin/allowed run return run tellraw @s {translate:"chat.minted_coins.operators_only",fallback:"Only operators can do this.",color:"red"}
function minted_coins:admin/defaults
data modify storage minted_coins:tmp rates_of set from storage minted_coins:tmp entry
function minted_coins:mint/rates with storage minted_coins:tmp rates_of
function minted_coins:admin/join_rates
# trigger values of the page and its buttons, and the number of mints, shops and owners
data modify storage minted_coins:tmp page set value {}
data modify storage minted_coins:tmp page.id set from storage minted_coins:tmp entry.id
execute store result score $value minted_coins.data run data get storage minted_coins:tmp entry.id
scoreboard players add $value minted_coins.data 600000
execute store result storage minted_coins:tmp page.page int 1 run scoreboard players get $value minted_coins.data
scoreboard players add $value minted_coins.data 100000
execute store result storage minted_coins:tmp page.edit int 1 run scoreboard players get $value minted_coins.data
scoreboard players add $value minted_coins.data 100000
execute store result storage minted_coins:tmp page.remove int 1 run scoreboard players get $value minted_coins.data
scoreboard players add $value minted_coins.data 500000
execute store result storage minted_coins:tmp page.mints int 1 run scoreboard players get $value minted_coins.data
scoreboard players add $value minted_coins.data 100000
execute store result storage minted_coins:tmp page.shops int 1 run scoreboard players get $value minted_coins.data
scoreboard players add $value minted_coins.data 100000
execute store result storage minted_coins:tmp page.owners int 1 run scoreboard players get $value minted_coins.data
function minted_coins:admin/bank_page_counts with storage minted_coins:tmp page
execute store result storage minted_coins:tmp page.owners_count int 1 if data storage minted_coins:tmp entry.owners[]
function minted_coins:admin/bank_page_dialog with storage minted_coins:tmp page
data modify storage minted_coins:tmp list.title[2].with append from storage minted_coins:tmp entry.name
data modify storage minted_coins:tmp list.body[0].contents.with append from storage minted_coins:tmp joined
# an owner who is not an operator sees the lists only
execute unless score $op minted_coins.data matches 1 run data remove storage minted_coins:tmp list.actions[4]
execute unless score $op minted_coins.data matches 1 run data remove storage minted_coins:tmp list.actions[3]
execute unless score $op minted_coins.data matches 1 run data remove storage minted_coins:tmp list.actions[2]
execute if score $op minted_coins.data matches 1 run data modify storage minted_coins:tmp list.actions[4].action.dialog.body.contents.with append from storage minted_coins:tmp entry.name
data modify storage minted_coins:tmp show.dialog set from storage minted_coins:tmp list
function minted_coins:admin/show with storage minted_coins:tmp show
