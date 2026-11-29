# after minted_coins:admin/paginate and the buttons of the page: when there is more than one page, writes "Page X / Y" in the
# body of minted_coins:tmp list (a list) and appends the previous / next page buttons (trigger 4 / 3) to its actions
execute unless score $pages minted_coins.data matches 2.. run return 0
data modify storage minted_coins:tmp pager set value {type:"minecraft:plain_message",width:300,contents:{translate:"dialog.minted_coins.page",fallback:"Page %s / %s",with:[0,0],color:"dark_gray"}}
scoreboard players operation $shown minted_coins.data = $page minted_coins.data
scoreboard players add $shown minted_coins.data 1
execute store result storage minted_coins:tmp pager.contents.with[0] int 1 run scoreboard players get $shown minted_coins.data
execute store result storage minted_coins:tmp pager.contents.with[1] int 1 run scoreboard players get $pages minted_coins.data
data modify storage minted_coins:tmp list.body append from storage minted_coins:tmp pager
execute if score $page minted_coins.data matches 1.. run data modify storage minted_coins:tmp list.actions append value {label:{translate:"dialog.minted_coins.page.previous",fallback:"◀ Previous page"},width:300,action:{type:"minecraft:run_command",command:"trigger minted_coins.mint.menu set 4"}}
execute if score $page minted_coins.data < $last minted_coins.data run data modify storage minted_coins:tmp list.actions append value {label:{translate:"dialog.minted_coins.page.next",fallback:"Next page ▶"},width:300,action:{type:"minecraft:run_command",command:"trigger minted_coins.mint.menu set 3"}}
