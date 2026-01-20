--[[
	RarityModule - Handles rarity calculations with weighted chances
	
	Example usage:
	local RarityModule = require(game.ReplicatedStorage.RarityModule)
	local rarity = RarityModule.getRarity()
	print(rarity.name, rarity.color)
]]

local RarityModule = {}

-- Define rarities with their chances (1 in X)
-- Lower odds value = more common
RarityModule.Rarities = {
	{
		name = "Common",
		color = Color3.fromRGB(255, 255, 255), -- White
		odds = 1, -- 1 in 1 (guaranteed if no other rarity)
		displayOdds = "1 in 2"
	},
	{
		name = "Uncommon",
		color = Color3.fromRGB(85, 255, 85), -- Light Green
		odds = 5, -- 1 in 5
		displayOdds = "1 in 5"
	},
	{
		name = "Rare",
		color = Color3.fromRGB(85, 170, 255), -- Blue
		odds = 20, -- 1 in 20
		displayOdds = "1 in 20"
	},
	{
		name = "Epic",
		color = Color3.fromRGB(170, 85, 255), -- Purple
		odds = 50, -- 1 in 50
		displayOdds = "1 in 50"
	},
	{
		name = "Legendary",
		color = Color3.fromRGB(255, 170, 0), -- Orange
		odds = 100, -- 1 in 100
		displayOdds = "1 in 100"
	},
	{
		name = "Mythical",
		color = Color3.fromRGB(255, 85, 255), -- Pink
		odds = 300, -- 1 in 300
		displayOdds = "1 in 300"
	},
	{
		name = "Divine",
		color = Color3.fromRGB(255, 215, 0), -- Gold
		odds = 1000, -- 1 in 1000
		displayOdds = "1 in 1,000"
	},
	{
		name = "Celestial",
		color = Color3.fromRGB(0, 255, 255), -- Cyan
		odds = 5000, -- 1 in 5000
		displayOdds = "1 in 5,000"
	}
}

-- Function to get a random rarity based on weighted chances
function RarityModule.getRarity()
	-- Sort rarities by odds (highest to lowest) to check rarest first
	local sortedRarities = {}
	for _, rarity in ipairs(RarityModule.Rarities) do
		table.insert(sortedRarities, rarity)
	end
	
	table.sort(sortedRarities, function(a, b)
		return a.odds > b.odds
	end)
	
	-- Roll for each rarity from rarest to most common
	for _, rarity in ipairs(sortedRarities) do
		local roll = math.random(1, rarity.odds)
		if roll == 1 then
			return rarity
		end
	end
	
	-- Fallback to Common if somehow nothing was selected
	return RarityModule.Rarities[1]
end

-- Function to get all rarities info for display
function RarityModule.getAllRarities()
	return RarityModule.Rarities
end

return RarityModule
