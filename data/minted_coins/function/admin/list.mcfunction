# shows the banks list dialog at the page of the player (minted_coins.list_page): one button per bank, each opening its page.
# An operator sees every bank, an owner only theirs.
scoreboard players set @s minted_coins.view 1
execute store result score $op minted_coins.data run scoreboard players get @s minted_coins.op
data modify storage minted_coins:tmp queue set value []
execute if score $op minted_coins.data matches 1 run data modify storage minted_coins:tmp queue set from storage minted_coins:registry banks
data modify storage minted_coins:tmp me set value {}
data modify storage minted_coins:tmp me.uuid set from entity @s UUID
execute unless score $op minted_coins.data matches 1 run function minted_coins:admin/owner_banks with storage minted_coins:tmp me
execute unless data storage minted_coins:tmp queue[0] if score $op minted_coins.data matches 1 run return run dialog show @s minted_coins:list_empty
execute unless data storage minted_coins:tmp queue[0] run return run tellraw @s {translate:"chat.minted_coins.no_bank_owned",fallback:"You no longer own any bank.",color:"red"}
data modify storage minted_coins:tmp list set value {type:"minecraft:multi_action",title:[{text:""},{translate:"dialog.minted_coins.icon.gold",fallback:"",font:"minted_coins:dialog",color:"white",shadow_color:0},{translate:"dialog.minted_coins.list.title",fallback:"Banks",color:"gold"}],body:[{type:"minecraft:plain_message",width:300,contents:{translate:"dialog.minted_coins.list.body",fallback:"Choose a bank to see its mints, its shops and its settings.",color:"gray"}}],actions:[],columns:1,exit_action:{label:{translate:"gui.back",fallback:"Back"},action:{type:"minecraft:show_dialog",dialog:"minted_coins:menu"}},pause:false}
execute unless score $op minted_coins.data matches 1 run data modify storage minted_coins:tmp list.exit_action set value {label:{translate:"dialog.minted_coins.close",fallback:"Close"}}
execute store result score $page minted_coins.data run scoreboard players get @s minted_coins.list_page
function minted_coins:admin/paginate
scoreboard players operation @s minted_coins.list_page = $page minted_coins.data
function minted_coins:admin/list_next
function minted_coins:admin/paginate_nav
data modify storage minted_coins:tmp show.dialog set from storage minted_coins:tmp list
function minted_coins:admin/show with storage minted_coins:tmp show
