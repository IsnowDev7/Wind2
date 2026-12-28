--[[
    Ruta — Cash Farm / Remote Spy
    Target: Place 104711863723077 (Ruta), client-side ReplicatedStorage dump only.

    GROUND TRUTH, read before you tune anything:
    The uploaded .rbxm only contained ReplicatedStorage. Every remote that
    actually PAYS cash (Jeepney.Sakay, Sukli, Give, TripScore, Goals,
    Streak, RewardedAd, Race, Konduktor, DynoRun, Egg, Ride, Service) lives
    under ReplicatedStorage.Jeepney and is confirmed real — I read its name
    straight out of the place's instance tree. What is NOT in that dump is
    the LocalScript that calls :FireServer on them, so I do not know, and
    will not guess, their argument shape. Scanned ReplicatedStorage.Jeepney
    scripts (Drops, GoalRules, FarePass, Fueling, EggRules...) for FireServer
    call sites and found none — they're pure client VFX/data modules, the
    firing code sits in StarterPlayerScripts, which this dump didn't have.

    So instead of inventing payloads, this is a RECORD-AND-REPLAY remote
    spy: it hooks __namecall to log the exact args the game itself sends
    the first time you do the real action (board a passenger, give change,
    finish a trip...), then on your say-so it replays that exact call on a
    loop. It can't know whether the server's validation (distance, timing,
    passenger state) will accept a replay with stale args — that's on you
    to watch in the Output while the first few cycles run.

    Needs a __namecall hookable executor (hookmetamethod / newcclosure /
    getnamecallmethod / checkcaller). No offsets, no struct layouts — this
    build has none to need.
]]

local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Wind2/74082219d83e6b94d4bee9ab9e81c12f4e0de92f/windUI3"
))()

assert(hookmetamethod and newcclosure and getnamecallmethod and checkcaller,
    "Ruta Cash Farm: this executor has no __namecall hook support (hookmetamethod/newcclosure/getnamecallmethod/checkcaller) — can't spy or replay remotes without it.")

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local JeepneyFolder = ReplicatedStorage:WaitForChild("Jeepney")

-- Every RemoteEvent/RemoteFunction confirmed to live directly under
-- ReplicatedStorage.Jeepney in the dumped tree. Not all of these pay cash —
-- Sakay/Sukli/Give/TripScore/Goals/Streak/RewardedAd/Race/Konduktor/DynoRun
-- are the plausible ones by name; the rest (Cockpit, Garage, HitPerson,
-- Crashed, Spawn, TutorialDone, Region, Season, Fix) are kept spy-only so
-- you can see what they carry too.
local WATCHED_REMOTES = {
    "Sakay", "Sukli", "Give", "TripScore", "Goals", "Streak",
    "RewardedAd", "Race", "Konduktor", "DynoRun", "Egg", "Ride", "Service",
    "Cockpit", "Garage", "HitPerson", "Crashed", "Spawn", "TutorialDone",
    "Region", "Season", "Fix",
}

local RemoteByName = {}
for _, name in WATCHED_REMOTES do
    local inst = JeepneyFolder:FindFirstChild(name)
    if inst then
        RemoteByName[name] = inst
    end
end

-- name -> { args = {...}, n = select('#', ...), at = os.clock() }
local Captures = {}
-- name -> { farming = bool, interval = number, failures = number }
local FarmState = {}
for name in RemoteByName do
    FarmState[name] = { farming = false, interval = 2, failures = 0 }
end

local function describeArgs(args, n)
    local parts = {}
    for i = 1, n do
        local v = args[i]
        local ok, text = pcall(function()
            if typeof(v) == "Instance" then
                return "Instance<" .. v:GetFullName() .. ">"
            elseif typeof(v) == "table" then
                return HttpService:JSONEncode(v)
            else
                return tostring(v)
            end
        end)
        parts[i] = ok and text or "<unprintable>"
    end
    return table.concat(parts, ", ")
end

local SpyEnabled = false
local OldNamecall
OldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if SpyEnabled and method == "FireServer" and not checkcaller() then
        local name = self.Name
        if RemoteByName[name] == self then
            local args = { ... }
            local n = select("#", ...)
            Captures[name] = { args = args, n = n, at = os.clock() }
            print(("[Ruta Spy] %s:FireServer(%s)"):format(name, describeArgs(args, n)))
        end
    end
    return OldNamecall(self, ...)
end))

local function replay(name)
    local remote = RemoteByName[name]
    local cap = Captures[name]
    if not remote or not cap then
        return false, "no capture saved for " .. name
    end
    return pcall(function()
        remote:FireServer(unpack(cap.args, 1, cap.n))
    end)
end

local farmThreads = {}
local function startFarming(name)
    local state = FarmState[name]
    if state.farming then return end
    state.farming = true
    state.failures = 0
    farmThreads[name] = task.spawn(function()
        while state.farming do
            local ok, err = replay(name)
            if not ok then
                state.failures += 1
                warn(("[Ruta Farm] %s replay failed (%d/3): %s"):format(name, state.failures, tostring(err)))
                if state.failures >= 3 then
                    state.farming = false
                    WindUI:Notify({
                        Title = "Farm stopped",
                        Content = name .. " failed 3 times in a row — check Output, the captured args may be stale.",
                        Icon = "solar:danger-triangle-bold",
                        Duration = 6,
                    })
                    break
                end
            else
                state.failures = 0
            end
            task.wait(state.interval)
        end
    end)
end

local function stopFarming(name)
    FarmState[name].farming = false
end

-- ===== UI =====

local Window = WindUI:Window({
    Title = "Ruta",
    Subtitle = "Cash Farm",
    Author = "by IsnowDev",
    ToggleKey = Enum.KeyCode.RightShift,
})

local Main = Window:Tab({
    Title = "Cash Farm",
    Icon = "solar:wallet-money-bold",
})

local SpyCard = Main:Card({ Slot = "Wide", Title = "Remote spy" })

SpyCard:Paragraph({
    Title = "How this works",
    Content = "Turn the spy on, then do the real action once in-game (board a passenger for Sakay, give change for Sukli, finish a trip for TripScore...). Each capture shows in the Output (F9). Then flip that remote's farm toggle below to replay it on a loop.",
    Icon = "solar:info-circle-bold",
    IconColor = "Blue",
})

SpyCard:Toggle({
    Title = "Spy mode",
    Value = false,
    OnSwitch = function(value)
        SpyEnabled = value
        WindUI:Notify({
            Title = "Ruta spy",
            Content = value and "Watching Jeepney remotes — do the real action in-game now." or "Spy paused.",
            Icon = "solar:radar-bold",
        })
    end,
})

SpyCard:Button({
    Title = "Scan leaderstats",
    Icon = "solar:magnifer-bold",
    OnClick = function()
        local stats = LocalPlayer:FindFirstChild("leaderstats")
        if not stats then
            WindUI:Notify({ Title = "No leaderstats", Content = "LocalPlayer has no leaderstats folder yet.", Icon = "solar:danger-triangle-bold" })
            return
        end
        print("[Ruta] leaderstats:")
        for _, v in stats:GetChildren() do
            print(("  %s (%s) = %s"):format(v.Name, v.ClassName, tostring(v:IsA("ValueBase") and v.Value or "?")))
        end
        WindUI:Notify({ Title = "leaderstats dumped", Content = "Check the Output for the real cash stat's name — it's not in the ReplicatedStorage dump.", Icon = "solar:clipboard-list-bold" })
    end,
})

local FarmCard = Main:Card({ Slot = "Wide", Title = "Farm captured remotes" })

FarmCard:Slider({
    Title = "Replay interval (sec, applies to new starts)",
    Value = 2,
    Min = 0.5,
    Max = 10,
    Step = 0.5,
    OnChange = function(value)
        for _, state in FarmState do
            state.interval = value
        end
    end,
})

for _, name in WATCHED_REMOTES do
    if RemoteByName[name] then
        FarmCard:Toggle({
            Title = "Farm " .. name,
            Value = false,
            OnSwitch = function(value)
                if value then
                    if not Captures[name] then
                        WindUI:Notify({
                            Title = "Nothing captured",
                            Content = "No " .. name .. " call recorded yet. Enable spy mode and trigger it for real first.",
                            Icon = "solar:danger-triangle-bold",
                        })
                        return
                    end
                    startFarming(name)
                else
                    stopFarming(name)
                end
            end,
        })
    end
end

FarmCard:Button({
    Title = "Copy all captures to clipboard",
    Icon = "solar:copy-bold",
    OnClick = function()
        local lines = {}
        for name, cap in Captures do
            lines[#lines + 1] = ("%s: %s"):format(name, describeArgs(cap.args, cap.n))
        end
        local text = table.concat(lines, "\n")
        if setclipboard then
            setclipboard(text)
        end
        print("[Ruta] all captures:\n" .. text)
        WindUI:Notify({ Title = "Captures copied", Content = #lines .. " remote(s) captured so far.", Icon = "solar:copy-bold" })
    end,
})

Main:Card({ Slot = "Small", Title = "Stop everything" }):Button({
    Title = "Stop all farming + unhook spy",
    Icon = "solar:stop-bold",
    OnClick = function()
        for name in FarmState do
            stopFarming(name)
        end
        SpyEnabled = false
        WindUI:Notify({ Title = "Stopped", Content = "All farm loops stopped. Spy hook left in place but disabled (flip Spy mode back on if you need it).", Icon = "solar:check-circle-bold" })
    end,
})
