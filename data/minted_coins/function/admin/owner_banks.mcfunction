# {uuid}: minted_coins:tmp queue = the banks this player owns
$data modify storage minted_coins:tmp queue append from storage minted_coins:registry banks[{owners:[{uuid:$(uuid)}]}]
