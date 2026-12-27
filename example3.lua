local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/23bf1c84289ee7d51cbdca41423d662702bc7c70/windUI3"
))()

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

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
})

local Places = Window:Tab({
    Title = "Places",
    Icon = "solar:map-point-bold",
})

local Settings = Window:Tab({
    Title = "Settings",
    Icon = "solar:settings-bold",
    Pinned = true,
})

local Left = Main:Card({ Slot = "Left" })

Left:Toggle({
    Title = "Auto farm",
    Value = true,
    OnSwitch = function(value)
        print("Auto farm:", value)
    end,
})

Left:Toggle({
    Title = "Kill aura",
    Value = false,
    OnSwitch = function(value)
        print("Kill aura:", value)
    end,
})

Left:Slider({
    Title = "Walk speed",
    Value = 50,
    Min = 16,
    Max = 200,
    Step = 1,
    OnChange = function(value)
        print("Walk speed:", value)
    end,
})

Left:Dropdown({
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

Settings:Card("Left"):Dropdown({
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
