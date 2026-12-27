local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/548bf9b3ce3bd5ac224ed0a5cd39874c43140e02/windUI3"
))()

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer
local Picture = "https://i.imgur.com/kd65fBV.jpeg"

local Window = WindUI:Window({
    Title = "Wind UI 3",
    Subtitle = "Prototype",
    Icon = "solar:bolt-bold",
    ToggleKey = Enum.KeyCode.RightShift,

    Profile = {
        Icon = "solar:user-bold",

        Buttons = {
            {
                Title = "Rejoin",
                OnClick = function()
                    TeleportService:Teleport(game.PlaceId, LocalPlayer)
                end,
            },
            {
                Title = "Copy name",
                OnClick = function()
                    if setclipboard then
                        setclipboard(LocalPlayer.Name)
                    end
                end,
            },
        },
    },

    OnDestroy = function()
        print("Window closed")
    end,
})

local Main = Window:Tab({
    Title = "Main",
    Icon = "solar:home-2-bold",
})

local PlayerTab = Window:Tab({
    Title = "Player",
    Icon = "solar:user-bold",
})

local Visuals = Window:Tab({
    Title = "Visuals",
    Icon = "solar:eye-bold",
    Group = 2,
})

local Places = Window:Tab({
    Title = "Places",
    Icon = "solar:map-point-bold",
    Group = 2,
})

local Settings = Window:Tab({
    Title = "Settings",
    Icon = "solar:settings-bold",
    Pinned = true,
})

local Actions = Main:Card({ Slot = "Small", Title = "Actions" })

Actions:Button({
    Title = "Teleport to spawn",
    OnClick = function()
        local Character = LocalPlayer.Character
        local Spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)

        if Character and Spawn then
            Character:PivotTo(Spawn.CFrame + Vector3.new(0, 5, 0))

            WindUI:Notify({
                Title = "Teleported",
                Content = "You are at spawn",
                Icon = "solar:map-point-bold",
            })
        end
    end,
})

local Farming = Main:Card({ Slot = "Left", Title = "Farming" })

Farming:Toggle({
    Title = "Auto farm",
    Value = true,
    OnSwitch = function(value)
        print("Auto farm:", value)
    end,
})

Farming:Toggle({
    Title = "Kill aura",
    Value = false,
    OnSwitch = function(value)
        print("Kill aura:", value)
    end,
})

Farming:Slider({
    Title = "Walk speed",
    Value = 50,
    Min = 16,
    Max = 200,
    Step = 1,
    OnChange = function(value)
        print("Walk speed:", value)
    end,
})

Farming:Dropdown({
    Title = "Weapon",
    Options = {
        "Sword",
        "Bow",
        "Staff",
    },
    Selected = "Sword",
    AllowNone = false,
    OnChange = function(value)
        print("Weapon:", value)
    end,
})

Main:Card({ Slot = "Top", Title = "Performance" }):Graph({
    Type = "Line",
    Suffix = " fps",
    FromZero = true,
    MaxPoints = 30,
    Interval = 1,
    Source = function()
        return math.floor(1 / task.wait())
    end,
})

local Status = Main:Card({ Slot = "Right", Title = "Status" })

Status:Stat({
    Title = "Health",
    Icon = "solar:heart-bold",
    Source = "Character.Humanoid.Health",
    Decimals = 0,
})

local Cooldown = Status:Ring({
    Title = "Dash",
    Value = 75,
})

Main:Card({ Slot = "Middle", Title = "Featured" }):Card({
    Title = "Boss raid",
    Content = "Starts now",
    Image = Picture,
    Badge = "NEW",
    ButtonIcon = "lucide:chevron-right",
    Shiny = true,
    OnClick = function()
        WindUI:Notify({
            Title = "Boss raid",
            Content = "The boss spawned, go fight it now",
            Icon = "solar:bolt-bold",
            IconColor = "Primary",
            Duration = 4,
        })
    end,
    OnButton = function()
        Cooldown:Countdown(5)
    end,
})

local Cash = Main:Card({ Slot = "Wide", Title = "Earnings" }):Stat({
    Title = "Cash",
    Icon = "solar:wallet-money-bold",
    Value = 40000,
    Prefix = "$",
})

local Quest = Main:Card({ Slot = "Bottom", Title = "Quest" }):Progress({
    Title = "Coins",
    Value = 40,
    Min = 0,
    Max = 100,
})

task.spawn(function()
    while task.wait(3) and not Window.Destroyed do
        Cash:Add(math.random(-1500, 4000))
        Quest:Set((Quest.Value + 5) % 105)
    end
end)

PlayerTab:Card({ Slot = "Top", Title = "Kills this week" }):Graph({
    Type = "Bar",
    Labels = { "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" },
    Data = { 12, 25, 18, 30, 22, 41, 36 },
})

PlayerTab:Card({ Slot = "Left", Title = "Loot" }):Graph({
    Type = "Pie",
    TotalText = "Items",
    Data = {
        { Title = "Common", Value = 120 },
        { Title = "Rare", Value = 54 },
        { Title = "Epic", Value = 21 },
        { Title = "Legendary", Value = 5 },
    },
})

Visuals:Card({ Slot = "Small", Title = "Status" }):Text({
    Effect = "Typing",
    Text = {
        "Welcome back, get ready",
        "All features are working",
    },
})

local Quick = Visuals:Card({ Slot = "Left", Title = "Quick buttons" })

Quick:Buttons({
    Columns = 2,
    Options = {
        {
            Title = "Speed",
            Icon = "solar:running-bold",
            Value = true,
            OnSwitch = function(value)
                print("Speed:", value)
            end,
        },
        {
            Title = "ESP",
            Icon = "solar:eye-bold",
            Value = true,
            OnSwitch = function(value)
                print("ESP:", value)
            end,
        },
        {
            Title = "Farm",
            Icon = "solar:bolt-bold",
            OnSwitch = function(value)
                print("Farm:", value)
            end,
        },
        {
            Title = "God",
            Icon = "solar:shield-bold",
            OnSwitch = function(value)
                print("God:", value)
            end,
        },
    },
})

Quick:Choice({
    Title = "Auto farm",
    Options = {
        "Off",
        "Auto",
        "On",
    },
    Selected = "Auto",
    OnChange = function(value)
        print("Auto farm:", value)
    end,
})

Visuals:Card({ Slot = "Top", Title = "Time of day" }):Wheel({
    Title = "Scroll to pick the hour",
    Min = 0,
    Max = 23,
    Value = 16,
    Suffix = ":00",
    Height = "Full",
    OnChange = function(value)
        game:GetService("Lighting").ClockTime = value
    end,
})

Visuals:Card({ Slot = "Right", Title = "Secret" }):Text({
    Effect = "Reveal",
    Text = "Code: WIND3",
    Height = "Full",
})

Visuals:Card({ Slot = "Middle", Title = "Hub" }):Text({
    Effect = "Gradient",
    Text = "Isnow Hub",
    Height = "Full",
})

local Balance = Visuals:Card({ Slot = "Wide", Title = "Balance" }):Roll({
    Icon = "solar:wallet-bold",
    Value = 1248500,
    Height = "Full",
})

Visuals:Card({ Slot = "Bottom", Title = "Radio" }):Text({
    Effect = "Moving",
    Icon = "solar:music-notes-bold",
    Text = "Playing now on the Isnow Hub radio, stay for the next song",
})

task.spawn(function()
    while task.wait(3) and not Window.Destroyed do
        Balance:Add(math.random(100, 9000))
    end
end)

local Saved = Places:Card({ Slot = "Left", Title = "Saved places" })

local Total = Saved:Roll({
    Title = "Places",
    Value = 3,
})

for _, Place in {
    { "Spawn", "Saved today", "solar:home-2-bold" },
    { "Boss island", "Saved today", "solar:fire-bold" },
    { "Secret shop", "Saved yesterday", "solar:star-bold" },
} do
    Saved:Swipe({
        Title = Place[1],
        Content = Place[2],
        Icon = Place[3],
        OnClick = function()
            print("Teleport to", Place[1])
        end,
        Actions = {
            {
                Icon = "solar:pin-bold",
                Color = "Primary",
                IconColor = "PrimaryForeground",
                OnClick = function(row)
                    row:SetContent("Pinned")
                end,
            },
            {
                Icon = "solar:trash-bin-trash-bold",
                Color = "Red",
                OnClick = function(row)
                    row:Remove()
                    Total:Add(-1)

                    Window:Undo({
                        Title = "Place deleted",
                        Duration = 5,
                        OnUndo = function()
                            row:Restore()
                            Total:Add(1)
                        end,
                    })
                end,
            },
        },
    })
end

Places:Card({ Slot = "Small", Title = "Teleport" }):Stepper({
    Title = "Height",
    Value = 5,
    Min = 0,
    Max = 50,
    Step = 1,
    OnChange = function(value)
        print("Height:", value)
    end,
})

Places:Card({ Slot = "Top", Title = "Players today" }):Graph({
    Type = "Area",
    Labels = { "6am", "8am", "10am", "12pm", "2pm", "4pm", "6pm", "8pm", "10pm" },
    Data = { 12, 18, 9, 22, 15, 27, 20, 34, 29 },
    FromZero = true,
})

local Network = Places:Card({ Slot = "Right", Title = "Network" })
local Stats = game:GetService("Stats")

Network:MiniLine({
    Title = "FPS",
    AccentColor = "Green",
    Source = function()
        return math.floor(1 / task.wait())
    end,
})

Network:MiniLine({
    Title = "Ping",
    Source = function()
        return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
    end,
})

Network:MiniLine({
    Title = "RAM",
    AccentColor = "Blue",
    Source = function()
        return Stats:GetTotalMemoryUsageMb()
    end,
})

local Gift = Places:Card({ Slot = "Middle", Title = "Daily gift" })

Gift:Card({
    Title = "Free chest",
    Content = "Open it now",
    Image = Picture,
    OnClick = function()
        Gift:SetLoading(true)
        task.wait(4)
        Gift:SetLoading(false)
    end,
})

Places:Card({ Slot = "Wide", Title = "Script status" }):Status({
    Content = "Checked just now",
    Height = "Full",
    Count = 20,
    History = {
        "Good", "Good", "Good", "Good",
        "Good", "Good", "Good", "Good", "Good", "Good", "Slow", "Good",
        "Good", "Good", "Down", "Slow", "Good", "Good", "Good", "Good",
    },
})

Places:Card({ Slot = "Bottom", Title = "Reset" }):SlideConfirm({
    Title = "Slide to reset",
    DoneTitle = "Reset done",
    OnConfirm = function()
        print("Everything was reset")
    end,
})

Settings:Card({ Slot = "Top", Title = "Community" }):Discord({
    Invite = "https://discord.gg/roblox",
    Banner = Picture,
    ButtonTitle = "Join server",
})

Settings:Card({ Slot = "Small", Title = "Notifications" }):Button({
    Title = "Send a notification",
    OnClick = function()
        WindUI:Notify({
            Title = "Hello",
            Content = "Tap the bell to see me again",
            Icon = "solar:bell-bold-duotone",
        })
    end,
})

local Interface = Settings:Card({ Slot = "Left", Title = "Interface" })

Interface:Dropdown({
    Title = "Theme",
    Options = {
        "Wind",
        "Midnight",
        "Ocean",
        "Crimson",
        "Nord",
    },
    Selected = "Wind",
    AllowNone = false,
    OnChange = function(value)
        if value and value ~= "" then
            WindUI:SetTheme(value)
        end
    end,
})

local Sizes = {
    Small = 0.85,
    Auto = 1,
    Big = 1.2,
}

Interface:Dropdown({
    Title = "Window size",
    Options = {
        "Small",
        "Auto",
        "Big",
    },
    Selected = "Auto",
    AllowNone = false,
    OnChange = function(value)
        if Sizes[value] then
            Window:SetSize(Sizes[value])
        end
    end,
})

WindUI:Notify({
    Title = "Wind UI 3",
    Content = "Loaded, tap the island to hide the window",
    Icon = "solar:check-circle-bold",
    IconColor = "Green",
    Duration = 4,
})
