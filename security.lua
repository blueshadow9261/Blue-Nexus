
-- =================================
--       BLUE NEXUS SECURITY
-- =================================

local PASSWORD = "4432"
local DRIVE_SIDE = "left"
local REDSTONE_SIDE = "back"

local drive = peripheral.wrap(DRIVE_SIDE)

if not drive then
    error("BLUE NEXUS: Disk drive not found!")
end

-- Make sure redstone starts OFF
redstone.setOutput(REDSTONE_SIDE, false)

-- Center text on screen
local function center(text, y)
    local w, h = term.getSize()
    term.setCursorPos(
        math.max(1, math.floor((w - #text) / 2) + 1),
        y
    )
    term.write(text)
end

-- Main screen
local function screen()
    term.setBackgroundColor(colors.black)
    term.setTextColor(colors.white)
    term.clear()

    term.setCursorPos(1, 1)
    term.setTextColor(colors.cyan)
    center("BLUE NEXUS", 3)

    term.setTextColor(colors.lightBlue)
    center("SECURITY SYSTEM", 4)
end

-- Loading animation (5 seconds)
local function loading()
    for i = 0, 100 do
        screen()

        local w = term.getSize()
        local barWidth = math.min(30, w - 4)
        local filled = math.floor(barWidth * i / 100)
        local x = math.floor((w - barWidth) / 2) + 1

        term.setCursorPos(x, 7)
        term.setBackgroundColor(colors.gray)
        term.write(string.rep(" ", barWidth))

        term.setCursorPos(x, 7)
        term.setBackgroundColor(colors.blue)
        term.write(string.rep(" ", filled))

        term.setBackgroundColor(colors.black)
        term.setTextColor(colors.lightBlue)
        center("LOADING " .. i .. "%", 9)

        sleep(0.05)
    end
end

-- Password system
local function passwordCheck()
    while true do
        screen()

        term.setTextColor(colors.white)
        center("ENTER PASSWORD", 7)

        term.setCursorPos(3, 9)
        write("Password: ")

        local password = read("*")

        if password == PASSWORD then
            screen()

            term.setTextColor(colors.lime)
            center("ACCESS GRANTED", 7)

            return true
        else
            screen()

            term.setTextColor(colors.red)
            center("ACCESS DENIED", 7)

            sleep(1.5)
        end
    end
end

-- Redstone activation
local function activate()
    redstone.setOutput(REDSTONE_SIDE, true)

    sleep(2)

    redstone.setOutput(REDSTONE_SIDE, false)
end

-- Eject disk
local function eject()
    if drive.isDiskPresent() then
        drive.ejectDisk()
    end
end

-- =================================
--          MAIN SYSTEM
-- =================================

while true do

    screen()

    term.setTextColor(colors.gray)
    center("INSERT SECURITY DISK", 7)

    -- Wait for disk
    while not drive.isDiskPresent() do
        sleep(0.2)
    end

    -- Start system
    loading()

    -- Check password
    if passwordCheck() then

        -- Activate redstone immediately
        activate()

        -- Eject disk
        sleep(0.5)
        eject()

    end

    sleep(1)
end
