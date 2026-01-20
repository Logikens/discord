# 🎲 Roblox Rarity Clicker Game

A fun clicking game for Roblox Studio where players click a button to receive random rarities with different probability odds!

## ✨ Features

- **8 Different Rarities** ranging from Common to Celestial
- **Weighted Probability System** - Each rarity has specific odds (e.g., 1 in 300, 1 in 1000)
- **Beautiful GUI** with color-coded rarities
- **Real-time Statistics** tracking total clicks and rarity distribution
- **Smooth Animations** for button clicks and rarity reveals
- **Percentage Tracking** to see your luck over time

## 🎯 Rarity List

| Rarity | Color | Odds | Chance |
|--------|-------|------|--------|
| Common | White | 1 in 2 | ~50% |
| Uncommon | Light Green | 1 in 5 | ~20% |
| Rare | Blue | 1 in 20 | ~5% |
| Epic | Purple | 1 in 50 | ~2% |
| Legendary | Orange | 1 in 100 | ~1% |
| Mythical | Pink | 1 in 300 | ~0.33% |
| Divine | Gold | 1 in 1,000 | ~0.1% |
| Celestial | Cyan | 1 in 5,000 | ~0.02% |

## 📦 Installation

### Method 1: Using Roblox Studio (Recommended)

1. **Open Roblox Studio** and create a new place or open an existing one

2. **Create the Module in ReplicatedStorage:**
   - In the Explorer panel, find `ReplicatedStorage`
   - Right-click on `ReplicatedStorage` → Insert Object → ModuleScript
   - Rename the ModuleScript to `RarityModule`
   - Copy the contents of [`src/RarityModule.lua`](src/RarityModule.lua) into this module

3. **Create the Client Script:**
   - In the Explorer panel, find `StarterPlayer` → `StarterPlayerScripts`
   - Right-click on `StarterPlayerScripts` → Insert Object → LocalScript
   - Rename it to `RarityClickerScript` (or any name you prefer)
   - Copy the contents of [`src/ClientScript.lua`](src/ClientScript.lua) into this LocalScript

4. **Test the game:**
   - Click the Play button in Roblox Studio
   - The GUI should appear on your screen
   - Start clicking the button to get rarities!

### Method 2: File Import

1. Download both Lua files from the `src` folder
2. In Roblox Studio, use the "Insert from File" option to import the scripts
3. Place `RarityModule.lua` in `ReplicatedStorage`
4. Place `ClientScript.lua` in `StarterPlayer` → `StarterPlayerScripts`

## 🎮 How to Play

1. **Launch the game** in Roblox Studio or publish it to Roblox
2. **Click the "CLICK ME!" button** to roll for a rarity
3. **Watch the result** appear with the rarity name and color
4. **Track your statistics** in the panel below showing:
   - Total number of clicks
   - Count of each rarity obtained
   - Percentage distribution
   - Expected odds for each rarity

## 🛠️ Customization

### Adding New Rarities

Edit the `RarityModule.Rarities` table in [`RarityModule.lua`](src/RarityModule.lua):

```lua
{
    name = "Your Rarity Name",
    color = Color3.fromRGB(255, 0, 0), -- RGB color
    odds = 10000, -- 1 in 10,000 chance
    displayOdds = "1 in 10,000"
}
```

### Changing Existing Odds

Modify the `odds` value in the rarity table. For example, to make Mythical more common:

```lua
{
    name = "Mythical",
    color = Color3.fromRGB(255, 85, 255),
    odds = 100, -- Changed from 300 to 100
    displayOdds = "1 in 100" -- Update display text too
}
```

### Customizing GUI Appearance

In [`ClientScript.lua`](src/ClientScript.lua), modify the `createGui()` function:

- Change colors: Modify `Color3.fromRGB(r, g, b)` values
- Adjust sizes: Edit `UDim2.new()` values
- Modify positions: Change the `Position` properties
- Update fonts: Change `Font` enum values

## 📊 How the Probability System Works

The game uses a **tiered probability system**:

1. The system rolls from **rarest to most common**
2. For each rarity, it generates a random number between 1 and the odds value
3. If the roll equals 1, that rarity is selected
4. If no rarity is selected (very rare), it defaults to Common

**Example:** When you click:
- First, rolls 1-5000 for Celestial (must hit 1)
- If missed, rolls 1-1000 for Divine (must hit 1)
- Continues down the list...
- Finally checks Common (1 in 2)

This ensures rarer items are truly rare while common items appear frequently!

## 🔧 Troubleshooting

**GUI doesn't appear:**
- Make sure `ClientScript.lua` is in `StarterPlayerScripts`
- Check the Output window for errors
- Verify that `RarityModule` exists in `ReplicatedStorage`

**Errors in Output:**
- Ensure both scripts are copied completely
- Check that the module is named exactly `RarityModule`
- Verify all code is valid Lua syntax

**Stats not updating:**
- Make sure you're clicking the button (not just the frame)
- Check that the LocalScript is running (should see no errors)

## 📝 Technical Details

**Files Structure:**
```
roblox-rarity-game/
├── src/
│   ├── RarityModule.lua      # Module handling rarity calculations
│   └── ClientScript.lua      # LocalScript for GUI and game logic
└── README.md                 # This file
```

**Script Locations in Roblox:**
- `RarityModule.lua` → `game.ReplicatedStorage.RarityModule`
- `ClientScript.lua` → `game.StarterPlayer.StarterPlayerScripts.RarityClickerScript`

## 🤝 Contributing

Feel free to customize and expand this game! Some ideas:
- Add sound effects for different rarities
- Create particle effects for rare items
- Add a leaderboard system
- Implement save data to track lifetime stats
- Add achievements for getting certain rarities
- Create multipliers or boost items

## 📜 License

This Roblox game is provided as-is for educational and entertainment purposes.

## 🎨 Credits

Created as a rarity clicking game for Roblox Studio with a weighted probability system similar to popular loot box mechanics.

---

**Enjoy the game and may RNG be in your favor!** 🍀
