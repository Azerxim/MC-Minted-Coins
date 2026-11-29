# shows the shops whose licence bank @s minted_coins.view_id issued, at the page @s minted_coins.view_page (6 a page),
# one button per shop opening its page
scoreboard players operation $target minted_coins.data = @s minted_coins.view_id
execute store success score $ok minted_coins.data run function minted_coins:admin/select_bank
execute unless score $ok minted_coins.data matches 1 run return run function minted_coins:admin/list
execute unless function minted_coins:admin/allowed run return run function minted_coins:admin/list
scoreboard players set @s minted_coins.view 3
data modify storage minted_coins:tmp page set value {page:5}
data modify storage minted_coins:tmp page.id set from storage minted_coins:tmp entry.id
execute store result score $value minted_coins.data run data get storage minted_coins:tmp entry.id
scoreboard players add $value minted_coins.data 600000
execute store result storage minted_coins:tmp page.bank int 1 run scoreboard players get $value minted_coins.data
function minted_coins:admin/shops_page_dialog with storage minted_coins:tmp page
data modify storage minted_coins:tmp list.title[2].with append from storage minted_coins:tmp entry.name
execute store result score $page minted_coins.data run scoreboard players get @s minted_coins.view_page
function minted_coins:admin/paginate
scoreboard players operation @s minted_coins.view_page = $page minted_coins.data
execute if score $count minted_coins.data matches 0 run data modify storage minted_coins:tmp list.body append value {type:"minecraft:plain_message",width:300,contents:{translate:"dialog.minted_coins.shops.empty",fallback:"No shop yet: players open one with a licence bought from a mint of the bank.",color:"yellow"}}
data modify storage minted_coins:tmp squeue set from storage minted_coins:tmp queue
function minted_coins:admin/bank_page_shop_next
function minted_coins:admin/paginate_nav
data modify storage minted_coins:tmp show.dialog set from storage minted_coins:tmp list
function minted_coins:admin/show with storage minted_coins:tmp show
