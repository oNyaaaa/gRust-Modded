if not SERVER then return end
require("http")
util.AddNetworkString("gRust.SendChatConsole")
local Str = CreateConVar("exGetDiscord", "Yys2Tt3tU", {FCVAR_ARCHIVE})
-- =====================================================
-- CONFIG (EDIT EVERYTHING YOU NEED HERE)
-- =====================================================
local CONFIG = {
    -- Discord
    DISCORD_INVITE = "https://discord.gg/" .. Str:GetString(),
    -- Timers
    DISCORD_AD_INTERVAL = 60 * 5, -- 7 minutes
    PLAYER_COUNT_INTERVAL = 60 * 5, -- 5 minutes
    -- Privacy
    LOG_IP_ADDRESS = true
}

-- =====================================================
-- UTIL FUNCTIONS
-- =====================================================
local function SteamProfileURL(ply)
    return "https://steamcommunity.com/profiles/" .. ply:SteamID64()
end

local function TimeStamp()
    return os.date("%Y-%m-%d %H:%M:%S")
end

-- =====================================================
-- PLAYER CONNECT
-- =====================================================
hook.Add("PlayerInitialSpawn", "AIO_PlayerJoin", function(ply)
    timer.Simple(5, function()
        net.Start("gRust.SendChatConsole")
        net.WriteString(" Join our Discord: " .. CONFIG.DISCORD_INVITE)
        net.Send(ply)
    end)
end)

-- =====================================================
-- DISCORD AUTO PROMOTION (CHAT)
-- =====================================================
timer.Create("AIO_DiscordAd", CONFIG.DISCORD_AD_INTERVAL, 0, function()
    for _, ply in ipairs(player.GetAll()) do
        net.Start("gRust.SendChatConsole")
        net.WriteString(" Join our discord: " .. CONFIG.DISCORD_INVITE)
        net.Send(ply)
    end
end)

-- =====================================================
-- PLAYER COUNT ANNOUNCEMENT
-- =====================================================
timer.Create("AIO_PlayerCount", CONFIG.PLAYER_COUNT_INTERVAL, 0, function()
    local count = #player.GetHumans()
    local max = game.MaxPlayers()
    local ts = TimeStamp()
    print(tostring(ts) .. " - Players Online: " .. count .. "/" .. max)
    for _, ply in ipairs(player.GetHumans()) do
        net.Start("gRust.SendChatConsole")
        net.WriteString(tostring(ts) .. " - Players Online: " .. count .. "/" .. max)
        net.Send(ply)
    end
end)