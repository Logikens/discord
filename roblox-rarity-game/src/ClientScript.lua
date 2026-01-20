--[[
	ClientScript - Main client-side script for the rarity clicking game
	Place this as a LocalScript in StarterPlayer > StarterPlayerScripts
	or StarterGui
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Wait for RarityModule to be available
local RarityModule = ReplicatedStorage:WaitForChild("RarityModule")
local RarityModuleScript = require(RarityModule)

-- Statistics tracking
local stats = {
	totalClicks = 0,
	rarities = {}
}

-- Initialize stats for each rarity
for _, rarity in ipairs(RarityModuleScript.getAllRarities()) do
	stats.rarities[rarity.name] = 0
end

-- Create the main GUI
local function createGui()
	-- Create ScreenGui
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "RarityClickerGui"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = playerGui
	
	-- Create main frame
	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainFrame"
	mainFrame.Size = UDim2.new(0, 400, 0, 500)
	mainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
	mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	mainFrame.BorderSizePixel = 2
	mainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
	mainFrame.Parent = screenGui
	
	-- Add UI corner
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = mainFrame
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.Size = UDim2.new(1, 0, 0, 50)
	title.Position = UDim2.new(0, 0, 0, 0)
	title.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	title.BorderSizePixel = 0
	title.Text = "🎲 Rarity Clicker Game"
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.TextSize = 24
	title.Font = Enum.Font.GothamBold
	title.Parent = mainFrame
	
	local titleCorner = Instance.new("UICorner")
	titleCorner.CornerRadius = UDim.new(0, 10)
	titleCorner.Parent = title
	
	-- Click button
	local clickButton = Instance.new("TextButton")
	clickButton.Name = "ClickButton"
	clickButton.Size = UDim2.new(0, 300, 0, 80)
	clickButton.Position = UDim2.new(0.5, -150, 0, 70)
	clickButton.BackgroundColor3 = Color3.fromRGB(70, 130, 255)
	clickButton.BorderSizePixel = 0
	clickButton.Text = "CLICK ME!"
	clickButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	clickButton.TextSize = 28
	clickButton.Font = Enum.Font.GothamBold
	clickButton.Parent = mainFrame
	
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 12)
	buttonCorner.Parent = clickButton
	
	-- Result display
	local resultFrame = Instance.new("Frame")
	resultFrame.Name = "ResultFrame"
	resultFrame.Size = UDim2.new(0, 300, 0, 60)
	resultFrame.Position = UDim2.new(0.5, -150, 0, 170)
	resultFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	resultFrame.BorderSizePixel = 0
	resultFrame.Parent = mainFrame
	
	local resultCorner = Instance.new("UICorner")
	resultCorner.CornerRadius = UDim.new(0, 8)
	resultCorner.Parent = resultFrame
	
	local resultLabel = Instance.new("TextLabel")
	resultLabel.Name = "ResultLabel"
	resultLabel.Size = UDim2.new(1, 0, 1, 0)
	resultLabel.BackgroundTransparency = 1
	resultLabel.Text = "Click to get a rarity!"
	resultLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	resultLabel.TextSize = 20
	resultLabel.Font = Enum.Font.GothamBold
	resultLabel.Parent = resultFrame
	
	-- Stats display
	local statsFrame = Instance.new("ScrollingFrame")
	statsFrame.Name = "StatsFrame"
	statsFrame.Size = UDim2.new(0, 300, 0, 220)
	statsFrame.Position = UDim2.new(0.5, -150, 0, 250)
	statsFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	statsFrame.BorderSizePixel = 0
	statsFrame.ScrollBarThickness = 6
	statsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	statsFrame.Parent = mainFrame
	
	local statsCorner = Instance.new("UICorner")
	statsCorner.CornerRadius = UDim.new(0, 8)
	statsCorner.Parent = statsFrame
	
	local statsLayout = Instance.new("UIListLayout")
	statsLayout.Padding = UDim.new(0, 5)
	statsLayout.Parent = statsFrame
	
	-- Total clicks label
	local totalClicksLabel = Instance.new("TextLabel")
	totalClicksLabel.Name = "TotalClicks"
	totalClicksLabel.Size = UDim2.new(1, -10, 0, 25)
	totalClicksLabel.BackgroundTransparency = 1
	totalClicksLabel.Text = "Total Clicks: 0"
	totalClicksLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	totalClicksLabel.TextSize = 16
	totalClicksLabel.Font = Enum.Font.Gotham
	totalClicksLabel.TextXAlignment = Enum.TextXAlignment.Left
	totalClicksLabel.Parent = statsFrame
	
	return screenGui, clickButton, resultLabel, statsFrame, totalClicksLabel
end

-- Update stats display
local function updateStatsDisplay(statsFrame, totalClicksLabel)
	-- Update total clicks
	totalClicksLabel.Text = "Total Clicks: " .. stats.totalClicks
	
	-- Clear existing rarity labels (except total clicks)
	for _, child in ipairs(statsFrame:GetChildren()) do
		if child:IsA("TextLabel") and child.Name ~= "TotalClicks" then
			child:Destroy()
		end
	end
	
	-- Create labels for each rarity
	for _, rarity in ipairs(RarityModuleScript.getAllRarities()) do
		local count = stats.rarities[rarity.name] or 0
		local percentage = stats.totalClicks > 0 and (count / stats.totalClicks * 100) or 0
		
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -10, 0, 25)
		label.BackgroundTransparency = 1
		label.Text = string.format("%s: %d (%.2f%%) - %s", 
			rarity.name, count, percentage, rarity.displayOdds)
		label.TextColor3 = rarity.color
		label.TextSize = 14
		label.Font = Enum.Font.Gotham
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = statsFrame
	end
	
	-- Update canvas size
	statsFrame.CanvasSize = UDim2.new(0, 0, 0, statsFrame.UIListLayout.AbsoluteContentSize.Y + 10)
end

-- Animate button click
local function animateButtonClick(button)
	local originalSize = button.Size
	local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	
	-- Shrink
	local shrinkTween = TweenService:Create(button, tweenInfo, {
		Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset - 20, 
			originalSize.Y.Scale, originalSize.Y.Offset - 10)
	})
	
	shrinkTween:Play()
	shrinkTween.Completed:Wait()
	
	-- Grow back
	local growTween = TweenService:Create(button, tweenInfo, {
		Size = originalSize
	})
	growTween:Play()
end

-- Animate result display
local function animateResult(resultFrame, resultLabel, rarity)
	-- Flash animation
	local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	
	resultFrame.BackgroundColor3 = rarity.color
	resultLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	resultLabel.Text = "★ " .. rarity.name .. " ★"
	
	-- Scale animation
	local originalSize = resultFrame.Size
	resultFrame.Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset - 30, 
		originalSize.Y.Scale, originalSize.Y.Offset - 10)
	
	local scaleTween = TweenService:Create(resultFrame, tweenInfo, {
		Size = originalSize
	})
	scaleTween:Play()
	
	-- Fade back to normal
	wait(0.5)
	local fadeTween = TweenService:Create(resultFrame, TweenInfo.new(0.5), {
		BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	})
	fadeTween:Play()
end

-- Main function
local function main()
	local screenGui, clickButton, resultLabel, statsFrame, totalClicksLabel = createGui()
	
	-- Button click handler
	clickButton.MouseButton1Click:Connect(function()
		-- Get random rarity
		local rarity = RarityModuleScript.getRarity()
		
		-- Update stats
		stats.totalClicks = stats.totalClicks + 1
		stats.rarities[rarity.name] = stats.rarities[rarity.name] + 1
		
		-- Animate
		animateButtonClick(clickButton)
		animateResult(resultLabel.Parent, resultLabel, rarity)
		
		-- Update stats display
		updateStatsDisplay(statsFrame, totalClicksLabel)
	end)
	
	-- Initial stats display
	updateStatsDisplay(statsFrame, totalClicksLabel)
end

-- Start the game
main()
