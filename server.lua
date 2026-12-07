
-- BLUE NEXUS CENTRAL SERVER
-- Main Computer ID: 1

local modem = peripheral.find("modem")

if not modem then
    print("ERROR: No modem found!")
    return
end

local side = peripheral.getName(modem)
if not rednet.isOpen(side) then
    rednet.open(side)
end

term.clear()
term.setCursorPos(1, 1)

print("================================")
print("       BLUE NEXUS SERVER")
print("================================")
print("Server ID: " .. os.getComputerID())
print("Network: ONLINE")
print("Waiting for commands...")
print("")

while true do
    local sender, message = rednet.receive("BlueNexus")

    if message == "PING" then
        rednet.send(sender, "PONG", "BlueNexus")
        print("Ping received from PC " .. sender)

    elseif message == "STATUS" then
        rednet.send(sender, "SERVER ONLINE", "BlueNexus")
        print("Status requested by PC " .. sender)
    end
end
