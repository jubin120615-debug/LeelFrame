-- Leel Frame / Launcher.lua
-- 미니맵 단추 (LeelLauncher-1.0 · 르엘 단독판끼리 단추 하나): 왼쪽 = 창 · 오른쪽 = 프레임 · 밝기
--   르엘 UI(통합판)가 켜져 있으면 단추는 르엘 UI 쪽이 맡아요 → /lframe · /르엘프레임 으로 열어요

local ADDON, ns = ...
local MEDIA = ns.MEDIA

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function()
    local db = ns.db; if not db then return end
    db.minimap = db.minimap or { hide = false, minimapPos = 200 }
    local LL = LibStub and LibStub("LeelLauncher-1.0", true)
    if not LL then return end
    LL:Register({
        id = "LeelFrame", title = "Leel Frame",
        icon = MEDIA .. "icon", groupIcon = MEDIA .. "leel", circle = MEDIA .. "circle", pill = MEDIA .. "pill22",
        db = db.minimap,
        T = function(s) return s end,
        desc = function() return "화질과 프레임 둘 다 잡는 그래픽 설정" end,
        wantButton = function() return db.button ~= false end,
        tipLeft = function() return "진단 · 점검표" end,
        tipRight = function() return "프레임 · 밝기" end,
        onLeft = function() ns.Toggle(1) end,
        onRight = function() ns.Toggle(3) end,
    })
end)
