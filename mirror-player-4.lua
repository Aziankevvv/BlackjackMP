-- Mirror client for the new player station beside seat 1.
-- Install logo.nfp, card.nfp and cardBack.nfp in this computer's root.
local modemSide = "bottom"
local mainChannel = 5
local playerChannel = 40

-- Leave nil to discover a directly attached speaker or choose a network speaker.
-- Alternatively set an exact name here, e.g. "speaker_51".
local speakerName = nil
local speakerConfigPath = "/blackjack-mirror-speaker.cfg"

local modem = peripheral.wrap(modemSide)
if not modem or not modem.open then error("No modem on " .. modemSide) end
modem.open(playerChannel)

local function findSpeaker()
    if speakerName then
        if peripheral.getType(speakerName) == "speaker" then
            return peripheral.wrap(speakerName)
        end
        return nil
    end
    for _, side in ipairs({"left", "right", "top", "bottom", "front", "back"}) do
        if peripheral.getType(side) == "speaker" then return peripheral.wrap(side) end
    end
end

local function configureSpeaker()
    if speakerName or findSpeaker() then return end

    if fs.exists(speakerConfigPath) then
        local file = fs.open(speakerConfigPath, "r")
        if file then
            local savedName = file.readLine()
            file.close()
            if savedName and peripheral.getType(savedName) == "speaker" then
                speakerName = savedName
                return
            end
        end
    end

    local names = {}
    for _, name in ipairs(peripheral.getNames()) do
        if peripheral.getType(name) == "speaker" then names[#names + 1] = name end
    end
    table.sort(names)
    if #names == 0 then return end

    print("Choose the speaker for this player.")
    print("A tone plays on each speaker in turn.")
    for _, name in ipairs(names) do
        local speaker = peripheral.wrap(name)
        if speaker then pcall(speaker.playNote, "pling", 1, 18) end
        write("Heard at this seat (" .. name .. ")? y/n: ")
        local answer = string.lower(read())
        if answer == "y" then
            local file = fs.open(speakerConfigPath, "w")
            if not file then error("Cannot save speaker selection.") end
            file.writeLine(name)
            file.close()
            speakerName = name
            return
        end
    end
    print("No speaker selected. The game will run without sound.")
end

local sounds = {
    win = {"pling", {16, 20}},
    lose = {"bass", {8, 5}},
    bust = {"basedrum", {12, 8}},
    push = {"bell", {12, 12}},
    deposit = {"bell", {16}}
}

local function playSounds()
    while true do
        local _, name = os.pullEvent("blackjack_mirror_sound")
        local sound = sounds[name]
        local speaker = sound and findSpeaker()
        if speaker then
            for _, pitch in ipairs(sound[2]) do
                local ok = pcall(speaker.playNote, sound[1], 1, pitch)
                if not ok then break end
                sleep(0.12)
            end
        end
    end
end

local function runMirror()
    while true do
        local event = {os.pullEvent()}
        if event[1] == "modem_message" then
            local message = event[5]
            if event[3] == playerChannel and event[4] == mainChannel and type(message) == "table" then
                local command = message[1]
                if command == "clear" then
                    term.clear()
                elseif command == "line" then
                    term.setCursorPos(1, message[2])
                    term.clearLine()
                elseif command == "background" then
                    term.setBackgroundColor(message[2])
                elseif command == "cursor" then
                    term.setCursorPos(message[2], message[3])
                elseif command == "text" then
                    term.setTextColor(message[2])
                elseif command == "write" then
                    term.write(tostring(message[2]))
                elseif command == "pic" then
                    local files = {logo = "/logo.nfp", card = "/card.nfp", back = "/cardBack.nfp"}
                    local path = files[message[2]]
                    if path and fs.exists(path) then
                        local picture = paintutils.loadImage(path)
                        if picture then paintutils.drawImage(picture, message[3], message[4]) end
                    end
                elseif command == "sound" then
                    os.queueEvent("blackjack_mirror_sound", message[2])
                end
            end
        elseif event[1] == "char" or event[1] == "key" or event[1] == "mouse_click" then
            modem.transmit(mainChannel, playerChannel, event)
        end
    end
end

configureSpeaker()
parallel.waitForAny(runMirror, playSounds)
