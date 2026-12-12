-- (Leel Frame) 가짜 와우 환경에서 toc 순서대로 불러 보고 ADDON_LOADED · PLAYER_LOGIN · 창 열기까지 돌려 봐요 (오류만 잡는 시험)
--   lua5.1 tools/mockrun.lua [LeelUI 켜짐 흉내: 1]
local withLeel = arg[1] == "1"
local frames, handlers = {}, {}
local magic
local mt = {}
mt.__index = function(t, k)
    if k == "GetStringWidth" or k == "GetWidth" or k == "GetHeight" or k == "GetTop" or k == "GetLeft" or k == "GetBottom" or k == "GetRight" or k == "GetFrameLevel" or k == "GetNumPoints" or k == "GetEffectiveScale" or k == "GetScale" or k == "GetAlpha" or k == "GetValue" or k == "GetVerticalScroll" or k == "GetLineHeight" or k == "GetNumLines" or k == "GetStringHeight" then
        return function() return 10 end
    end
    if k == "IsShown" then return function() return true end end
    if k == "GetText" then return function() return "" end end
    if k == "IsVisible" or k == "IsMouseOver" or k == "GetChecked" or k == "IsForbidden" or k == "HasFocus" or k == "IsDragging" then return function() return false end end
    if k == "GetFont" then return function() return "Fonts\\2002.TTF", 12, "" end end
    if k == "GetTexture" then return function() return 1 end end
    if k == "GetPoint" then return function() return "CENTER", nil, "CENTER", 0, 0 end end
    if k == "SetScript" then return function(self, ev, fn) rawset(self, "__s_" .. ev, fn) end end
    if k == "GetScript" then return function(self, ev) return rawget(self, "__s_" .. ev) end end
    if k == "HookScript" then return function(self, ev, fn) rawset(self, "__s_" .. ev, fn) end end
    if k == "RegisterEvent" then return function(self, ev) handlers[ev] = handlers[ev] or {}; table.insert(handlers[ev], self) end end
    if k == "GetParent" then return function() return magic() end end
    if k == "CreateAnimationGroup" or k == "CreateAnimation" or k == "CreateTexture" or k == "CreateFontString" or k == "CreateMaskTexture" or k == "CreateLine" then
        return function() return magic() end
    end
    return function() return nil end
end
mt.__call = function() return magic() end
function magic() return setmetatable({}, mt) end

local G = {}
setmetatable(_G, { __index = function(t, k)
    if k == "arg" or k == "LeelUI" or k:match("^LeelMap") or k == "LibStub" or k:match("^LeelUI_") or k:match("^LeelDungeon") or k:match("^LeelFrame") or k == "IsGraphicsSettingValueSupported" or k == "AntiAliasingSupported" or k == "issecretvalue" or k:match("^SLASH_") then return nil end
    local v = magic()
    rawset(t, k, v)
    return v
end })
CreateFrame = function(_, name) local f = magic(); if name then _G[name] = f end; frames[#frames + 1] = f; return f end
UIParent = magic(); WorldFrame = magic(); DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) print("CHAT", m) end }
Enum = {}
StaticPopupDialogs = {}; StaticPopup_Show = function() end
GetNumTalentTabs = function() return 3 end; GetNumTalents = function() return 0 end; GetTalentTabInfo = function() return nil end; GetNumSpecializations = function() return 1 end
ITEM_QUALITY_COLORS = {}; GetInventoryItemLink = function() return nil end
STANDARD_TEXT_FONT = "Fonts\\2002.TTF"
GetLocale = function() return "koKR" end
UnitName = function() return "슈엘" end
UnitClass = function() return "사냥꾼", "HUNTER", 3 end
UnitLevel = function() return 60 end
UnitFactionGroup = function() return "Horde" end
GetRealmName = function() return "서버" end
GetTime = function() return 1000 end
time = os.time; date = os.date
issecretvalue = function() return false end
InCombatLockdown = function() return false end
IsInInstance = function() return false, "none" end
IsInGroup = function() return false end
IsInRaid = function() return false end
GetNumGroupMembers = function() return 0 end
GetChannelList = function() return end
GetChannelName = function() return 0 end
UISpecialFrames = {}
tinsert = table.insert; tremove = table.remove; wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
strsplit = function(d, s) local o = {} for p in (s .. d):gmatch("(.-)" .. d:gsub("%p", "%%%0")) do o[#o + 1] = p end return unpack(o) end
strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
format = string.format; strlower = string.lower; strupper = string.upper; strsub = string.sub; strfind = string.find; gsub = string.gsub; strlen = string.len
floor = math.floor; ceil = math.ceil; abs = math.abs; max = math.max; min = math.min
hooksecurefunc = function() end
SlashCmdList = {}
C_Timer = { After = function() end, NewTicker = function() return magic() end, NewTimer = function() return magic() end }
C_AddOns = { IsAddOnLoaded = function(n) return withLeel and n == "LeelUI" end, LoadAddOn = function() end }
C_ChatInfo = { RegisterAddonMessagePrefix = function() return true end, SendAddonMessage = function() end }
LibStub = nil
bit = { band = function(a, b) return 0 end, lshift = function(a, b) return a * 2 ^ b end }
if withLeel then rawset(_G, "LeelUI", { FONT = "x", db = { lang = "ko" }, RollTest = function() end }) end
issecretvalue = function() return false end


-- 그래픽 설정 흉내 (사용자 PC에서 읽은 값)
local CV = { graphicsShadowQuality = "4", graphicsLiquidDetail = "2", graphicsParticleDensity = "4", graphicsSSAO = "4",
  graphicsDepthEffects = "3", graphicsComputeEffects = "3", graphicsSpellDensity = "2", graphicsProjectedTextures = "1",
  maxFPS = "120", maxFPSBk = "30", targetFPS = "60", useTargetFPS = "1", useMaxFPS = "1", useMaxFPSBk = "1",
  graphicsLightMode = "2", graphicsPBRLiquidDetail = "0", graphicsTextureResolution = "2", textureFilteringMode = "4",
  graphicsViewDistance = "9", graphicsEnvironmentDetail = "9", graphicsGroundClutter = "9", vrsValar = "0",
  RAIDsettingsEnabled = "0", MSAAQuality = "0", ffxAntiAliasingMode = "2", LowLatencyMode = "0", ResampleQuality = "2",
  Contrast = "50", Brightness = "50", Gamma = "1.0", bloomUserMult = "1", RenderScale = "1", ResampleSharpness = "0.2",
  gxapi = "D3D12", vsync = "0", gxMaxFrameLatency = "3", gxAdapter = "", physicsLevel = "1" }
for k, v in pairs(CV) do if k:match("^graphics") then CV["raidG" .. k:sub(2)] = v end end
GetCVar = function(k) return CV[k] end
GetCVarDefault = function(k) return CV[k] end
SetCVar = function(k, v) if CV[k] == nil then error("no cvar " .. k) end; CV[k] = tostring(v) end
C_CVar = { GetCVar = GetCVar, SetCVar = SetCVar, GetCVarDefault = GetCVarDefault }
C_VideoOptions = { GetGxAdapterInfo = function() return { { name = "NVIDIA GeForce RTX 3070", isExternal = false, isLowPower = false } } end,
  IsSecondaryLightingSupported = function() return true end, IsPBRWaterSupported = function() return true end,
  IsSpellVisualDensitySystemSupported = function() return true end }
GetPhysicalScreenSize = function() return 1920, 1080 end
UIParent.GetEffectiveScale = function() return 0.64 end
GetFramerate = function() return 97 end
GetNetStats = function() return 0, 0, 30, 38 end
IsGraphicsSettingValueSupported = function(c, v) return 0 end
IsGraphicsCVarValueSupported = function(c, v) return 0 end
AntiAliasingSupported = function() return true, true, true end
GameTooltip = magic()

local ns = {}
local function load(file)
    local f, err = loadfile(file)
    if not f then print("LOADFAIL", file, err) return end
    local ok, e = pcall(f, "LeelFrame", ns)
    if not ok then print("ERROR", file, e) end
end
for line in io.lines("LeelFrame.toc") do
    line = line:gsub("\r", "")
    if line:match("%.lua$") then load((line:gsub("\\", "/"))) end
end
local function fire(ev, ...)
    for _, f in ipairs(handlers[ev] or {}) do
        local fn = rawget(f, "__s_OnEvent")
        if fn then local ok, e = pcall(fn, f, ev, ...); if not ok then print("EVENT ERROR", ev, e) end end
    end
end
fire("ADDON_LOADED", "LeelFrame")
fire("PLAYER_LOGIN")
print("GPU", ns.GPU(), "score", ns.GpuScore(ns.GPU()))
for _, n in ipairs({ "GeForce GTX 1660 SUPER", "Radeon RX 6700 XT", "AMD Radeon(TM) Graphics", "Intel(R) UHD Graphics 620", "NVIDIA GeForce RTX 4090", "NVIDIA GeForce RTX 2060", "AMD Radeon RX 9070 XT", "Radeon RX 580" }) do print(" ", n, ns.GpuScore(n)) end
print("tier", ns.Classify())
ns.db.diag.result = { avg = 112, min = 55, p10 = 61, p20 = 88 }
print("tier+meas", ns.Classify(), "cap", ns.CapFor(88))
for _, t in ipairs(ns.TIER_ORDER) do
  local r = ns.Recommend(t, false); local rr = ns.Recommend(t, true)
  local s = {}
  for _, o in ipairs(ns.OPTS) do s[#s + 1] = o.key .. "=" .. tostring(r[o.key]) .. "/" .. tostring(rr[o.key]) end
  print(t, table.concat(s, " "))
end
print("diff mid", ns.Diff("mid", false), ns.Diff("mid", true))
for i = 1, 3 do local ok, e = pcall(ns.Toggle, i); print("tab", i, ok, e or "") end
local ok, e = pcall(ns.Apply, "mid", { cap = 80 }); print("apply", ok, e or "")
print("after", CV.graphicsShadowQuality, CV.graphicsLightMode, CV.raidGraphicsShadowQuality, CV.RAIDsettingsEnabled, CV.maxFPS, CV.ffxAntiAliasingMode, CV.LowLatencyMode, CV.useTargetFPS, CV.graphicsViewDistance)
print("diff after", ns.Diff("mid", false), ns.Diff("mid", true))
for i = 1, 3 do local ok, e = pcall(ns.ShowTab, i); print("tab again", i, ok, e or "") end
ns.db.meter = true; print("meter", pcall(ns.MeterUpdate))
print("revert", pcall(ns.Revert), CV.graphicsShadowQuality, CV.maxFPS)
print("slash", SlashCmdList.LEELFRAME ~= nil)
