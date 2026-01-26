# Delete all characters before seeding dev character
# Character.delete_all
dev = Character.find_or_create_by!(
	wallet_address: '0x7cf9fb9c82ed6d5abf0326b98332fa172242cfb9'
) do |c|
	c.character_name = 'Patchara.DEV'
	c.balance = 6_651_630_177
end

# Add 5 fake accounts for leaderboard demo
fake_accounts = [
	{ name: 'Alice',   wallet: '0x1111111111111111111111111111111111111111', balance: 1234 },
	{ name: 'Charlie', wallet: '0x3333333333333333333333333333333333333333', balance: 99 },
	{ name: 'Tomas',     wallet: '0x5555555555555555555555555555555555555555', balance: 404  }
]

fake_accounts.each do |acc|
    Character.find_or_create_by!(wallet_address: acc[:wallet]) do |c|
        c.character_name = acc[:name]
        c.balance = acc[:balance]
    end
