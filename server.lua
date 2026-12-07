
-- BLUE NEXUS CENTRAL COMMAND
-- Main Computer ID: 9

local modem = peripheral.find("modem")
local mon = peripheral.find("monitor")

if not modem then
    print("ERROR: Wireless modem missing")
    return
end

if not mon then
    print("ERROR: Monitor missing")
    return
end

local side = peripheral.getName(modem)

if not rednet.isOpen(side) then
    rednet.open(side)
end

mon.setTextScale(1)
mon.setBackgroundColor(colors.black)
mon.setTextColor(colors.cyan)

local devices = {
    [15] = "BLUE NEXUS MOBILE",
    [7] = "OUTSIDE DOOR",
    [6] = "INSIDE DOOR"
}

local lastSeen = {}
local W, H = mon.getSize()

local function line(y, text, color)
    mon.setCursorPos(1, y)
    mon.setTextColor(color or colors.white)
    mon.write(string.sub(text, 1, W))
end

local function draw()
    mon.setBackgroundColor(colors.black)
    mon.clear()

    line(1, "========================", colors.cyan)
    line(2, "    BLUE NEXUS", colors.cyan)
    line(3, "   COMMAND CENTER", colors.cyan)
    line(4, "========================", colors.cyan)

    line(6, "CENTRAL SERVER: ONLINE", colors.lime)
    line(7, "SERVER ID: 9", colors.lightGray)

    line(9, "NETWORK DEVICES", colors.cyan)

    local y = 10

    for id, name in pairs(devices) do
        local online = lastSeen[id]
            and os.clock() - lastSeen[id] < 10

        local status = online and "ONLINE" or "WAITING"

        line(y, name .. " [" .. id .. "]")
        line(y + 1, "STATUS: " .. status,
            online and colors.lime or colors.orange)

        y = y + 3
    end

    line(H - 1, "BLUE NEXUS SYSTEM", colors.cyan)
    line(H, "NETWORK ACTIVE", colors.lime)
end

draw()

while true do
    local sender, message =
        rednet.receive("BlueNexus", 1)

    if sender and devices[sender] then
        lastSeen[sender] = os.clock()

        if message == "PING" then
            rednet.send(sender, "PONG", "BlueNexus")
        elseif message == "STATUS" then
            rednet.send(sender, "SERVER ONLINE", "BlueNexus")
        end
    end

    draw()
end
