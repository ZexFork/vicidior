local validEmotes = {
    ["/no"] = true,
    ["/yes"] = true,
    ["/love"] = true,
    ["/furious"] = true,
    ["/idk"] = true,
    ["/sleep"] = true,
    ["/rolleyes"] = true,
    ["/fp"] = true,
    ["/wave"] = true,
    ["/omg"] = true,
    ["/dance"] = true,
    ["/fold"] = true
}

local mirror_emote = true
local emoteCooldown = false

-- 1. THREAD KHUSUS: LOOP MEMUKUL NPC TYPE 11
runThread(function()
    while true do
        local bot = getBot()
        if bot ~= nil and bot:isInWorld() then
            -- Pakai global shortcut getNPCs() langsung sesuai Docs
            local npcs = getNPCs()
            for _, npc in ipairs(npcs) do
                if npc.type == 11 then
                    bot:hit(npc.id) -- Memukul NPC via npc.id
                end
            end
        end
        sleep(5000)
    end
end)

-- 2. THREAD KHUSUS: PING /STATUS TIAP 15 DETIK
runThread(function()
    while true do
        local bot = getBot()
        if bot ~= nil and bot:isInWorld() then
            bot:say("/status")
        end
        sleep(15000)
    end
end)

-- 3. EVENT LISTENER: BACA BALASAN /STATUS (GAME MESSAGE) & WARP
addEvent(Event.game_message, function(message)
    local bot = getBot()
    if bot ~= nil and bot:isInWorld() then
        local cleanMessage = removeColor(message)
        
        -- Jika pesan dari server mengandung kata "haunted"
        if string.find(string.lower(cleanMessage), "haunted") then
            print("[" .. bot.name .. "] Status Haunted terdeteksi! Warping to QPBOSS|HAUNTBOT...")
            bot:warp("QPBOSS", "HAUNTBOT")
        end
    end
end)

-- 4. EVENT LISTENER: DETEKSI EMOTE ONACTION (VARIANTLIST)
addEvent(Event.variantlist, function(varlist, netid)
    local bot = getBot()
    
    if bot ~= nil and mirror_emote and varlist:get(0):getString() == "OnAction" then
        local emote = varlist:get(1):getString()
        
        if validEmotes[emote] and not emoteCooldown then
            emoteCooldown = true
            bot:say(emote)
            
            runThread(function()
                sleep(3000)
                emoteCooldown = false
            end)
        end
    end
end)

-- MENJALANKAN LISTENER UTAMA KONTINU (24 JAM)
listenEvents(86400)
