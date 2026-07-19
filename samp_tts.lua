--[[
    
    SAMP TTS by Victor Ghost
    Version: 0.1
    Date: 18-07-2026
    Github: https://VictorMacielGhost/samp-tts-lua/

    This script reads the chatlog of SAMP (San Andreas Multiplayer) and uses text-to-speech to read out messages that contain specific keywords. It ignores certain messages based on predefined conditions.

]]

-- Set the path to your chatlog file and the interval (in seconds) for checking new messages
local CHATLOG = "C:\\Users\\vtbol\\OneDrive\\Documents\\GTA San Andreas User Files\\SAMP\\chatlog.txt"
local INTERVAL = 1 -- in seconds


-- Ignores already existing lines in the chatlog when the script starts
local lastPos = 0
local speaking = false

do
    local f = io.open(CHATLOG, "r")
    if f then
        lastPos = f:seek("end")
        f:close()
    else
        print("Não foi possível abrir o chatlog!")
    end
end

local function escapePowerShell(str)
    str = str:gsub("'", "''")
    str = str:gsub("\n", " ")
    str = str:gsub("\r", " ")
    return str
end

local function speak(text)

    text = escapePowerShell(text)

    local cmd = string.format([[
        powershell -NoProfile -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Speech; $speak = New-Object System.Speech.Synthesis.SpeechSynthesizer; try{$speak.SelectVoice('Microsoft David Desktop')}catch{}; $speak.Rate = 6.5; $speak.Volume = 100; $speak.Speak('%s'); $speak.Dispose()"
    ]], text) -- Adjust the Rate and Volume values as needed, you can also change the voice by modifying the SelectVoice parameter. (Microsoft David Desktop, Microsoft Zira Desktop, etc.)

    os.execute(cmd) -- Will make it run in the background, but it will still block the script until it finishes speaking. 
    -- You will have to open your CMD and run TASKKILL /F /IM lua.exe to stop the script once it gets on background
    --TODO: Fix this issue, so it doesn't block the script while speaking, and also let it be able to stop the script without having to open CMD and run TASKKILL /F /IM lua.exe
end

local function processLine(line)

    --TODO: Split these conditions into smarter functions, so it can be more readable and easier to maintain
    -- Will track for these keywords in the chatlog, and if it finds any of them
    if not (
        line:find("%[Radio%]") or
        line:find("%[Dispatch%]") or
        line:find("*** [1 | 911]", 1, true)
    ) then
        return
    end

    -- Will ignore these keywords in the chatlog, except for the "Radar: WANTED VEHICLE" keyword, which will be read by the TTS
    if(line:find("A dead body has been spotted", 1, true) or line:find("Radar:", 1, true) and not line:find("Radar: WANTED VEHICLE", 1, true)) then
        return
    end

    -- Remove timestamps, radio/dispatch tags, and other unwanted text from the line
    line = line:gsub("^%[%d%d:%d%d:%d%d%]%s*", "")

    line = line:gsub("{......}", "")

    line = line:gsub("%[Radio%]%s*", "")
    line = line:gsub("%[Dispatch%]%s*", "")
    line = line:gsub("%*%*%* %[%d+ | 911%]%s*", "")

    line = line:gsub("^%s+", "")
    line = line:gsub("%s+$", "")

    -- If the line is empty after processing, skip it

    if line == "" then
        return
    end

    print("[TTS] "..line)

    speak(line)

end

print("========================================")
print("SAMP TTS by Victor Ghost started. v0.1 18-07-2026")
print("Reading on: "..CHATLOG)
print("Waiting for new messages... Once a new message is detected, this prompt might disappear and run on background as lua.exe, so you will have to open your CMD and run TASKKILL /F /IM lua.exe to stop the script.")
print("========================================")

-- Main loop to continuously check for new messages in the chatlog
while true do

    local file = io.open(CHATLOG, "r")

    if file then

        file:seek("set", lastPos)

        for line in file:lines() do
            processLine(line)
        end

        lastPos = file:seek()
        file:close()

    end

    print("Waiting for new messages...")
    os.execute("timeout /T " .. INTERVAL .. " >nul") -- Wait for the specified interval before checking again

end