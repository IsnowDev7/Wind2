local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/5339418c13536c4e8c6367ae73c8c1f2df25332f/windUI3"
))()

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer
local Picture = "https://i.imgur.com/kd65fBV.jpeg"

WindUI:Localization({
    Default = "en-us",
    OnContinue = function(language)
        print("Language:", language)
    end,
}):Wait()

local Accepted = WindUI:KeySystem({
    Title = "Wind UI 3",
    Author = "Key system",
    Body = "Enter the key to open the hub. The key for this example is: wind",
    Image = Picture,
    Icon = "solar:bolt-bold",
    IconColor = "Primary",
    ButtonAccentColor = "Primary",
    ButtonTitleColor = "PrimaryForeground",
    GetKey = "https://example.com",
    SuccessTitle = "Key accepted",
    Sound = true,

    Thumbnail = {
        Enabled = true,
        Image = Picture,
    },

    OnKey = function(key)
        return key == "wind"
    end,
}):Wait()

if not Accepted then
    return
end

local Window = WindUI:Window({
    Title = "Wind UI 3",
    Subtitle = "Prototype",
    Author = "by IsnowDev",
    Icon = Picture,
    ToggleKey = Enum.KeyCode.RightShift,

    Profile = {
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

local Tag = Window:Tag({
    Title = "Tag",
    Icon = "solar:star-bold",

    AccentColor = "Yellow",
    TitleColor = "Black",
    IconColor = "Black",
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

local Notices = Window:Tab({
    Title = "Notify",
    Icon = "solar:bell-bold",
    Group = 2,
})

local Dialogs = Window:Tab({
    Title = "Dialogs",
    Icon = "solar:chat-square-bold",
    Group = 2,
})

local Combat = Window:Folder({
    Title = "Combat",
    Icon = "solar:folder-bold",
    Opened = false,
})

local Aimbot = Combat:Tab({
    Title = "Aimbot",
    Icon = "solar:target-bold",
})

local Tools = Combat:Tab({
    Title = "Tools",
    Icon = "solar:tuning-2-bold",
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

Farming:SearchDropdown({
    Title = "Teleport",
    Options = {
        "Bank",
        "Boss Arena",
        "Crystal Cave",
        "Dragon Island",
        "Fishing Dock",
        "Frozen Peak",
        "Market",
        "Pirate Bay",
        "Sky Temple",
        "Volcano",
    },
    Suggestions = { "Boss Arena", "Market", "Volcano" },
    Selected = "Market",
    OnChange = function(value)
        print("Teleport:", value)
    end,
})

Farming:MultiDropdown({
    Title = "Auto Sell",
    Options = {
        "Common",
        "Uncommon",
        "Rare",
        "Epic",
        "Legendary",
        "Mythic",
    },
    Selected = { "Common", "Uncommon", "Rare" },
    OnChange = function(values)
        print("Auto sell:", table.concat(values, ", "))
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
    Prefix = "$",
    Data = { 51340, 51700, 52050, 51800, 51200, 50600, 50300, 50700, 51400, 52200, 52000, 52800, 53500, 53200, 54000, 54460 },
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

local Colors = PlayerTab:Card({ Slot = "Small", Title = "Colors" })

Colors:Colorpicker({
    Title = "ESP color",
    Color = Color3.fromHex("#30D158"),
    Transparency = 0,
    IsTransparent = true,
    OnChange = function(color, transparency)
        print("ESP color:", color:ToHex(), transparency)
    end,
})

PlayerTab:Card({ Slot = "Middle", Title = "Map" }):Image({
    Image = Picture,
})

PlayerTab:Card({ Slot = "Right", Title = "Tag" }):Button({
    Title = "Rename tag",
    OnClick = function()
        Tag:SetTitle("VIP")
    end,
})

local Level = PlayerTab:Card({ Slot = "Wide", Title = "Level" }):Progress({
    Title = "XP",
    Value = 65,
    Min = 0,
    Max = 100,
})

PlayerTab:Card({ Slot = "Bottom", Title = "Boost" }):Button({
    Title = "Get 10 XP",
    OnClick = function()
        Level:Set(math.min(Level.Value + 10, 100))
    end,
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

local Aim = Aimbot:Card({ Slot = "Left", Title = "Aim" })

Aim:Alert({
    Type = "Good",
    Title = "Safe to use",
})

Aim:Toggle({
    Title = "Aimbot",
    Value = false,
    OnSwitch = function(value)
        print("Aimbot:", value)
    end,
})

Aim:Slider({
    Title = "Range",
    Value = 120,
    Min = 10,
    Max = 500,
    Step = 5,
    OnChange = function(value)
        print("Range:", value)
    end,
})

Aim:Dropdown({
    Title = "Target",
    Options = {
        "Head",
        "Body",
        "Closest",
    },
    Selected = "Head",
    AllowNone = false,
    OnChange = function(value)
        print("Target:", value)
    end,
})

Aimbot:Card({ Slot = "Top", Title = "Hits this week" }):Graph({
    Type = "Area",
    Labels = { "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" },
    Data = { 20, 34, 28, 45, 39, 62, 58 },
    FromZero = true,
})

Aimbot:Card({ Slot = "Right", Title = "Accuracy" }):Ring({
    Title = "Hits",
    Value = 82,
})

Aimbot:Card({ Slot = "Middle", Title = "Mode" }):Choice({
    Title = "Speed",
    Options = {
        "Slow",
        "Mid",
        "Fast",
    },
    Selected = "Mid",
    OnChange = function(value)
        print("Speed:", value)
    end,
})

Aimbot:Card({ Slot = "Wide", Title = "Shortcut" }):Link({
    Title = "Open tools",
    Icon = "solar:tuning-2-bold",
    Tab = Tools,
})

Aimbot:Card({ Slot = "Small", Title = "Hit size" }):Stepper({
    Title = "Size",
    Value = 5,
    Min = 1,
    Max = 20,
    Step = 1,
    OnChange = function(value)
        print("Hit size:", value)
    end,
})

Aimbot:Card({ Slot = "Bottom", Title = "Update" }):LoadButton({
    Title = "Check for update",
    Icon = "solar:restart-bold",
    LoadingTitle = "Checking",
    DoneTitle = "Up to date",
    OnClick = function()
        task.wait(2)
        return true
    end,
})

Notices:Card({ Slot = "Wide", Title = "Style" }):Choice({
    Title = "Show it in",
    Options = {
        "Island",
        "Card",
    },
    Selected = "Island",
    OnChange = function(value)
        WindUI:SetNotificationStyle(value)
    end,
})

local Types = Notices:Card({ Slot = "Left", Title = "Types" })

for _, Item in {
    { "Good", "Saved", "Your settings are saved" },
    { "Info", "New update", "Version 3 is ready" },
    { "Warn", "High ping", "The game can be slow" },
    { "Bad", "Failed", "Try again later" },
} do
    Types:Button({
        Title = Item[1],
        OnClick = function()
            WindUI:Notify({
                Type = Item[1],
                Title = Item[2],
                Content = Item[3],
                Duration = 4,
            })
        end,
    })
end

local Ask = Notices:Card({ Slot = "Top", Title = "With buttons" })

Ask:Button({
    Title = "Ask a question",
    OnClick = function()
        WindUI:Notify({
            Title = "Rejoin the server?",
            Content = "You will leave this server",
            Icon = "solar:restart-bold",
            ProceedTitle = "Rejoin",
            CancelTitle = "Stay",
            OnProceed = function()
                TeleportService:Teleport(game.PlaceId, LocalPlayer)
            end,
            OnCancel = function()
                print("Stayed")
            end,
        })
    end,
})

Ask:Button({
    Title = "Bounce icon",
    OnClick = function()
        WindUI:Notify({
            Style = "Card",
            Title = "You got a gift",
            Content = "Open it in the Places tab",
            Icon = "solar:gift-bold",
            IconColor = "Primary",
            IconAnimation = "bounce",
            Duration = 5,
        })
    end,
})

Notices:Card({ Slot = "Right", Title = "Progress" }):Button({
    Title = "Download",
    OnClick = function()
        local Download = WindUI:IslandProgress({
            Title = "Downloading",
            Icon = "solar:download-minimalistic-bold",
            DoneTitle = "Done",
        })

        for value = 10, 100, 10 do
            task.wait(0.4)
            Download:Set(value)
        end
    end,
})

Notices:Card({ Slot = "Middle", Title = "Queue" }):Button({
    Title = "Send 6",
    OnClick = function()
        for number = 1, 6 do
            WindUI:Notify({
                Style = "Card",
                Title = "Message " .. number,
                Content = "They wait for their turn",
                Icon = "solar:chat-round-bold",
                Duration = 3,
            })
        end
    end,
})

Notices:Card({ Slot = "Small", Title = "Banner" }):Button({
    Title = "Show banner",
    OnClick = function()
        Window:Alert({
            Type = "Info",
            Title = "Server restarts soon",
            Content = "Save your progress now",
        })
    end,
})

Notices:Card({ Slot = "Bottom", Title = "History" }):Button({
    Title = "Open history",
    OnClick = function()
        WindUI:OpenHistory()
    end,
})

local Guide = Dialogs:Card({ Slot = "Left", Title = "Paragraphs" })

Guide:Paragraph({
    Title = "Welcome",
    Content = "This is a paragraph. Use it to explain a feature, show the rules or write your update notes. It grows to fit your text.",
})

Guide:Paragraph({
    Title = "Before you start",
    Content = "Turn on auto save in Settings so you <b>never lose</b> your config.",
    Icon = "solar:info-circle-bold",
    IconColor = "Blue",
})

Dialogs:Card({ Slot = "Middle", Title = "With buttons" }):Paragraph({
    Title = "Need help?",
    Content = "Join the Discord and ask us anything.",
    Icon = "solar:chat-round-bold",
    IconColor = "Primary",
    Buttons = {
        {
            Title = "Copy link",
            Icon = "lucide:copy",
            Accent = true,
            OnClick = function()
                if setclipboard then
                    setclipboard("https://discord.gg/roblox")
                end
            end,
        },
    },
})

Dialogs:Card({ Slot = "Top", Title = "Two buttons" }):Button({
    Title = "Create dialog",
    OnClick = function()
        Window:Dialog({
            Title = "Dialog example",
            Content = "The panels turn see-through while this is open. Tap a button or tap outside to close it.",
            Buttons = {
                { Title = "Cancel" },
                {
                    Title = "Continue",
                    Accent = true,
                    OnClick = function()
                        WindUI:Notify({ Title = "You pressed Continue", Type = "Good" })
                    end,
                },
            },
        })
    end,
})

Dialogs:Card({ Slot = "Small", Title = "Three buttons" }):Button({
    Title = "Create advanced dialog",
    OnClick = function()
        Window:Dialog({
            Title = "Delete this config?",
            Content = "You cannot undo this.",
            Icon = "solar:trash-bin-trash-bold",
            IconColor = "Red",
            CanClose = false,
            Buttons = {
                { Title = "Delete", AccentColor = "Red" },
                { Title = "Save a copy first" },
                { Title = "Keep it" },
            },
        })
    end,
})

Dialogs:Card({ Slot = "Right", Title = "One button" }):Button({
    Title = "What is new",
    OnClick = function()
        Window:Dialog({
            Title = "What is new",
            Content = "Dialogs, paragraphs and a blurred background.",
        })
    end,
})

Dialogs:Card({ Slot = "Wide", Title = "Rules" }):Paragraph({
    Title = "Be fair",
    Content = "Do not share your key with other people.",
    Icon = "solar:shield-check-bold",
    IconColor = "Green",
})

Dialogs:Card({ Slot = "Bottom", Title = "Background" }):Paragraph({
    Title = "Blur is in Settings",
    Icon = "solar:eye-bold",
    IconColor = "Orange",
})

local Alerts = Tools:Card({ Slot = "Left", Title = "Alerts" })

Alerts:Alert({
    Type = "Info",
    Title = "New version",
})

Alerts:Alert({
    Type = "Good",
    Title = "All working",
})

Alerts:Alert({
    Type = "Warn",
    Title = "Ping is high",
})

Alerts:Alert({
    Type = "Bad",
    Title = "Game not supported",
})

Tools:Card({ Slot = "Top", Title = "Find a feature" }):Search({
    Placeholder = "Try speed",
})

Tools:Card({ Slot = "Right", Title = "Big alert" }):Button({
    Title = "Show",
    OnClick = function()
        Window:Alert({
            Type = "Warn",
            Title = "Server restarts soon",
            Content = "Save your progress now",
        })
    end,
})

Tools:Card({ Slot = "Wide", Title = "Links" }):Link({
    Title = "Teleport",
    Icon = "solar:map-point-bold",
    Value = "3 places",
    Tab = Places,
})

Tools:Card({ Slot = "Bottom", Title = "Save" }):LoadButton({
    Title = "Save my build",
    Icon = "solar:diskette-bold",
    LoadingTitle = "Saving",
    DoneTitle = "Saved",
    OnClick = function()
        task.wait(1.5)
        return true
    end,
})

Tools:Card({ Slot = "Small", Title = "Danger" }):Confirm({
    Title = "Drop all items",
    Icon = "solar:trash-bin-trash-bold",
    ConfirmTitle = "Yes, drop",
    OnConfirm = function()
        print("Items dropped")
    end,
})

Tools:Card({ Slot = "Middle", Title = "Community" }):Button({
    Title = "Copy Discord",
    OnClick = function()
        if setclipboard then
            setclipboard("https://discord.gg/roblox")
        end
    end,
})

WindUI:StatOverlay({
    Icon = "solar:bolt-bold",
    IconColor = "Yellow",
    Stats = { "FPS", "Ping" },
})

Window:Settings({
    Language = {
        Default = "en-us",
    },
})

WindUI:Notify({
    Title = "Wind UI 3",
    Content = "Tap the island to hide, hold it to unload",
    Icon = "solar:check-circle-bold",
    IconColor = "Green",
    Duration = 4,
})
