# {id, bank}: minted_coins:tmp list = the shops list of bank id without its buttons, minted_coins:tmp queue = its shops
$data modify storage minted_coins:tmp list set value {type:"minecraft:multi_action",title:[{text:""},{translate:"dialog.minted_coins.icon.gold",fallback:"",font:"minted_coins:dialog",color:"white",shadow_color:0},{translate:"dialog.minted_coins.shops.title",fallback:"Shops of %s",with:[],color:"gold"}],body:[],actions:[],columns:1,exit_action:{label:{translate:"gui.back",fallback:"Back"},action:{type:"minecraft:run_command",command:"trigger minted_coins.mint.menu set $(bank)"}},pause:false}
data modify storage minted_coins:tmp queue set value []
$data modify storage minted_coins:tmp queue append from storage minted_coins:registry shops[{bank:$(id)}]
