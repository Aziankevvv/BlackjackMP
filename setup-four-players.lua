-- Run on the main blackjack computer, not on a player computer.
-- Insert a floppy in each drive in seat order to associate drives and channels.
local channels = {10, 40, 20, 30}
local configPath = "/blackjackMP/drives.cfg"
local drives, seen = {}, {}

print("Blackjack: four-player drive setup")
print("Use any floppy. It will be ejected after each seat.")
print("Insert the floppy from left to right.")
print("")

for seat, channel in ipairs(channels) do
    print("Seat " .. seat .. ": insert a floppy (channel " .. channel .. ")")
    while true do
        local _, drive = os.pullEvent("disk")
        if peripheral.getType(drive) == "drive" then
            disk.eject(drive)
            if seen[drive] then
                print("That drive is already assigned. Use seat " .. seat .. ".")
            else
                drives[seat] = drive
                seen[drive] = true
                print("Seat " .. seat .. " -> " .. drive)
                break
            end
        end
    end
end

if not fs.exists("/blackjackMP") then fs.makeDir("/blackjackMP") end
local file = fs.open(configPath, "w")
if not file then error("Could not save " .. configPath) end
file.write(textutils.serialize(drives))
file.close()
print("")
print("Saved. Start the blackjack game now.")
