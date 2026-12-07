
-- ==================================
--       BLUE NEXUS MOBILE
--             v1.0
-- ==================================

local version = "1.0"
local modem = peripheral.find("modem")

if modem then
    rednet.open(peripheral.getName(modem))
end

local function center(text, y)
    local w = term.getSize()
    term.setCursorPos(
        math.max(1, math.floor((w - #text) / 2) + 1),
        y
    )
    term.write(text)
end

local function draw()
    term.setBackgroundColor(colors.black)
    term.setTextColor(colors.cyan)
    term.clear()

    center("BLUE NEXUS", 2)

    term.setTextColor(colors.lightBlue)
    center("MOBILE SYSTEM", 3)

    term.setTextColor(colors.gray)
    center("Version " .. version, 4)

    term.setTextColor(colors.white)
    center("----------------", 5)

    term.setTextColor(colors.lime)
    center("1. BASE CONTROL", 7)

    term.setTextColor(colors.yellow)
    center("2. FACTORY STATUS", 9)

    term.setTextColor(colors.orange)
    center("3. SECURITY", 11)

    term.setTextColor(colors.cyan)
    center("4. SYSTEM INFO", 13)

    term.setTextColor(colors.white)
    center("5. SHUT DOWN", 15)

    term.setTextColor(colors.gray)
    center("----------------", 17)

    if modem then
        term.setTextColor(colors.lime)
        center("WIRELESS: READY", 19)
    else
        term.setTextColor(colors.red)
        center("WIRELESS: OFFLINE", 19)
    end

    term.setTextColor(colors.gray)
    center("BLUE NEXUS TECHNOLOGIES", 21)
end

local function message(title, msg)
    term.clear()
    center(title, 3)
    center(msg, 6)
    center("Press any key...", 9)
    os.pullEvent("key")
end

local running = true

while running do
    draw()

    term.setCursorPos(2, 23)
    term.setTextColor(colors.white)
    write("Select: ")

    local choice = read()

    if choice == "1" then
        message("BASE CONTROL", "Coming soon!")

    elseif choice == "2" then
        message("FACTORY STATUS", "Coming soon!")

    elseif choice == "3" then
        message("SECURITY", "Coming soon!")

    elseif choice == "4" then
        message("SYSTEM INFO", "Blue Nexus Mobile v" .. version)

    elseif choice == "5" then
        running = false

    else
        message("ERROR", "Invalid selection!")
    end
end

term.setBackgroundColor(colors.black)
term.clear()
center("BLUE NEXUS OFFLINE", 5)
sleep(1)
term.clear()
