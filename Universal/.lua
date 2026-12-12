local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/GamerScripterYT/Project-Clover/main/Ui-Library/source", true))()

-- Use { Hidden = true } if you want to preload it behind a custom loader, then call Library:Open()
local Window = Library:Create("Project Clover - Example",{ Hidden = true })

-- Welcome Notification
Library:Notification({
    Title = "Project Clover",
    Text = "Example script loaded successfully!",
    Duration = 3.5
})

-- ==================== MAIN TAB ====================
local Main = Window:Tab("Main")

Main:Separator("Welcome")
Main:Label("This is an example tab showcasing all Clover UI Library components.")

Main:Separator("Buttons & Toggles")
Main:Button("Send Notification", function()
    Library:Notification({
        Title = "Notification",
        Text = "Button clicked! You can click notifications to dismiss them early.",
        Duration = 3
    })
end)

Main:Toggle("Example Toggle", false, function(state)
    print("Example Toggle:", state)
end)

Main:Separator("Sliders, Inputs & Dropdowns")
Main:Slider("WalkSpeed", 16, 200, 16, function(value)
    local char = game.Players.LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = value
    end
end)

Main:Textbox("Custom Message", "Type something...", function(text)
    if text ~= "" then
        Library:Notification({
            Title = "Textbox Submitted",
            Text = "You typed: " .. text,
            Duration = 2.5
        })
    end
end)

local modeDropdown = Main:Dropdown("Select Mode", {"Normal", "Fast", "Stealth"}, function(selected)
    print("Selected mode:", selected)
end)

Main:Button("Refresh Dropdown Options", function()
    modeDropdown:RefreshDropdown({"Option A", "Option B", "Option C", "Option D"})
    Library:Notification({
        Title = "Dropdown Refreshed",
        Text = "Updated dropdown options!",
        Duration = 2.5
    })
end)

-- ==================== SETTINGS TAB ====================
local Settings = Window:Tab("Settings")

Settings:Separator("UI Controls")
Settings:Toggle("Hide Floating Toggle", false, function(hidden)
    Library:SetToggleVisible(not hidden)
end)

Settings:KeyBind("Toggle UI Keybind", Enum.KeyCode.RightShift, function()
    Library:Toggle()
end)

Settings:Button("Destroy GUI", function()
    Library:Destroy()
end)

-- ==================== UPDATES & CREDITS TAB ====================
local Info = Window:Tab("Updates & Credits")

Info:Separator("Changelog")
local myLog = Info:Changelog({
    Title = "Example Script",
    Version = "v1.0",
    Date = "Re-Release",
    Collapsed = false,
    Changes = {
        "[+] Added built-in floating Clover toggle button",
        "[+] Added external image support for Credits & Topbar logo",
        "[*] Updated close (X) button to hide instead of destroying",
        "[-] Removed unnecessary boilerplate",
        "[!] Click the header above to collapse or expand this card"
    }
})

Info:Button("Update Changelog Example", function()
    myLog:Update({
        "[+] Changelog updated dynamically!",
        "[*] Date pill updated to 'Updated'"
    }, "Updated")
end)

Info:Separator("Credits")
Info:Credit({
    Name = "Gamer Scripter",
    Badge = "Creator",
    Role = "Project Clover Developer",
    Icon = "https://github.com/GamerScripterYT/Project-Clover/blob/main/Ui-Library/ce21071acfd1e9deb34850f70285a5f0.jpg"
})

Info:Credit({
    Name = "Discord Server",
    Badge = "Community",
    Role = "Support, Updates & Requests",
    Link = "https://discord.gg/H4E277MV6c",
    Icon = "https://github.com/GamerScripterYT/Project-Clover/blob/main/Ui-Library/Discord.webp"
})
Library:Open()
