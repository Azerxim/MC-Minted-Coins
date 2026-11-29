# {id}: the number of mints and exchange offices (page.mints_count) and of shops (page.shops_count) of bank id
$execute store result storage minted_coins:tmp page.mints_count int 1 if data storage minted_coins:registry mints[{bank:$(id)}]
$execute store result storage minted_coins:tmp page.shops_count int 1 if data storage minted_coins:registry shops[{bank:$(id)}]
