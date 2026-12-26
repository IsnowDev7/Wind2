local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/2243cf223f8a6dafaf30d5a22125abbd09ddf78b/windUI2"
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

-- Every tab uses the same look
local function AddTab(title, description, icon, badge)
    return Window:Tab({
        Title = title,
        Description = description, -- text in the tour
        Icon = icon,
        IconColor = AccentColor,
        SelectedIconColor = AccentColor,
        Badge = badge, -- change later: Tab:Badge(3), Tab:Badge(nil)
    })
end

-- One glass box around several components
local function AddBox(tab, title)
    local box = tab:Group({
        Box = true,
        BoxBorder = true,
    })

    if title then
        box:Label({
            Text = title,
            Weight = "Medium",
            TextColor = "SecondaryForeground",
            IsPadding = true,
        })
    end

    return box
end

local function Notify(title, content, icon)
    WindUI:Notification({
        Title = title,
        Content = content,
        Icon = icon or "solar:bolt-bold",
        IconColor = AccentColor,
        Duration = 4,
    })
end

local Main = AddTab("Main", "Welcome page and quick actions.", "solar:home-2-bold")
local Inputs = AddTab("Inputs", "Switches, sliders, lists, keys and colors.", "solar:slider-vertical-bold")
local Buttons = AddTab("Buttons", "Buttons, menus, dialogs and notifications.", "solar:cursor-bold")
local Layout = AddTab("Layout", "Text, pictures, code and ways to arrange things.", "solar:widget-5-bold")
local Status = AddTab("Status", "Warnings, stats, progress and logs.", "solar:shield-warning-bold")
local Data = AddTab("Data", "Graphs and a table.", "solar:chart-bold-duotone", "New")
local Settings = AddTab("Settings", "Favorites, presets, keys and themes.", "solar:settings-bold")
local Premium = AddTab("Premium", "Extra features. Needs a premium key.", "solar:lock-bold", "Pro")

----------------------------------------------------------------
-- MAIN
----------------------------------------------------------------
local Welcome = AddBox(Main)

-- Paragraph
Welcome:Paragraph({
    Title = "Welcome to Isnow Hub",
    Content = "Every component of WindUI v2 Modded is in this example.",
    Icon = "solar:widget-5-bold",
    IconColor = AccentColor,
})

-- Switch
Welcome:Switch({
    Title = "Auto Farm",
    Content = "Enable or disable auto farming.",
    Value = false,
    Flag = "AutoFarm", -- a Flag saves the value and adds it to presets
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        print("Auto Farm:", value)
    end,
})

-- Slider
Welcome:Slider({
    Title = "Walk Speed",
    Content = "Adjust the player walk speed.",
    Value = 16,
    Min = 16,
    Max = 200,
    Step = 1,
    Flag = "WalkSpeed",
    AccentColor = AccentColor,

    OnChange = function(value)
        print("Walk Speed:", value)
    end,
})

-- Button
Welcome:Button({
    Title = "Pick favorites",
    Icon = "solar:star-bold",
    AccentColor = AccentColor,
    TitleColor = AccentForegroundColor,

    OnClick = function()
        Window:OpenFavorites(Main) -- the first one you check becomes #1
    end,
})

-- Image: png or jpg link
local Picture = AddBox(Main, "Image")

Picture:Image({
    Image = ScriptImage,
    AspectRatio = 16 / 9,
    ScaleType = "Crop", -- "Fit" shows the whole picture
    Preview = true, -- tap the picture to open it big
})

----------------------------------------------------------------
-- INPUTS
----------------------------------------------------------------
local Toggles = AddBox(Inputs, "On and off")

Toggles:Switch({
    Title = "Switch",
    Value = true,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        print("Switch:", value)
    end,
})

-- Checkbox
Toggles:Checkbox({
    Title = "Checkbox",
    Content = "Small on and off box.",
    Value = false,
    Flag = "Checkbox",
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnCheckbox = function(value)
        print("Checkbox:", value)
    end,
})

local Numbers = AddBox(Inputs, "Numbers")

Numbers:Slider({
    Title = "Slider",
    Value = 50,
    Min = 0,
    Max = 100,
    Step = 1,
    AccentColor = AccentColor,

    OnChange = function(value)
        print("Slider:", value)
    end,
})

-- RangeSlider
Numbers:RangeSlider({
    Title = "Range Slider",
    Min = 1,
    Max = 100,
    Value = { 10, 60 },
    Flag = "EnemyLevel",

    OnChange = function(low, high)
        print("Range:", low, high)
    end,
})

-- Stepper
Numbers:Stepper({
    Title = "Stepper",
    Content = "Hold a button to keep going.",
    Value = 5,
    Min = 0,
    Max = 50,
    Step = 1,
    Flag = "Stepper",

    OnChange = function(value)
        print("Stepper:", value)
    end,
})

local Writing = AddBox(Inputs, "Text, key and color")

-- Input
Writing:Input({
    Title = "Input",
    Placeholder = "Player name",
    Value = "",
    Flag = "PlayerName",

    OnChange = function(text)
        print("Input:", text)
    end,
})

-- Keybind
Writing:Keybind({
    Title = "Keybind",
    Content = "Tap the key, then press a new one.",
    KeyCode = Enum.KeyCode.G,
    CanToggled = true,
    Flag = "ExampleKey",

    OnKeyCode = function(key)
        print("Key pressed:", key.Name)
    end,
})

-- Colorpicker
Writing:Colorpicker({
    Title = "Color Picker",
    Color = Color3.fromRGB(0, 230, 200),
    IsTransparent = true,
    Flag = "EspColor",

    OnChange = function(color, transparency)
        print("Color:", color, transparency)
    end,
})

local Lists = AddBox(Inputs, "Lists")

-- Dropdown: one choice
Lists:Dropdown({
    Title = "Dropdown",
    Options = { "Sword", "Bow", "Staff" },
    Selected = "Sword",
    AllowNone = false,
    Flag = "Weapon",

    OnChange = function(value)
        print("Dropdown:", value)
    end,
})

-- Dropdown: several choices
Lists:Dropdown({
    Title = "Multi Dropdown",
    Options = { "Coins", "Gems", "Chests" },
    Selected = { "Coins" },
    IsMulti = true,
    AllowNone = true,

    OnChange = function(list)
        print("Multi Dropdown:", table.concat(list, ", "))
    end,
})

-- Segmented
Lists:Segmented({
    Title = "Segmented",
    Options = { "Safe", "Normal", "Fast" },
    Value = "Normal",
    Flag = "FarmMode",

    OnChange = function(value)
        print("Segmented:", value)
    end,
})

-- Radio
Lists:Radio({
    Title = "Radio",
    Options = {
        { Title = "Nearest", Content = "Closest enemy first" },
        { Title = "Lowest HP", Content = "Finish weak enemies first" },
        { Title = "Boss only" },
    },
    Value = "Nearest",
    Flag = "TargetMode",

    OnChange = function(value)
        print("Radio:", value)
    end,
})

-- Chips
Lists:Chips({
    Title = "Chips",
    Options = { "Coins", "Gems", "Chests", "Fruits", "Weapons", "Keys" },
    Value = { "Coins", "Gems" },
    -- Max = 3, -- at most 3 at the same time
    Flag = "Collect",

    OnChange = function(list)
        print("Chips:", table.concat(list, ", "))
    end,
})

----------------------------------------------------------------
-- BUTTONS
----------------------------------------------------------------
local Press = AddBox(Buttons, "Buttons")

Press:Button({
    Title = "Button",
    Icon = "solar:cursor-bold",
    Badge = "Beta", -- Badge works on most components

    OnClick = function()
        Notify("Button", "You pressed it.")
    end,
})

-- ButtonGroup: several buttons in one row
Press:ButtonGroup({
    Title = "Button Group",
    Actions = {
        {
            Title = "Yes",
            AccentColor = AccentColor,
            TitleColor = AccentForegroundColor,
            OnClick = function()
                print("Yes")
            end,
        },
        {
            Title = "No",
            AccentColor = AccentColor,
            TitleColor = AccentForegroundColor,
            OnClick = function()
                print("No")
            end,
        },
    },
})

-- HoldButton
Press:HoldButton({
    Title = "Hold Button",
    Content = "Hold until the ring is full.",
    ButtonTitle = "Hold",
    Duration = 1.2,

    OnClick = function()
        Notify("Hold Button", "Confirmed.")
    end,
})

-- HoldMenu
Press:HoldMenu({
    Title = "Hold Menu",
    Content = "Hold here, or tap the dots.",
    Options = {
        {
            Title = "Copy name",
            Icon = "lucide:copy",
            OnClick = function()
                print("Copy name")
            end,
        },
        {
            Title = "Delete",
            Icon = "solar:close-circle-bold",
            Color = "Red",
            OnClick = function()
                print("Delete")
            end,
        },
    },
})

local Messages = AddBox(Buttons, "Messages")

-- Notification
Messages:Button({
    Title = "Notification",
    Icon = "solar:bell-bold",

    OnClick = function()
        Notify("Isnow Hub", "Notification test.")
    end,
})

-- At most 4 notifications show at once, the rest wait their turn.
-- WindUI:SetNotificationLimit(3) changes that number.
Messages:Button({
    Title = "Notification queue (7)",
    Icon = "solar:bell-bold",

    OnClick = function()
        for number = 1, 7 do
            Notify("Notification " .. number, "Shown in order.")
        end
    end,
})

-- Dialog
Messages:Button({
    Title = "Dialog",
    Icon = "solar:info-circle-bold",

    OnClick = function()
        Window:Dialog({
            Title = "Reset everything?",
            Content = "This is only a test.",
            Icon = "solar:info-circle-bold",
            Actions = {
                {
                    Title = "Cancel",
                    OnClick = function(dialog)
                        dialog:Close()
                    end,
                },
                {
                    Title = "Reset",
                    AccentColor = AccentColor,
                    TitleColor = AccentForegroundColor,
                    OnClick = function(dialog)
                        dialog:Close()
                        Notify("Dialog", "Reset pressed.")
                    end,
                },
            },
        }):Open()
    end,
})

----------------------------------------------------------------
-- LAYOUT
----------------------------------------------------------------
-- Label
Layout:Label({
    Text = "Label: big text",
    Weight = "Medium",
    TextSize = 22,
    IsPadding = true,
})

-- Divider and Space
Layout:Divider({ IsPadding = true })
Layout:Space({ Height = 4 })

-- HStack: side by side
local Row = Layout:HStack({})
Row:Button({ Title = "HStack 1", OnClick = function() print("Left") end })
Row:Button({ Title = "HStack 2", OnClick = function() print("Right") end })

-- VStack: below each other
local Column = Layout:VStack({})
Column:Paragraph({ Title = "VStack 1", Content = "First row" })
Column:Paragraph({ Title = "VStack 2", Content = "Second row" })

-- Group: side by side in one glass box
local Pair = Layout:Group({
    Box = true,
    BoxBorder = true,
    Direction = "Horizontal",
})
Pair:Paragraph({ Title = "Group", Content = "Left side" })
Pair:Paragraph({ Title = "Group", Content = "Right side" })

-- Accordion: opens and closes
local More = Layout:Accordion({
    Title = "Accordion",
    Content = "Tap to open.",
    Icon = "solar:info-circle-bold",
    Opened = false,
})

More:Paragraph({
    Title = "Hidden content",
    Content = "Any component can be placed in here.",
})

More:Switch({
    Title = "Switch in an accordion",
    Value = false,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,
})

-- Code
Layout:Code({
    Title = "Code",
    Code = 'local message = "Hello"\nprint(message)',
})

-- Viewport: shows a 3D object
local Cube = Instance.new("Part")
Cube.Size = Vector3.new(4, 4, 4)
Cube.Color = Color3.fromRGB(0, 230, 200)
Cube.Material = Enum.Material.Neon

Layout:Viewport({
    Object = Cube,
    Height = 180,
    Interactive = true, -- drag to turn it
})

----------------------------------------------------------------
-- STATUS
----------------------------------------------------------------
-- Warning: red alert, always on top of this tab (Pinned = true)
Status:Warning({
    Title = "Do not close this window",
    Content = "Auto Farm is running. Closing the hub stops it.",
    Pinned = true,
})

-- Banner
local State = Status:Banner({
    Type = "Info", -- Info, Success, Warning, Error, Loading
    Title = "Ready",
    Content = "The buttons below change this banner.",
})

-- Stat: green glow when the number grows, red glow when it drops
local Cash = Status:Stat({
    Title = "Cash (demo)",
    Value = 40000,
    Prefix = "$",
    -- Source = "leaderstats.Coins", -- reads a live value from your player
    -- Compact = true,               -- 1.24M instead of 1,240,000
})

local StatRow = Status:Group({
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
    Suffix = " ms",
    LowerIsBetter = true, -- going up is red, going down is green
    Interval = 1,

    Source = function()
        return math.round(game:GetService("Players").LocalPlayer:GetNetworkPing() * 1000)
    end,
})

local CashButtons = AddBox(Status)

CashButtons:ButtonGroup({
    Title = "Change the cash",
    Actions = {
        {
            Title = "Gain",
            AccentColor = AccentColor,
            TitleColor = AccentForegroundColor,
            OnClick = function()
                Cash:Add(5000)
                State:Set("Success", "Cash went up", "+$5,000")
            end,
        },
        {
            Title = "Lose",
            AccentColor = AccentColor,
            TitleColor = AccentForegroundColor,
            OnClick = function()
                Cash:Add(-5000)
                State:Set("Error", "Cash went down", "-$5,000")
            end,
        },
    },
})

local Waiting = AddBox(Status, "Progress")

-- Progress
local Bar = Waiting:Progress({
    Title = "Progress",
    Value = 40,
    Min = 0,
    Max = 100,
    AccentColor = AccentColor,
})

-- Ring
local Cooldown = Waiting:Ring({
    Title = "Ring",
    Content = "Round progress or countdown.",
    Value = 75,
})

-- Steps
local Teleport = Waiting:Steps({
    Title = "Steps",
    Steps = { "Loading", "Teleporting", "Done" },
})

Waiting:Button({
    Title = "Run all three",
    AccentColor = AccentColor,
    TitleColor = AccentForegroundColor,

    OnClick = function()
        State:Set("Loading", "Working", "This takes 5 seconds.")
        Cooldown:Countdown(5)
        Teleport:Set(1)

        for value = 0, 100, 5 do
            Bar:Set(value)
            if value == 50 then
                Teleport:Next() -- Teleport:Fail("No server") shows an error
            end
            task.wait(0.25)
        end

        Teleport:Finish()
        State:Set("Success", "Finished", "All steps are done.")
    end,
})

-- Console
local Log = Status:Console({
    Title = "Console",
    Height = 150,
})

Log:Log("Hub loaded")
Log:Success("All components are ready")
Log:Warn("This is a warning")
Log:Error("This is an error")

----------------------------------------------------------------
-- DATA
----------------------------------------------------------------
-- Live line: reads Source every Interval seconds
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

-- Bars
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

-- Pie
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

-- Table
local Players = Data:Table({
    Title = "Table",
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
        print("Row:", row[1])
    end,
})

Data:Button({
    Title = "Add player",

    OnClick = function()
        Players:Add({ "Guest" .. math.random(100, 999), math.random(1, 99), math.random(100, 99999) })
    end,
})

----------------------------------------------------------------
-- SETTINGS
----------------------------------------------------------------
-- These are also in the "..." menu at the top
local Manage = AddBox(Settings, "Hub tools")

Manage:Button({
    Title = "Favorites",
    Content = "Check what you like. #1 goes to the top.",
    OnClick = function()
        Window:OpenFavorites(Main)
    end,
})

Manage:Button({
    Title = "Presets",
    Content = "Save, load and share your settings.",
    OnClick = function()
        Window:OpenPresets()
    end,
})

Manage:Button({
    Title = "Keybinds",
    Content = "See and change every key.",
    OnClick = function()
        Window:OpenKeybinds()
    end,
})

Manage:Button({
    Title = "Theme editor",
    Content = "Build your own theme.",
    OnClick = function()
        Window:EditTheme()
    end,
})

Manage:Button({
    Title = "Search",
    Content = "Find a tab or a component.",
    OnClick = function()
        Window:Search()
    end,
})

Manage:Button({
    Title = "Show tour",
    Content = "See the tabs again.",
    OnClick = function()
        Window:Tour()
    end,
})

local WindowBox = AddBox(Settings, "Window")

WindowBox:Switch({
    Title = "Glass Refraction",
    Content = "Enable or disable the glass refraction effect.",
    Value = Window.IsRefraction,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        Window.IsRefraction = value
    end,
})

WindowBox:Switch({
    Title = "Anonymous Profile",
    Content = "Hide your profile information.",
    Value = false,
    EnabledAccentColor = AccentColor,
    EnabledIconColor = AccentForegroundColor,

    OnSwitch = function(value)
        Window.User.Anonymous = value
    end,
})

WindowBox:Button({
    Title = "Go to Main",
    Icon = "solar:home-2-bold",

    OnClick = function()
        Main:Select()
    end,
})

----------------------------------------------------------------
-- PREMIUM
----------------------------------------------------------------
local PremiumBox = AddBox(Premium)

PremiumBox:Paragraph({
    Title = "Premium tools",
    Content = "Auto farm boost and extra player tools.",
    Icon = "solar:star-bold",
    IconColor = AccentColor,
})

-- Lock: covers the tab until the right key is entered
Premium:Lock({
    Title = "Locked",
    Content = "This feature is for premium users.",
    Icon = "solar:lock-bold",
    Prompt = "Have a premium? Type the key here",
    Key = "premium",

    OnUnlock = function()
        Notify("Premium", "Premium unlocked.", "solar:check-circle-bold")
    end,
})

Window.OnValueChange:Connect(function(key, value)
    print("Changed:", key, value)
end)
