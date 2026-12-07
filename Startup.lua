
-- BLUE NEXUS BOOTLOADER
-- CC: Tweaked

local VERSION = "1.0"

local PROGRAM_URL =
"https://raw.githubusercontent.com/blueshadow9261/Blue-Nexus/main/security.lua"

term.setBackgroundColor(colors.black)
term.setTextColor(colors.cyan)
term.clear()

print("================================")
print("         BLUE NEXUS")
print("================================")
print("       SYSTEM BOOTLOADER")
print("")
print("Version: " .. VERSION)
print("")
print("Connecting to Blue Nexus server...")

sleep(2)

local success = shell.run(
    "wget",
    PROGRAM_URL,
    "security.lua"
)

if not fs.exists("security.lua") then
    term.setTextColor(colors.red)
    print("DOWNLOAD FAILED!")
    print("Check internet or GitHub URL.")
    return
end

term.setTextColor(colors.lime)
print("SYSTEM READY")
print("Launching security...")
sleep(1)

shell.run("security.lua")
