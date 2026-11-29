# shows the owners of bank $target (operators only): one button per owner (to remove them) and Add an owner…
execute store success score $ok minted_coins.data run function minted_coins:admin/select_bank
execute unless score $ok minted_coins.data matches 1 run return fail
data modify storage minted_coins:tmp page set value {d:"$"}
data modify storage minted_coins:tmp page.id set from storage minted_coins:tmp entry.id
execute store result score $value minted_coins.data run data get storage minted_coins:tmp entry.id
scoreboard players add $value minted_coins.data 600000
execute store result storage minted_coins:tmp page.bank int 1 run scoreboard players get $value minted_coins.data
scoreboard players add $value minted_coins.data 900000
execute store result storage minted_coins:tmp page.self int 1 run scoreboard players get $value minted_coins.data
function minted_coins:admin/owners_page_dialog with storage minted_coins:tmp page
data modify storage minted_coins:tmp list.title[2].with append from storage minted_coins:tmp entry.name
execute unless data storage minted_coins:tmp entry.owners[0] run data modify storage minted_coins:tmp list.body append value {type:"minecraft:plain_message",width:300,contents:{translate:"dialog.minted_coins.owners.empty",fallback:"This bank has no owner: only operators manage it.",color:"yellow"}}
data modify storage minted_coins:tmp oqueue set value []
data modify storage minted_coins:tmp oqueue set from storage minted_coins:tmp entry.owners
function minted_coins:admin/owners_page_next
data modify storage minted_coins:tmp list.actions append from storage minted_coins:tmp add_owner
data modify storage minted_coins:tmp show.dialog set from storage minted_coins:tmp list
function minted_coins:admin/show with storage minted_coins:tmp show
