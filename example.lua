local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/1ccf29c1051e4f7df7ace93f2584be5bee92e31e/windUI2"
))()

-- Themes: Dark, Light, Emerald, Midnight, Ocean, Crimson, Sakura, Amethyst,
-- Sunset, Gold, Dracula, Nord, Cyberpunk
WindUI.Creator.ThemeModule:SetTheme("Gold")

-- "Primary" follows the current theme. Use a fixed name such as "Yellow" to keep one color.
local AccentColor = "Primary"
local AccentForegroundColor = "PrimaryForeground"

-- Your script picture: a png or jpg link (imgur, GitHub, ...)
local ScriptImage = "https://i.imgur.com/kd65fBV.jpeg"

-- Key system. Set to false to skip it.
local UseKeySystem = true

if UseKeySystem then
    local KeyAccepted = false

    local KeySystem = WindUI:KeySystem({
        Title = "Isnow Hub",
        Author = "Key system",
        Body = "Enter the key to open the hub. The key for this example is: isnow",
        Image = ScriptImage,
        Icon = "solar:bolt-bold", -- used if the picture cannot load
        IconColor = AccentColor,
        ButtonAccentColor = AccentColor,
        ButtonTitleColor = AccentForegroundColor,
        GetKey = "https://example.com",

        Thumbnail = {
            Enabled = true,
            Image = ScriptImage,
        },

        OnKey = function(key)
            KeyAccepted = key == "isnow"
            return KeyAccepted
        end,
    })

    repeat task.wait() until KeyAccepted or KeySystem.Closed

    if not KeyAccepted then
        return
    end
end

local Window = WindUI:Window({
    Title = "Isnow Hub",
    Image = ScriptImage,
    Icon = "solar:bolt-bold", -- used if the picture cannot load
    IconColor = AccentColor,
    AccentColor = AccentColor,
    AccentForegroundColor = AccentForegroundColor,

    IsRefraction = true,

    -- true: narrow sidebar with icons only, your picture replaces the title
    SidebarOnlyIcon = false,

    -- Shows every tab once, the first time the hub is opened
    Tour = true,

    -- Search = false, -- hides the search bar
    -- Tools = false, -- hides the "..." menu (Favorites, Presets, Keybinds, Theme editor, Tour)

    Config = {
        Path = "IsnowHub",
        AutoSave = true,
        AutoLoad = true,
    },

    User = {
        Enabled = true,
        Anonymous = false,
    },
})

-- Card shown when the profile is pressed
Window:SetProfile({
    Description = "Free script hub with auto farm and player tools.",

    Key = {
        Title = "Key",
        Content = "18h left",
        Value = 18,
        Min = 0,
        Max = 24,
    },
})

local Main = Window:Tab({
    Title = "Main",
    Description = "Auto farm and player features.", -- text in the tour
    Icon = "solar:home-2-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
})

local Settings = Window:Tab({
    Title = "Settings",
    Description = "Change how the hub works.", -- text in the tour
    Icon = "solar:settings-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
})

local Info = Window:Tab({
    Title = "Info",
    Description = "Credits and links.", -- text in the tour
    Icon = "solar:info-circle-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
})

local MainSection = Main:Group({
    Box = true,
    BoxBorder = true,
})

MainSection:Label({
    Text = "Main Features",
    Weight = "Medium",
    TextSize = 22,
    IsPadding = true,
})

MainSection:Paragraph({
    Title = "Welcome to Isnow Hub",
    Content = "This group has one glass squircle border and auto-resizes to its features.",
    Icon = "solar:widget-5-bold",
    IconColor = AccentColor,
})

MainSection:Switch({
    Title = "Auto Farm",
    Content = "Enable or disable auto farming.",
    Value = false,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        print("Auto Farm:", value)
    end,
})

MainSection:Slider({
    Title = "Walk Speed",
    Content = "Adjust the player walk speed.",
    Value = 50,
    Min = 16,
    Max = 200,
    Step = 1,
    AccentColor = AccentColor,

    OnChange = function(value)
        print("Walk Speed:", value)
    end,
})

MainSection:Button({
    Title = "Test Notification",
    Icon = "solar:bell-bold",
    AccentColor = AccentColor,
    TitleColor = AccentForegroundColor,

    OnClick = function()
        WindUI:Notification({
            Title = "Isnow Hub",
            Content = "Notification test.",
            Icon = "solar:bolt-bold",
            IconColor = AccentColor,
            Duration = 4,
        })
    end,
})

-- Image: png or jpg link. Tap it to open the big preview.
local ImageSection = Main:Group({
    Box = true,
    BoxBorder = true,
})

ImageSection:Label({
    Text = "Image",
    Weight = "Medium",
    TextColor = "SecondaryForeground",
    IsPadding = true,
})

ImageSection:Image({
    Image = "https://i.imgur.com/kd65fBV.jpeg",
    AspectRatio = 16 / 9,
    ScaleType = "Crop", -- "Fit" shows the whole picture
    Preview = true,     -- tap the picture to open it big (16:9) with an X to close
})

local SettingsSection = Settings:Group({
    Box = true,
    BoxBorder = true,
})

SettingsSection:Label({
    Text = "Settings",
    Weight = "Medium",
    TextColor = "SecondaryForeground",
    IsPadding = true,
})

SettingsSection:Switch({
    Title = "Glass Refraction",
    Content = "Enable or disable the glass refraction effect.",
    Value = Window.IsRefraction,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        Window.IsRefraction = value
    end,
})

SettingsSection:Switch({
    Title = "Anonymous Profile",
    Content = "Hide your profile information.",
    Value = false,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        Window.User.Anonymous = value
    end,
})

SettingsSection:Button({
    Title = "Switch to Info",
    Icon = "solar:info-circle-bold",

    OnClick = function()
        Info:Select()
    end,
})

local InfoSection = Info:Group({
    Box = true,
    BoxBorder = true,
})

InfoSection:Label({
    Text = "Information",
    Weight = "Medium",
    TextColor = "SecondaryForeground",
    IsPadding = true,
})

InfoSection:Paragraph({
    Title = "WindUI v2 Modded",
    Content = "One glass squircle border is rendered around each boxed group.",
    Icon = "solar:code-bold",
    IconColor = AccentColor,
})

InfoSection:Button({
    Title = "Show Notification",
    Icon = "solar:notification-unread-bold",

    OnClick = function()
        WindUI:Notification({
            Title = "Information",
            Content = "WindUI v2 is running successfully.",
            Icon = "solar:check-circle-bold",
            IconColor = AccentColor,
            Duration = 4,
        })
    end,
})

-- New components
local Components = Window:Tab({
    Title = "Components",
    Icon = "solar:chart-bold-duotone",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
})

-- Stat: green glow when the number grows, red glow when it drops.
-- Source is where the number comes from:
--   "leaderstats.Coins"            a path that starts at your player
--   "Character.Humanoid.Health"    works for properties too
--   workspace.Something.Value      any IntValue / NumberValue / StringValue object
--   { object, "Name" }             child, attribute or property of an object
--   function() return 123 end      anything you calculate
--   leave it out                   and call Cash:Set(500) or Cash:Add(50) yourself
local Cash = -- Warning: red alert, always on top of this tab (Pinned = true)
Components:Warning({
    Title = "Do not close this window",
    Content = "Auto Farm is running. Closing the hub stops it.",
    Pinned = true,
})

Components:Stat({
    Title = "Cash (demo)",
    Value = 40000,
    Prefix = "$",
    -- Compare = "Trend",      -- "Trend": since it last turned, "Last": since the last change, "Start": since opened
    -- ShowChange = "Percent", -- "Percent", "Amount" or "Both"
    -- Compact = true,         -- 1.24M instead of 1,240,000
})

-- Two stats side by side
local StatRow = Components:Group({
    Box = true,
    BoxBorder = true,
    Direction = "Horizontal",
})

StatRow:Stat({
    Title = "Health",
    Icon = "solar:heart-bold",
    Source = "Character.Humanoid.Health",
    Decimals = 0,
})

StatRow:Stat({
    Title = "Ping",
    Icon = "solar:chart-bold-duotone",
    Suffix = " ms",
    LowerIsBetter = true, -- going up is red, going down is green
    Interval = 1,
    Source = function()
        return math.round(game:GetService("Players").LocalPlayer:GetNetworkPing() * 1000)
    end,
})

-- Banner: a status line inside the page
local Status = Components:Banner({
    Type = "Info", -- Info, Success, Warning, Error, Loading
    Title = "Ready",
    Content = "Use the stepper and the buttons below to change the cash.",
})

local Controls = Components:Group({
    Box = true,
    BoxBorder = true,
})

local Amount = Controls:Stepper({
    Title = "Amount",
    Content = "Hold a button to keep going.",
    Value = 5000,
    Min = 500,
    Max = 50000,
    Step = 500,
    Flag = "DemoAmount",
})

Controls:Button({
    Title = "Gain",
    Icon = "lucide:arrow-up",

    OnClick = function()
        Cash:Add(Amount.Value)
    end,
})

Controls:Button({
    Title = "Lose",
    Icon = "lucide:arrow-down",

    OnClick = function()
        Cash:Add(-Amount.Value)
    end,
})

Controls:HoldButton({
    Title = "Reset cash",
    Content = "Hold until the ring is full.",
    ButtonTitle = "Hold",
    Duration = 1.2,

    OnClick = function()
        Cash:Set(40000)
        Cash:Reset()
        Status:Set("Success", "Cash reset", "Back to $40,000.")
    end,
})

local Choices = Components:Group({
    Box = true,
    BoxBorder = true,
})

Choices:Segmented({
    Title = "Farm Mode",
    Options = { "Safe", "Normal", "Fast" },
    Value = "Normal",
    Flag = "FarmMode",

    OnChange = function(value)
        print("Mode:", value)
    end,
})

Choices:RangeSlider({
    Title = "Enemy Level",
    Min = 1,
    Max = 100,
    Value = { 10, 60 },
    Flag = "EnemyLevel",

    OnChange = function(low, high)
        print("Level:", low, high)
    end,
})

Choices:Radio({
    Title = "Target",
    Options = {
        { Title = "Nearest", Content = "Closest enemy first" },
        { Title = "Lowest HP", Content = "Finish weak enemies first" },
        { Title = "Boss only" },
    },
    Value = "Nearest",
    Flag = "TargetMode",

    OnChange = function(value)
        print("Target:", value)
    end,
})

Choices:Chips({
    Title = "Collect",
    Options = { "Coins", "Gems", "Chests", "Fruits", "Weapons", "Keys" },
    Value = { "Coins", "Gems" },
    -- Max = 3, -- at most 3 at the same time
    Flag = "Collect",

    OnChange = function(list)
        print("Collect:", table.concat(list, ", "))
    end,
})

local Tools = Components:Group({
    Box = true,
    BoxBorder = true,
})

local Cooldown
Cooldown = Tools:Ring({
    Title = "Skill Cooldown",
    Content = "Round progress or countdown.",
    Value = 75,
})

Tools:Button({
    Title = "Start Cooldown",

    OnClick = function()
        Status:Set("Loading", "Cooldown running", "10 seconds.")
        Cooldown:Countdown(10, function()
            Status:Set("Success", "Skill ready", "")
        end)
    end,
})

local Log

Tools:HoldMenu({
    Title = "Player Menu",
    Content = "Hold here, or tap the dots.",
    Options = {
        { Title = "Write to log", Icon = "solar:info-circle-bold", OnClick = function() Log:Log("Hello from the menu") end },
        { Title = "Log a warning", Icon = "solar:danger-triangle-bold", OnClick = function() Log:Warn("This is a warning") end },
        { Title = "Log an error", Icon = "solar:close-circle-bold", Color = "Red", OnClick = function() Log:Error("This is an error") end },
    },
})

Log = Components:Console({
    Title = "Console",
    Height = 150,
})

Log:Log("Hub loaded")
Log:Success("All components are ready")

-- Graphs, steps and table
local Data = Window:Tab({
    Title = "Data",
    Description = "Graphs, task steps and a player table.",
    Icon = "solar:chart-bold-duotone",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
    Badge = "New", -- change later: Data:Badge(3), Data:Badge(nil)
})

-- Live graph: reads Source every Interval seconds
Data:Graph({
    Type = "Line",
    Title = "FPS",
    Content = "Live. Touch the graph to read a value.",
    Suffix = " fps",
    FromZero = true,
    MaxPoints = 30,
    Interval = 1,

    Source = function()
        return math.floor(1 / task.wait())
    end,
})

local Kills = Data:Graph({
    Type = "Bar",
    Title = "Kills this week",
    Labels = { "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" },
    Data = { 12, 25, 18, 30, 22, 41, 36 },
})

Data:Button({
    Title = "New random week",

    OnClick = function()
        local week = {}
        for day = 1, 7 do
            week[day] = math.random(5, 50)
        end
        Kills:Set(week)
    end,
})

-- Two lines in one graph
Data:Graph({
    Type = "Line",
    Title = "Coins per hour",
    Labels = { "1h", "2h", "3h", "4h", "5h" },
    Series = {
        { Title = "Earned", Data = { 1200, 1900, 1700, 2600, 3100 } },
        { Title = "Spent", Data = { 400, 900, 1500, 1100, 1300 } },
    },
})

Data:Graph({
    Type = "Pie",
    Title = "Loot",
    TotalText = "Items",
    Data = {
        { Title = "Common", Value = 120 },
        { Title = "Rare", Value = 54 },
        { Title = "Epic", Value = 21 },
        { Title = "Legendary", Value = 5 },
    },
})

local Teleport = Data:Steps({
    Title = "Teleport",
    Content = "Shows how far a task is.",
    Steps = { "Loading", "Teleporting", "Done" },
})

local TeleportButtons = Data:Group({
    Box = true,
    BoxBorder = true,
})

TeleportButtons:Button({
    Title = "Run task",

    OnClick = function()
        Teleport:Set(1)
        task.wait(1.5)
        Teleport:Next()
        task.wait(1.5)
        Teleport:Finish()
    end,
})

TeleportButtons:Button({
    Title = "Run task that fails",

    OnClick = function()
        Teleport:Set(1)
        task.wait(1.5)
        Teleport:Next()
        task.wait(1)
        Teleport:Fail()
    end,
})

local Players = Data:Table({
    Title = "Players",
    Content = "Tap a column name to sort.",
    Height = 170,
    Columns = {
        { Title = "Name", Width = 1.6 },
        { Title = "Level", Align = "Right" },
        { Title = "Coins", Align = "Right" },
    },
    Rows = {
        { "Ana", 42, 15300 },
        { "Ben", 17, 2100 },
        { "Cleo", 88, 90450 },
        { "Dan", 5, 320 },
    },
    SortBy = "Level",
    Descending = true,

    OnRowClick = function(row)
        print("Player:", row[1])
    end,
})

Data:Button({
    Title = "Add player",

    OnClick = function()
        Players:Add({ "Guest" .. math.random(100, 999), math.random(1, 99), math.random(100, 99999) })
    end,
})

-- At most 4 notifications show at once, the rest wait their turn
Data:Button({
    Title = "Send 7 notifications",
    Badge = "Queue",

    OnClick = function()
        for number = 1, 7 do
            WindUI:Notification({
                Title = "Notification " .. number,
                Content = "Shown in order.",
                Icon = "solar:bell-bold",
                IconColor = AccentColor,
                Duration = 3,
            })
        end
    end,
})

-- Window tools, also in the "..." menu
local Manage = Settings:Group({
    Box = true,
    BoxBorder = true,
})

Manage:Button({ Title = "Favorites", Content = "Pin features to the top of their tab.", OnClick = function() Window:EditFavorites(true) end })
Manage:Button({ Title = "Presets", Content = "Save, load and share your settings.", OnClick = function() Window:OpenPresets() end })
Manage:Button({ Title = "Keybinds", Content = "See and change every key.", OnClick = function() Window:OpenKeybinds() end })
Manage:Button({ Title = "Theme editor", Content = "Build your own theme.", OnClick = function() Window:EditTheme() end })
Manage:Button({ Title = "Show tour", Content = "See the tabs again.", OnClick = function() Window:Tour() end })

-- Locked feature: covered until the right key is entered
local Premium = Window:Tab({
    Title = "Premium",
    Description = "Extra features. Needs a premium key.", -- text in the tour
    Icon = "solar:star-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
    Badge = "Pro",
})

local PremiumSection = Premium:Group({
    Box = true,
    BoxBorder = true,
})

PremiumSection:Paragraph({
    Title = "Premium tools",
    Content = "Auto farm boost and extra player tools.",
    Icon = "solar:star-bold",
    IconColor = AccentColor,
})

Premium:Lock({
    Title = "Locked",
    Content = "This feature is for premium users.",
    Icon = "solar:lock-bold",
    Prompt = "Have a premium? Type the key here",
    Key = "premium",

    OnUnlock = function()
        WindUI:Notification({
            Title = "Premium",
            Content = "Premium unlocked.",
            Icon = "solar:check-circle-bold",
            IconColor = AccentColor,
            Duration = 4,
        })
    end,
})

Window.OnValueChange:Connect(function(key, value)
    print("Changed:", key, value)
end)
