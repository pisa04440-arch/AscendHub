-- ==========================================
-- ASCEND HUB | Made by Ascend
-- ==========================================

getgenv().AscendHubConfig = {
    FPSCap = 60,
    CPUSaver = true,
    Enchants = { "Criticals", "Tap Power", "Tap Power", "Criticals", "Treasure Hunter", "Lucky Eggs" },
    AutoOpen = { "Charm Stone", "Large Gift Bag", "Gift Bag", "Potion Bundle", "Enchant Bundle" },
    Potions = {"Diamonds", "Damage", "Treasure Hunter", "Lucky", "Walkspeed", "Coins"},
    UseSprinkler = true,
    AutoRank = {Enable = true, FastRank = 9},
    BuyUpgrades = {Enabled = true, MaxCosts = 1000000},
    Webhook = { Enable = true, RankWebhookURL = "", DiscordID = "" }
}

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Watermark = Rayfield:CreateWatermark("AscendHub | Made by Ascend", "🏆")
local Window = Rayfield:CreateWindow({
   Name = "🏆 AscendHub",
   LoadingTitle = "Загрузка AscendHub...",
   LoadingSubtitle = "Создано Ascend",
   Theme = "Dark", 
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local isFarming = false
local isAutoRank = getgenv().AscendHubConfig.AutoRank.Enable
local speed = 60

local function getNearestTarget()
    local nearest = nil
    local shortestDistance = math.huge
    local pos = humanoidRootPart.Position
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name == "Coin" or obj.Name:find("Chest") or obj.Name:find("Breakable") or obj.Name == "Comet") then
            local distance = (pos - obj.Position).Magnitude
            if distance < shortestDistance and distance < 100 then
                shortestDistance = distance
                nearest = obj
            end
        end
    end
    return nearest
end

local function autoClick()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton1(Vector2.new(0, 0))
end

RunService.Heartbeat:Connect(function()
    if not character or not humanoidRootPart then return end
    if isFarming then
        local target = getNearestTarget()
        if target then
            local targetPos = target.Position + Vector3.new(0, 3, 0)
            local direction = (targetPos - humanoidRootPart.Position).Unit
            humanoidRootPart.Velocity = direction * speed
            if (target.Position - humanoidRootPart.Position).Magnitude < 8 then
                autoClick()
            end
        else
            humanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        end
    end
end)

player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new(0, 0))
end)

local FarmTab = Window:CreateTab("⚔️ Фарм", 4483362458)
FarmTab:CreateSection("Авто-Ранг")

FarmTab:CreateToggle({
   Name = "Включить Авто-Ранг",
   CurrentValue = isAutoRank,
   Flag = "AutoRankToggle",
   Callback = function(Value)
      isAutoRank = Value
      isFarming = Value
   end,
})

FarmTab:CreateSlider({
   Name = "Скорость полета",
   Range = {20, 100},
   Increment = 5,
   Suffix = " studs/s",
   CurrentValue = 60,
   Flag = "SpeedSlider",
   Callback = function(Value) speed = Value end,
})

local AutoTab = Window:CreateTab("📦 Автоматизация", 4483362458)
AutoTab:CreateSection("Открытие предметов")

AutoTab:CreateToggle({
   Name = "Авто-Открытие Подарков",
   CurrentValue = false,
   Flag = "AutoOpenGifts",
   Callback = function(Value)
      if Value then
          Rayfield:Notify({ Title = "Авто-Открытие", Content = "Включено (В разработке)", Duration = 3 })
      end
   end,
})

AutoTab:CreateToggle({
   Name = "Использовать зелья",
   CurrentValue = false,
   Flag = "UsePotions",
   Callback = function(Value) end,
})

local SettingsTab = Window:CreateTab("⚙️ Настройки", 4483362458)

SettingsTab:CreateToggle({
   Name = "Ограничить FPS",
   CurrentValue = getgenv().AscendHubConfig.CPUSaver,
   Flag = "CPUSaver",
   Callback = function(Value)
      getgenv().AscendHubConfig.CPUSaver = Value
      if Value then setfpscap(getgenv().AscendHubConfig.FPSCap) else setfpscap(240) end
   end,
})

local AboutTab = Window:CreateTab("ℹ️ О скрипте", 4483362458)
AboutTab:CreateParagraph({
   Title = "AscendHub",
   Content = "Создатель: Ascend\n\nСкрипт для удобного фарма в PS99."
})

Rayfield:Notify({
   Title = "AscendHub загружен!",
   Content = "Настройки применены.",
   Duration = 5,
})
