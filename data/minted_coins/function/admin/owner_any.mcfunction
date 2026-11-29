# {uuid}: the number of banks this player owns
$return run execute if data storage minted_coins:registry banks[{owners:[{uuid:$(uuid)}]}]
