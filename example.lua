local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/7f86e6dc9a62fb0666517dfbd0677949c10cb4a6/windUI2"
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
    Icon = "solar:home-2-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
})

local Settings = Window:Tab({
    Title = "Settings",
    Icon = "solar:settings-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
})

local Info = Window:Tab({
    Title = "Info",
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

-- Locked feature: covered until the right key is entered
local Premium = Window:Tab({
    Title = "Premium",
    Icon = "solar:star-bold",
    IconColor = AccentColor,
    SelectedIconColor = AccentColor,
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
