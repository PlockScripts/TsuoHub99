-- ts file was generated at discord.gg/25ms


local vu1 = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local vu2 = game:GetService("Players")
local vu3 = game:GetService("ReplicatedStorage")
local vu4 = game:GetService("Workspace")
local vu5 = vu2.LocalPlayer
vu1:AddTheme({
    Name = "Dark",
    Accent = "#18181b",
    Dialog = "#18181b",
    Outline = "#FFFFFF",
    Text = "#FFFFFF",
    Placeholder = "#999999",
    Background = "#0e0e10",
    Button = "#52525b",
    Icon = "#a1a1aa"
})
vu1:AddTheme({
    Name = "Light",
    Accent = "#f4f4f5",
    Dialog = "#f4f4f5",
    Outline = "#000000",
    Text = "#000000",
    Placeholder = "#666666",
    Background = "#ffffff",
    Button = "#e4e4e7",
    Icon = "#52525b"
})
vu1:AddTheme({
    Name = "Gray",
    Accent = "#374151",
    Dialog = "#374151",
    Outline = "#d1d5db",
    Text = "#f9fafb",
    Placeholder = "#9ca3af",
    Background = "#1f2937",
    Button = "#4b5563",
    Icon = "#d1d5db"
})
vu1:AddTheme({
    Name = "Blue",
    Accent = "#1e40af",
    Dialog = "#1e3a8a",
    Outline = "#93c5fd",
    Text = "#f0f9ff",
    Placeholder = "#60a5fa",
    Background = "#1e293b",
    Button = "#3b82f6",
    Icon = "#93c5fd"
})
vu1:AddTheme({
    Name = "Green",
    Accent = "#059669",
    Dialog = "#047857",
    Outline = "#6ee7b7",
    Text = "#ecfdf5",
    Placeholder = "#34d399",
    Background = "#064e3b",
    Button = "#10b981",
    Icon = "#6ee7b7"
})
vu1:AddTheme({
    Name = "Purple",
    Accent = "#7c3aed",
    Dialog = "#6d28d9",
    Outline = "#c4b5fd",
    Text = "#faf5ff",
    Placeholder = "#a78bfa",
    Background = "#581c87",
    Button = "#8b5cf6",
    Icon = "#c4b5fd"
})
vu1:SetNotificationLower(true)
local vu6 = {
    "Dark",
    "Light",
    "Gray",
    "Blue",
    "Green",
    "Purple"
}
local vu7 = 1
if not getgenv().TransparencyEnabled then
    getgenv().TransparencyEnabled = false
end
local vu8 = false
local vu9 = false
local vu10 = 50
local vu11 = 0
local vu12 = {
    ["Old Axe"] = "3_7367831688",
    ["Good Axe"] = "112_7367831688",
    ["Strong Axe"] = "116_7367831688",
    Chainsaw = "647_8992824875",
    Spear = "196_8999010016"
}
local vu13 = false
local vu14 = {}
local vu15 = 75
local vu16 = {
    "Bandage",
    "Bolt",
    "Broken Fan",
    "Broken Microwave",
    "Cake",
    "Carrot",
    "Chair",
    "Coal",
    "Coin Stack",
    "Cooked Morsel",
    "Cooked Steak",
    "Fuel Canister",
    "Iron Body",
    "Leather Armor",
    "Log",
    "MadKit",
    "Metal Chair",
    "MedKit",
    "Old Car Engine",
    "Old Flashlight",
    "Old Radio",
    "Revolver",
    "Revolver Ammo",
    "Rifle",
    "Rifle Ammo",
    "Morsel",
    "Sheet Metal",
    "Steak",
    "Tyre",
    "Washing Machine"
}
local vu17 = {
    "Bunny",
    "Wolf",
    "Alpha Wolf",
    "Bear",
    "Cultist",
    "Crossbow Cultist",
    "Alien"
}
local vu18 = {}
local vu19 = {}
local vu20 = {}
local vu21 = {}
local vu22 = {}
local vu23 = false
local vu24 = nil
local vu25 = false
local vu26 = false
local vu27 = false
local vu28 = false
local vu29 = false
local vu30 = false
local vu31 = false
local vu32 = false
local vu33 = false
local vu34 = false
local function vu44(pu35, pu36, pu37)
    local vu38 = game.Players.LocalPlayer.Character.HumanoidRootPart
    local vu39 = tick()
    local _ = (pu36.Position - pu35.Position).Magnitude
    local _ = (pu36.Position - pu35.Position).Unit
    spawn(function()
        while tick() - vu39 < pu37 do
            local v40 = (tick() - vu39) / pu37
            local v41 = v40 < 0.5 and 2 * v40 * v40 or 1 - math.pow(- 2 * v40 + 2, 2) / 2
            local v42 = pu35.Position:lerp(pu36.Position, v41)
            local v43 = pu36.Position - v42
            if v43.Magnitude <= 0 then
                vu38.CFrame = CFrame.new(v42)
            else
                vu38.CFrame = CFrame.lookAt(v42, v42 + v43.Unit)
            end
            wait()
        end
        vu38.CFrame = pu36
    end)
    wait(pu37)
end
local function vu53(pu45, pu46, pu47)
    if pu45 and pu45.Parent then
        local vu48 = pu45.Position
        local vu49 = tick()
        spawn(function()
            while tick() - vu49 < pu47 and (pu45 and pu45.Parent) do
                local v50 = (tick() - vu49) / pu47
                local v51 = 1 - math.pow(1 - v50, 3)
                local vu52 = Vector3.new(vu48.X + (pu46.X - vu48.X) * v51, vu48.Y + (pu46.Y - vu48.Y) * v51, vu48.Z + (pu46.Z - vu48.Z) * v51)
                pcall(function()
                    pu45.CFrame = CFrame.new(vu52)
                    pu45.Velocity = Vector3.new(0, 0, 0)
                    pu45.AngularVelocity = Vector3.new(0, 0, 0)
                end)
                wait()
            end
            pcall(function()
                pu45.CFrame = CFrame.new(pu46)
                pu45.Velocity = Vector3.new(0, 0, 0)
                pu45.AngularVelocity = Vector3.new(0, 0, 0)
            end)
        end)
        wait(pu47)
    end
end
local function vu76(p54, pu55)
    if vu23 then
        return
    else
        vu23 = true
        local v56 = game.Players.LocalPlayer
        if v56.Character and v56.Character:FindFirstChild("HumanoidRootPart") then
            local vu57 = v56.Character.HumanoidRootPart
            vu24 = vu57.CFrame
            local v58, v59, v60 = ipairs(p54)
            while true do
                local v61
                v60, v61 = v58(v59, v60)
                if v60 == nil or pu55 and not pu55() then
                    break
                end
                local v62, v63, v64 = ipairs(workspace:GetDescendants())
                local v65 = {}
                while true do
                    local v66
                    v64, v66 = v62(v63, v64)
                    if v64 == nil then
                        break
                    end
                    if v66.Name == v61 and (v66:IsA("BasePart") or v66:IsA("Model")) then
                        local v67 = not v66:IsA("Model") or v66.PrimaryPart or (v66:FindFirstChildWhichIsA("BasePart") or v66)
                        if v67 and v67.Parent ~= v56.Character then
                            table.insert(v65, {
                                item = v66,
                                part = v67
                            })
                        end
                    end
                end
                local v68, v69, v70 = ipairs(v65)
                while true do
                    local v71
                    v70, v71 = v68(v69, v70)
                    if v70 == nil or pu55 and not pu55() then
                        break
                    end
                    local _ = v71.item
                    local vu72 = v71.part
                    if vu72 and vu72.Parent then
                        local v73 = vu72.CFrame + Vector3.new(0, 5, 0)
                        vu44(vu57.CFrame, v73, 1.2)
                        vu53(vu72, vu57.Position + Vector3.new(0, - 1, 0), 0.8)
                        local vu74 = true
                        spawn(function()
                            while vu74 do
                                if pu55 and not pu55() then
                                    vu74 = false
                                    break
                                end
                                if vu72 and (vu72.Parent and (vu57 and vu57.Parent)) then
                                    pcall(function()
                                        local v75 = Vector3.new(math.sin(tick() * 2) * 0.5, - 1 + math.cos(tick() * 3) * 0.2, math.cos(tick() * 2) * 0.5)
                                        vu72.CFrame = CFrame.new(vu57.Position + v75)
                                        vu72.Velocity = Vector3.new(0, 0, 0)
                                        vu72.AngularVelocity = Vector3.new(0, 0, 0)
                                    end)
                                end
                                wait(0.03)
                            end
                        end)
                        vu44(vu57.CFrame, vu24, 1)
                        vu74 = false
                        wait(0.1)
                        pcall(function()
                            vu53(vu72, vu24.Position + Vector3.new(math.random(- 4, 4), 2, math.random(- 4, 4)), 0.5)
                        end)
                    end
                    wait(0.5)
                end
            end
            if vu24 then
                vu57.CFrame = vu24
            end
            vu23 = false
        else
            vu23 = false
        end
    end
end
local vu77 = Vector3.new(0, 19, 0)
local vu78 = nil
local vu79 = false
local vu80 = Vector3.new(21, 20, - 5)
local vu81 = nil
local vu82 = false
local vu83 = {
    "Morsel",
    "Steak",
    "Elvis Steak"
}
local vu84 = {}
local vu85 = false
local function vu92(p86)
    local v87, v88, v89 = pairs(vu12)
    while true do
        local v90
        v89, v90 = v87(v88, v89)
        if v89 == nil then
            break
        end
        if not p86 or (v89 == "Old Axe" or (v89 == "Good Axe" or v89 == "Strong Axe")) then
            local v91 = vu5:FindFirstChild("Inventory")
            if v91 then
                v91 = vu5.Inventory:FindFirstChild(v89)
            end
            if v91 then
                return v91, v90
            end
        end
    end
    return nil, nil
end
local function vu94(p93)
    if p93 then
        vu3:WaitForChild("RemoteEvents").EquipItemHandle:FireServer("FireAllClients", p93)
    end
end
local function vu96(p95)
    if p95 then
        vu3:WaitForChild("RemoteEvents").UnequipItemHandle:FireServer("FireAllClients", p95)
    end
end
local function vu105()
    while vu8 do
        local v97 = (vu5.Character or vu5.CharacterAdded:Wait()):FindFirstChild("HumanoidRootPart")
        if v97 then
            local vu98, vu99 = vu92(false)
            if vu98 and vu99 then
                vu94(vu98)
                local v100, v101, v102 = ipairs(vu4.Characters:GetChildren())
                while true do
                    local vu103
                    v102, vu103 = v100(v101, v102)
                    if v102 == nil then
                        break
                    end
                    if vu103:IsA("Model") then
                        local vu104 = vu103:FindFirstChildWhichIsA("BasePart")
                        if vu104 and (vu104.Position - v97.Position).Magnitude <= vu10 then
                            pcall(function()
                                vu3:WaitForChild("RemoteEvents").ToolDamageObject:InvokeServer(vu103, vu98, vu99, CFrame.new(vu104.Position))
                            end)
                        end
                    end
                end
                task.wait(0.1)
            else
                task.wait(1)
            end
        else
            task.wait(0.5)
        end
    end
end
local function vu125()
    while vu9 do
        local v106 = (vu5.Character or vu5.CharacterAdded:Wait()):FindFirstChild("HumanoidRootPart")
        if v106 then
            local vu107, v108 = vu92(true)
            if vu107 and v108 then
                vu94(vu107)
                vu11 = vu11 + 1
                local v109 = {}
                local v110 = vu4:FindFirstChild("Map")
                if v110 then
                    if v110:FindFirstChild("Foliage") then
                        local v111, v112, v113 = ipairs(v110.Foliage:GetChildren())
                        while true do
                            local v114
                            v113, v114 = v111(v112, v113)
                            if v113 == nil then
                                break
                            end
                            if v114:IsA("Model") and v114.Name == "Small Tree" then
                                table.insert(v109, v114)
                            end
                        end
                    end
                    if v110:FindFirstChild("Landmarks") then
                        local v115, v116, v117 = ipairs(v110.Landmarks:GetChildren())
                        while true do
                            local v118
                            v117, v118 = v115(v116, v117)
                            if v117 == nil then
                                break
                            end
                            if v118:IsA("Model") and v118.Name == "Small Tree" then
                                table.insert(v109, v118)
                            end
                        end
                    end
                end
                local v119, v120, v121 = ipairs(v109)
                while true do
                    local vu122
                    v121, vu122 = v119(v120, v121)
                    if v121 == nil then
                        break
                    end
                    local v123 = vu122:FindFirstChild("Trunk")
                    if v123 and (v123:IsA("BasePart") and (v123.Position - v106.Position).Magnitude <= vu10) then
                        local vu124 = false
                        task.spawn(function()
                            while vu9 and (vu122 and (vu122.Parent and not vu124)) do
                                vu124 = true
                                vu11 = vu11 + 1
                                pcall(function()
                                    vu3:WaitForChild("RemoteEvents").ToolDamageObject:InvokeServer(vu122, vu107, tostring(vu11) .. "_7367831688", CFrame.new(- 2.962610244751, 4.5547881126404, - 75.950843811035, 0.89621275663376, - 1.3894891459643e-8, 0.44362446665764, - 7.994568895775e-10, 1, 3.293635941759e-8, - 0.44362446665764, - 2.9872644802253e-8, 0.89621275663376))
                                end)
                                task.wait(0.5)
                            end
                        end)
                    end
                end
                task.wait(0.1)
            else
                task.wait(1)
            end
        else
            task.wait(0.5)
        end
    end
end
function wiki(p126)
    local v127, v128, v129 = ipairs(vu4.Items:GetChildren())
    local v130 = 0
    while true do
        local v131
        v129, v131 = v127(v128, v129)
        if v129 == nil then
            break
        end
        if v131.Name == p126 then
            v130 = v130 + 1
        end
    end
    return v130
end
function ghn()
    return math.floor(vu5.PlayerGui.Interface.StatBars.HungerBar.Bar.Size.X.Scale * 100)
end
function feed(p132)
    local v133, v134, v135 = ipairs(vu4.Items:GetChildren())
    while true do
        local v136
        v135, v136 = v133(v134, v135)
        if v135 == nil then
            break
        end
        if v136.Name == p132 then
            vu3.RemoteEvents.RequestConsumeItem:InvokeServer(v136)
            break
        end
    end
end
function notifeed(_)
    vu1:Notify({
        Title = "Auto Food Paused",
        Content = "The food is gone",
        Duration = 3
    })
end
local function vu140(pu137, pu138)
    if pu137 and (pu137:IsDescendantOf(workspace) and (pu137:IsA("BasePart") or pu137:IsA("Model"))) then
        local vu139
        if pu137:IsA("Model") then
            vu139 = pu137.PrimaryPart or pu137:FindFirstChildWhichIsA("BasePart") or (pu137:FindFirstChild("Handle") or pu137)
        else
            vu139 = pu137
        end
        if vu139 and vu139:IsA("BasePart") then
            if pu137:IsA("Model") and not pu137.PrimaryPart then
                pcall(function()
                    pu137.PrimaryPart = vu139
                end)
            end
            pcall(function()
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents").RequestStartDraggingItem:FireServer(pu137)
                if pu137:IsA("Model") then
                    pu137:SetPrimaryPartCFrame(CFrame.new(pu138))
                else
                    vu139.CFrame = CFrame.new(pu138)
                end
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents").StopDraggingItem:FireServer(pu137)
            end)
        end
    else
        return
    end
end
local function vu148()
    local v141, v142, v143 = ipairs(workspace:WaitForChild("Items"):GetChildren())
    local v144 = {}
    local v145 = {}
    local v146 = 1
    while true do
        local v147
        v143, v147 = v141(v142, v143)
        if v143 == nil then
            break
        end
        if v147.Name:match("^Item Chest") and not v147:GetAttribute("8721081708ed") then
            table.insert(v144, v147)
            table.insert(v145, "Chest " .. v146)
            v146 = v146 + 1
        end
    end
    return v144, v145
end
local vu149, vu150 = vu148()
local vu151 = vu150[1] or nil
local function vu159()
    local v152, v153, v154 = ipairs(workspace:WaitForChild("Characters"):GetChildren())
    local v155 = {}
    local v156 = {}
    local v157 = 1
    while true do
        local v158
        v154, v158 = v152(v153, v154)
        if v154 == nil then
            break
        end
        if v158.Name:match("^Lost Child") and v158:GetAttribute("Lost") == true then
            table.insert(v155, v158)
            table.insert(v156, v158.Name)
            v157 = v157 + 1
        end
    end
    return v155, v156
end
local vu160, vu161 = vu159()
local vu162 = vu161[1] or nil
function tp1()
    (game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart").CFrame = CFrame.new(0.43132782, 15.77634621, - 1.88620758, - 0.270917892, 0.102997094, 0.957076371, 0.639657021, 0.762253821, 0.0990355015, - 0.719334781, 0.639031112, - 0.272391081)
end
local function vu166()
    local v163 = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Landmarks") and (workspace.Map.Landmarks:FindFirstChild("Stronghold") and workspace.Map.Landmarks.Stronghold:FindFirstChild("Functional") and (workspace.Map.Landmarks.Stronghold.Functional:FindFirstChild("EntryDoors") and workspace.Map.Landmarks.Stronghold.Functional.EntryDoors:FindFirstChild("DoorRight")))
    if v163 then
        v163 = workspace.Map.Landmarks.Stronghold.Functional.EntryDoors.DoorRight:FindFirstChild("Model")
    end
    if v163 then
        local v164 = v163:GetChildren()[5]
        if v164 and v164:IsA("BasePart") then
            local v165 = game.Players.LocalPlayer.Character
            if v165 then
                v165 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            end
            if v165 then
                v165.CFrame = v164.CFrame + Vector3.new(0, 5, 0)
            end
        end
    end
end
local vu167 = false
local vu168 = 1
local vu169 = false
local vu170 = nil
local vu171 = nil
local vu172 = nil
local vu173 = nil
local vu174 = game:GetService("UserInputService")
local function vu186()
    repeat
        task.wait()
    until vu2.LocalPlayer and vu2.LocalPlayer.Character and (vu2.LocalPlayer.Character:WaitForChild("HumanoidRootPart") and vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"))
    repeat
        task.wait()
    until vu174
    if vu170 or vu171 then
        vu170:Disconnect()
        vu171:Disconnect()
    end
    local vu175 = vu2.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
    local vu176 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0
    }
    local vu177 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0
    }
    local vu178 = vu168
    local function v181()
        vu169 = true
        local vu179 = Instance.new("BodyGyro")
        local vu180 = Instance.new("BodyVelocity")
        vu179.P = 90000
        vu179.Parent = vu175
        vu180.Parent = vu175
        vu179.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        vu179.CFrame = vu175.CFrame
        vu180.Velocity = Vector3.new(0, 0, 0)
        vu180.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
        task.spawn(function()
            while vu169 do
                task.wait()
                if not vu167 and vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                    vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = true
                end
                if vu176.L + vu176.R ~= 0 or (vu176.F + vu176.B ~= 0 or vu176.Q + vu176.E ~= 0) then
                    vu178 = vu168
                elseif vu176.L + vu176.R == 0 and (vu176.F + vu176.B == 0 and (vu176.Q + vu176.E == 0 and vu178 ~= 0)) then
                    vu178 = 0
                end
                if vu176.L + vu176.R ~= 0 or (vu176.F + vu176.B ~= 0 or vu176.Q + vu176.E ~= 0) then
                    vu180.Velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (vu176.F + vu176.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(vu176.L + vu176.R, (vu176.F + vu176.B + vu176.Q + vu176.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * vu178
                    vu177 = {
                        F = vu176.F,
                        B = vu176.B,
                        L = vu176.L,
                        R = vu176.R
                    }
                elseif vu176.L + vu176.R ~= 0 or (vu176.F + vu176.B ~= 0 or (vu176.Q + vu176.E ~= 0 or vu178 == 0)) then
                    vu180.Velocity = Vector3.new(0, 0, 0)
                else
                    vu180.Velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (vu177.F + vu177.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(vu177.L + vu177.R, (vu177.F + vu177.B + vu176.Q + vu176.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * vu178
                end
                vu179.CFrame = workspace.CurrentCamera.CoordinateFrame
            end
            vu176 = {
                F = 0,
                B = 0,
                L = 0,
                R = 0,
                Q = 0,
                E = 0
            }
            vu177 = {
                F = 0,
                B = 0,
                L = 0,
                R = 0,
                Q = 0,
                E = 0
            }
            vu178 = 0
            vu179:Destroy()
            vu180:Destroy()
            if vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
            end
        end)
    end
    vu170 = vu174.InputBegan:Connect(function(p182)
        if p182.UserInputType == Enum.UserInputType.Keyboard then
            local v183 = p182.KeyCode.Name
            if v183 == "W" then
                vu176.F = vu168
            elseif v183 == "S" then
                vu176.B = - vu168
            elseif v183 == "A" then
                vu176.L = - vu168
            elseif v183 == "D" then
                vu176.R = vu168
            elseif v183 == "E" then
                vu176.Q = vu168 * 2
            elseif v183 == "Q" then
                vu176.E = - vu168 * 2
            end
            pcall(function()
                workspace.CurrentCamera.CameraType = Enum.CameraType.Track
            end)
        end
    end)
    vu171 = vu174.InputEnded:Connect(function(p184)
        if p184.UserInputType == Enum.UserInputType.Keyboard then
            local v185 = p184.KeyCode.Name
            if v185 == "W" then
                vu176.F = 0
            elseif v185 == "S" then
                vu176.B = 0
            elseif v185 == "A" then
                vu176.L = 0
            elseif v185 == "D" then
                vu176.R = 0
            elseif v185 == "E" then
                vu176.Q = 0
            elseif v185 == "Q" then
                vu176.E = 0
            end
        end
    end)
    v181()
end
local function vu187()
    vu169 = false
    if vu170 then
        vu170:Disconnect()
    end
    if vu171 then
        vu171:Disconnect()
    end
    if vu172 then
        vu172:Disconnect()
    end
    if vu173 then
        vu173:Disconnect()
    end
    if vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        vu2.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").PlatformStand = false
    end
    pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
end
local function vu189()
    pcall(function()
        vu169 = false
        local v188 = vu2.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
        if v188:FindFirstChild("BodyVelocity") then
            v188:FindFirstChild("BodyVelocity"):Destroy()
        end
        if v188:FindFirstChild("BodyGyro") then
            v188:FindFirstChild("BodyGyro"):Destroy()
        end
        if vu2.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid") then
            vu2.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid").PlatformStand = false
        end
        if vu172 then
            vu172:Disconnect()
        end
        if vu173 then
            vu173:Disconnect()
        end
    end)
end
local function vu205()
    vu189()
    vu169 = true
    local vu190 = vu2.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
    local vu191 = workspace.CurrentCamera
    local vu192 = Vector3.new()
    local vu193 = Vector3.new(0, 0, 0)
    local vu194 = Vector3.new(9000000000, 9000000000, 9000000000)
    local vu195 = require(vu2.LocalPlayer.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
    local v196 = Instance.new("BodyVelocity")
    v196.Name = "BodyVelocity"
    v196.Parent = vu190
    v196.MaxForce = vu193
    v196.Velocity = vu193
    local v197 = Instance.new("BodyGyro")
    v197.Name = "BodyGyro"
    v197.Parent = vu190
    v197.MaxTorque = vu194
    v197.P = 1000
    v197.D = 50
    vu172 = vu2.LocalPlayer.CharacterAdded:Connect(function()
        local v198 = vu2.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
        local v199 = Instance.new("BodyVelocity")
        v199.Name = "BodyVelocity"
        v199.Parent = v198
        v199.MaxForce = vu193
        v199.Velocity = vu193
        local v200 = Instance.new("BodyGyro")
        v200.Name = "BodyGyro"
        v200.Parent = v198
        v200.MaxTorque = vu194
        v200.P = 1000
        v200.D = 50
    end)
    vu173 = game:GetService("RunService").RenderStepped:Connect(function()
        vu190 = vu2.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
        vu191 = workspace.CurrentCamera
        if vu2.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid") and vu190 and (vu190:FindFirstChild("BodyVelocity") and vu190:FindFirstChild("BodyGyro")) then
            local v201 = vu2.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
            local v202 = vu190:FindFirstChild("BodyVelocity")
            local v203 = vu190:FindFirstChild("BodyGyro")
            v202.MaxForce = vu194
            v203.MaxTorque = vu194
            v201.PlatformStand = true
            v203.CFrame = vu191.CoordinateFrame
            v202.Velocity = vu192
            local v204 = vu195:GetMoveVector()
            if v204.X > 0 then
                v202.Velocity = v202.Velocity + vu191.CFrame.RightVector * (v204.X * (vu168 * 50))
            end
            if v204.X < 0 then
                v202.Velocity = v202.Velocity + vu191.CFrame.RightVector * (v204.X * (vu168 * 50))
            end
            if v204.Z > 0 then
                v202.Velocity = v202.Velocity - vu191.CFrame.LookVector * (v204.Z * (vu168 * 50))
            end
            if v204.Z < 0 then
                v202.Velocity = v202.Velocity - vu191.CFrame.LookVector * (v204.Z * (vu168 * 50))
            end
        end
    end)
end
local vu206 = game:GetService("Players")
local _ = game:GetService("ReplicatedStorage")
local vu207 = game:GetService("Workspace")
local _ = vu206.LocalPlayer
local vu209 = vu1:CreateWindow({
    Title = "Desplock Hub 99 nights in the forest",
    Icon = "zap",
    Author = "discord.gg/Desplock | By DRKscripts",
    Folder = "Desplock Hub",
    Size = UDim2.fromOffset(500, 350),
    Transparent = getgenv().TransparencyEnabled,
    Theme = "Purple",
    Resizable = true,
    SideBarWidth = 150,
    BackgroundImageTransparency = 0.8,
    HideSearchBar = false,
    ScrollBarEnabled = true,
    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function()
            vu7 = vu7 + 1
            if vu7 > # vu6 then
                vu7 = 1
            end
            local v208 = vu6[vu7]
            vu1:SetTheme(v208)
            vu1:Notify({
                Title = "Theme Changed",
                Content = "Switched to " .. v208 .. " theme!",
                Duration = 2,
                Icon = "palette"
            })
            print("Switched to " .. v208 .. " theme")
        end
    }
})
local v210 = vu209
vu209.SetToggleKey(v210, Enum.KeyCode.V)
pcall(function()
    vu209:CreateTopbarButton("TransparencyToggle", "eye", function()
        if getgenv().TransparencyEnabled then
            getgenv().TransparencyEnabled = false
            pcall(function()
                vu209:ToggleTransparency(false)
            end)
            vu1:Notify({
                Title = "Transparency",
                Content = "Transparency disabled",
                Duration = 3,
                Icon = "eye"
            })
            print("Transparency = false")
        else
            getgenv().TransparencyEnabled = true
            pcall(function()
                vu209:ToggleTransparency(true)
            end)
            vu1:Notify({
                Title = "Transparency",
                Content = "Transparency enabled",
                Duration = 3,
                Icon = "eye-off"
            })
            print(" Transparency = true")
        end
        print("Debug - Current Transparency state:", getgenv().TransparencyEnabled)
    end, 990)
end)
local v211 = vu209
vu209.EditOpenButton(v211, {
    Title = "Open DesplockHub",
    Icon = "zap",
    CornerRadius = UDim.new(0, 6),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromRGB(138, 43, 226), Color3.fromRGB(173, 216, 230)),
    Draggable = true
})
local vu212 = {}
local v213 = vu209
vu212.Combat = vu209.Tab(v213, {
    Title = "Combat",
    Icon = "sword",
    Desc = "Desplock"
})
local v214 = vu209
vu212.Main = vu209.Tab(v214, {
    Title = "Main",
    Icon = "align-left",
    Desc = "Desplock"
})
local v215 = vu209
vu212.Auto = vu209.Tab(v215, {
    Title = "Auto",
    Icon = "wrench",
    Desc = "Desplock"
})
local v216 = vu209
vu212.esp = vu209.Tab(v216, {
    Title = "Esp",
    Icon = "sparkles",
    Desc = "Desplock"
})
local v217 = vu209
vu212.br = vu209.Tab(v217, {
    Title = "Bring",
    Icon = "package",
    Desc = "Desplock"
})
local v218 = vu209
vu212.Tp = vu209.Tab(v218, {
    Title = "Teleport",
    Icon = "map",
    Desc = "Desplock"
})
local v219 = vu209
vu212.Fly = vu209.Tab(v219, {
    Title = "Player",
    Icon = "user",
    Desc = "Desplock"
})
local v220 = vu209
vu212.Vision = vu209.Tab(v220, {
    Title = "Environment",
    Icon = "eye",
    Desc = "Desplock"
})
local v221 = vu209
vu212.Info = vu209.Tab(v221, {
    Title = "Information",
    Icon = "badge-info",
    Desc = "Desplock"
})
local v222 = vu209
vu209.SelectTab(v222, 9)
vu212.Combat:Section({
    Title = "Aura",
    Icon = "star"
})
vu212.Combat:Toggle({
    Title = "Kill Aura",
    Value = false,
    Callback = function(p223)
        vu8 = p223
        if p223 then
            task.spawn(vu105)
        else
            local v224, _ = vu92(false)
            vu96(v224)
        end
    end
})
vu212.Combat:Toggle({
    Title = "Chop Aura",
    Value = false,
    Callback = function(p225)
        vu9 = p225
        if p225 then
            task.spawn(vu125)
        else
            local v226, _ = vu92(true)
            vu96(v226)
        end
    end
})
vu212.Combat:Section({
    Title = "Settings",
    Icon = "settings"
})
vu212.Combat:Slider({
    Title = "Aura Radius",
    Value = {
        Min = 50,
        Max = 500,
        Default = 50
    },
    Callback = function(p227)
        vu10 = math.clamp(p227, 10, 500)
    end
})
vu212.Combat:Section({
    Title = "God Mode"
})
local vu228 = false
local vu229 = nil
vu212.Combat:Toggle({
    Title = "God Mode",
    Description = "Become invincible to all damage",
    Default = false,
    Callback = function(p230)
        vu228 = p230
        if p230 then
            local v231 = game:GetService("ReplicatedStorage")
            local vu232 = v231:FindFirstChild("RemoteEvents")
            if vu232 then
                vu232 = v231.RemoteEvents:FindFirstChild("DamagePlayer")
            end
            if vu232 then
                vu229 = vu232
                vu232.OnClientEvent:Connect(function()
                    if not vu228 then
                    end
                end)
                pcall(function()
                    vu232:FireServer(- math.huge)
                end)
                vu209:Notify({
                    Title = "God Mode Activated",
                    Content = "You are now invincible!",
                    Duration = 3,
                    Icon = "shield"
                })
            else
                vu209:Notify({
                    Title = "Error",
                    Content = "Join a game first to activate God Mode",
                    Duration = 3,
                    Icon = "x"
                })
                vu228 = false
            end
        elseif vu229 then
            vu209:Notify({
                Title = "God Mode Deactivated",
                Content = "You can now take damage",
                Duration = 3,
                Icon = "shield-off"
            })
        end
    end
})
vu212.Main:Section({
    Title = "Auto Feed",
    Icon = "utensils"
})
vu212.Main:Dropdown({
    Title = "Select Food",
    Desc = "Choose the food",
    Values = {
        "Apple",
        "Berry",
        "Carrot",
        "Cake",
        "Chili",
        "Cooked Morsel",
        "Cooked Steak"
    },
    Value = vu14,
    Multi = true,
    Callback = function(p233)
        vu14 = p233
    end
})
vu212.Main:Input({
    Title = "Feed %",
    Desc = "Eat when hunger reaches this %",
    Value = tostring(vu15),
    Placeholder = "Ex: 75",
    Numeric = true,
    Callback = function(p234)
        local v235 = tonumber(p234)
        if v235 then
            vu15 = math.clamp(v235, 0, 100)
        end
    end
})
vu212.Main:Toggle({
    Title = "Auto Feed",
    Value = false,
    Callback = function(p236)
        vu13 = p236
        if p236 then
            task.spawn(function()
                while vu13 do
                    task.wait(0.075)
                    if wiki(vu14) == 0 then
                        vu13 = false
                        vu212.Combat:Find("Auto Feed"):SetValue(false)
                        notifeed(vu14)
                        break
                    end
                    if ghn() <= vu15 then
                        feed(vu14)
                    end
                end
            end)
        end
    end
})
vu212.Auto:Section({
    Title = "Auto Upgrade Campfire",
    Icon = "flame"
})
vu212.Auto:Dropdown({
    Title = "Auto Upgrade Campfire",
    Desc = "Choose the items",
    Values = {
        "Log",
        "Coal",
        "Chair",
        "Fuel Canister",
        "Oil Barrel",
        "Biofuel"
    },
    Multi = false,
    AllowNone = true,
    Callback = function(p237)
        vu78 = p237
    end
})
vu212.Auto:Toggle({
    Title = "Auto Upgrade Campfire",
    Value = false,
    Callback = function(p238)
        vu79 = p238
        if p238 then
            task.spawn(function()
                while vu79 do
                    if vu78 then
                        local v239, v240, v241 = ipairs(vu207:WaitForChild("Items"):GetChildren())
                        while true do
                            local v242
                            v241, v242 = v239(v240, v241)
                            if v241 == nil then
                                break
                            end
                            if v242.Name == vu78 then
                                vu140(v242, vu77)
                            end
                        end
                    end
                    task.wait(2)
                end
            end)
        end
    end
})
vu212.Auto:Section({
    Title = "Auto Scrap Items",
    Icon = "cog"
})
vu212.Auto:Dropdown({
    Title = "Auto Scrap Items",
    Desc = "Choose the items",
    Values = {
        "Log",
        "Chair",
        "Tyre",
        "Bolt",
        "Broken Fan",
        "Broken Microwave",
        "Sheet Metal",
        "Old Radio",
        "Washing Machine",
        "Old Car Engine"
    },
    Multi = false,
    AllowNone = true,
    Callback = function(p243)
        vu81 = p243
    end
})
vu212.Auto:Toggle({
    Title = "Auto Scrap Item",
    Value = false,
    Callback = function(p244)
        vu82 = p244
        if p244 then
            task.spawn(function()
                while vu82 do
                    if vu81 then
                        local v245, v246, v247 = ipairs(vu207:WaitForChild("Items"):GetChildren())
                        while true do
                            local v248
                            v247, v248 = v245(v246, v247)
                            if v247 == nil then
                                break
                            end
                            if v248.Name == vu81 then
                                vu140(v248, vu80)
                            end
                        end
                    end
                    task.wait(2)
                end
            end)
        end
    end
})
vu212.Auto:Section({
    Title = "Auto Cook Food",
    Icon = "flame"
})
vu212.Auto:Dropdown({
    Title = "Auto Cook Food",
    Values = vu83,
    Multi = true,
    AllowNone = true,
    Callback = function(p249)
        local v250, v251, v252 = ipairs(vu83)
        while true do
            local v253
            v252, v253 = v250(v251, v252)
            if v252 == nil then
                break
            end
            vu84[v253] = table.find(p249, v253) ~= nil
        end
    end
})
vu212.Auto:Toggle({
    Title = "Auto Cook Food",
    Value = false,
    Callback = function(p254)
        vu85 = p254
    end
})
coroutine.wrap(function()
    while true do
        if vu85 then
            local v255, v256, v257 = pairs(vu84)
            while true do
                local v258
                v257, v258 = v255(v256, v257)
                if v257 == nil then
                    break
                end
                if v258 then
                    local v259, v260, v261 = ipairs(vu4:WaitForChild("Items"):GetChildren())
                    local v262 = v257
                    while true do
                        local v263
                        v261, v263 = v259(v260, v261)
                        if v261 == nil then
                            break
                        end
                        if v263.Name == v262 then
                            vu140(v263, vu77)
                        end
                    end
                end
            end
        end
        task.wait(0.5)
    end
end)()
vu212.Tp:Section({
    Title = "Teleport",
    Icon = "map"
})
vu212.Tp:Button({
    Title = "Teleport to Campfire",
    Locked = false,
    Callback = function()
        tp1()
    end
})
vu212.Tp:Button({
    Title = "Teleport to Stronghold",
    Locked = false,
    Callback = function()
        vu166()
    end
})
vu212.Tp:Section({
    Title = "Children",
    Icon = "eye"
})
local vu265 = vu212.Tp:Dropdown({
    Title = "Select Child",
    Values = vu161,
    Multi = false,
    AllowNone = true,
    Callback = function(p264)
        vu162 = p264[# p264] or vu161[1] or nil
    end
})
vu212.Tp:Button({
    Title = "Refresh List",
    Locked = false,
    Callback = function()
        local v266, v267 = vu159()
        vu161 = v267
        vu160 = v266
        if # vu161 <= 0 then
            vu162 = nil
            vu265:Refresh({
                "No child found"
            })
        else
            vu162 = vu161[1]
            vu265:Refresh(vu161)
        end
    end
})
vu212.Tp:Button({
    Title = "Teleport to Child",
    Locked = false,
    Callback = function()
        if vu162 and vu160 then
            local v268, v269, v270 = ipairs(vu161)
            while true do
                local v271
                v270, v271 = v268(v269, v270)
                if v270 == nil then
                    break
                end
                if v271 == vu162 then
                    local v272 = vu160[v270]
                    if v272 then
                        local v273 = v272.PrimaryPart or v272:FindFirstChildWhichIsA("BasePart")
                        local v274 = v273 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if v274 then
                            v274.CFrame = v273.CFrame + Vector3.new(0, 5, 0)
                        end
                    end
                    break
                end
            end
        end
    end
})
vu212.Tp:Section({
    Title = "Chest",
    Icon = "box"
})
local vu276 = vu212.Tp:Dropdown({
    Title = "Select Chest",
    Values = vu150,
    Multi = false,
    AllowNone = true,
    Callback = function(p275)
        vu151 = p275[# p275] or vu150[1] or nil
    end
})
vu212.Tp:Button({
    Title = "Refresh List",
    Locked = false,
    Callback = function()
        local v277, v278 = vu148()
        vu150 = v278
        vu149 = v277
        if # vu150 <= 0 then
            vu151 = nil
            vu276:Refresh({
                "No chests found"
            })
        else
            vu151 = vu150[1]
            vu276:Refresh(vu150)
        end
    end
})
vu212.Tp:Button({
    Title = "Teleport to Chest",
    Locked = false,
    Callback = function()
        if vu151 and vu149 then
            local v279, v280, v281 = ipairs(vu150)
            local v282 = 1
            while true do
                local v283
                v281, v283 = v279(v280, v281)
                if v281 == nil then
                    v281 = v282
                    break
                end
                if v283 == vu151 then
                    break
                end
            end
            local v284 = vu149[v281]
            if v284 then
                local v285 = v284.PrimaryPart or v284:FindFirstChildWhichIsA("BasePart")
                local v286 = v285 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if v286 then
                    v286.CFrame = v285.CFrame + Vector3.new(0, 5, 0)
                end
            end
        end
    end
})
vu212.br:Section({
    Title = "Junk",
    Icon = "box"
})
vu212.br:Dropdown({
    Title = "Select Junk Items",
    Desc = "Choose items to bring",
    Values = {
        "Tyre",
        "Bolt",
        "Broken Fan",
        "Broken Microwave",
        "Sheet Metal",
        "Old Radio",
        "Washing Machine",
        "Old Car Engine"
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p287)
        vu18 = p287
    end
})
vu212.br:Toggle({
    Title = "Bring Junk Items",
    Desc = "Before you Bring Unlocked 1 zone first!",
    Default = false,
    Callback = function(p288)
        vu25 = p288
        if p288 then
            if # vu18 <= 0 then
                vu25 = false
            else
                vu30 = true
                spawn(function()
                    while vu30 and vu25 do
                        local v289
                        if # vu18 <= 0 or not vu25 then
                            v289 = 0
                        else
                            vu76(vu18, function()
                                return vu25
                            end)
                            v289 = 0
                        end
                        while v289 < 3 and (vu25 and vu30) do
                            wait(0.1)
                            v289 = v289 + 0.1
                        end
                    end
                    vu30 = false
                end)
            end
        else
            vu30 = false
        end
    end
})
vu212.br:Section({
    Title = "Fuel",
    Icon = "flame"
})
vu212.br:Dropdown({
    Title = "Select Fuel Items",
    Desc = "Choose items to bring",
    Values = {
        "Log",
        "Chair",
        "Coal",
        "Fuel Canister",
        "Oil Barrel"
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p290)
        vu19 = p290
    end
})
vu212.br:Toggle({
    Title = "Bring Fuel Items",
    Desc = "Before you Bring Unlocked 1 Zone First!",
    Default = false,
    Callback = function(p291)
        vu26 = p291
        if p291 then
            if # vu19 <= 0 then
                vu26 = false
            else
                vu31 = true
                spawn(function()
                    while vu31 and vu26 do
                        local v292
                        if # vu19 <= 0 or not vu26 then
                            v292 = 0
                        else
                            vu76(vu19, function()
                                return vu26
                            end)
                            v292 = 0
                        end
                        while v292 < 3 and (vu26 and vu31) do
                            wait(0.1)
                            v292 = v292 + 0.1
                        end
                    end
                    vu31 = false
                end)
            end
        else
            vu31 = false
        end
    end
})
vu212.br:Section({
    Title = "Food",
    Icon = "utensils"
})
vu212.br:Dropdown({
    Title = "Select Food Items",
    Desc = "Choose items to bring",
    Values = {
        "Cake",
        "Cooked Steak",
        "Cooked Morsel",
        "Steak",
        "Morsel",
        "Berry",
        "Carrot"
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p293)
        vu20 = p293
    end
})
vu212.br:Toggle({
    Title = "Bring Food items",
    Desc = "Before you Bring Unlocked 1 Zone First!",
    Default = false,
    Callback = function(p294)
        vu27 = p294
        if p294 then
            if # vu20 <= 0 then
                vu27 = false
            else
                vu32 = true
                spawn(function()
                    while vu32 and vu27 do
                        local v295
                        if # vu20 <= 0 or not vu27 then
                            v295 = 0
                        else
                            vu76(vu20, function()
                                return vu27
                            end)
                            v295 = 0
                        end
                        while v295 < 3 and (vu27 and vu32) do
                            wait(0.1)
                            v295 = v295 + 0.1
                        end
                    end
                    vu32 = false
                end)
            end
        else
            vu32 = false
        end
    end
})
vu212.br:Section({
    Title = "Medicine",
    Icon = "bandage"
})
vu212.br:Dropdown({
    Title = "Select Medical Items",
    Desc = "Choose items to bring",
    Values = {
        "Bandage",
        "MedKit"
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p296)
        vu21 = p296
    end
})
vu212.br:Toggle({
    Title = "Bring Medical Items",
    Desc = "Before you Bring Unlocked 1 Zone First!",
    Default = false,
    Callback = function(p297)
        vu28 = p297
        if p297 then
            if # vu21 <= 0 then
                vu28 = false
            else
                vu33 = true
                spawn(function()
                    while vu33 and vu28 do
                        local v298
                        if # vu21 <= 0 or not vu28 then
                            v298 = 0
                        else
                            vu76(vu21, function()
                                return vu28
                            end)
                            v298 = 0
                        end
                        while v298 < 3 and (vu28 and vu33) do
                            wait(0.1)
                            v298 = v298 + 0.1
                        end
                    end
                    vu33 = false
                end)
            end
        else
            vu33 = false
        end
    end
})
vu212.br:Section({
    Title = "Equipment",
    Icon = "sword"
})
vu212.br:Dropdown({
    Title = "Select Equipment Items",
    Desc = "Choose items to bring",
    Values = {
        "Revolver",
        "Rifle",
        "Leather Body",
        "Iron Body",
        "Revolver Ammo",
        "Rifle Ammo",
        "Giant Sack",
        "Good Sack",
        "Strong Axe",
        "Good Axe"
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p299)
        vu22 = p299
    end
})
vu212.br:Toggle({
    Title = "Bring Equipment Items",
    Desc = "Before you Bring Unlocked 1 Zone First!",
    Default = false,
    Callback = function(p300)
        vu29 = p300
        if p300 then
            if # vu22 <= 0 then
                vu29 = false
            else
                vu34 = true
                spawn(function()
                    while vu34 and vu29 do
                        local v301
                        if # vu22 <= 0 or not vu29 then
                            v301 = 0
                        else
                            vu76(vu22, function()
                                return vu29
                            end)
                            v301 = 0
                        end
                        while v301 < 3 and (vu29 and vu34) do
                            wait(0.1)
                            v301 = v301 + 0.1
                        end
                    end
                    vu34 = false
                end)
            end
        else
            vu34 = false
        end
    end
})
vu212.Fly:Section({
    Title = "Main",
    Icon = "eye"
})
vu212.Fly:Slider({
    Title = "Fly Speed",
    Value = {
        Min = 1,
        Max = 20,
        Default = 1
    },
    Callback = function(p302)
        vu168 = p302
        if vu169 then
            task.spawn(function()
                while vu169 do
                    task.wait(0.1)
                    if game:GetService("UserInputService").TouchEnabled then
                        local v303 = vu206.LocalPlayer.Character
                        if v303 then
                            v303 = vu206.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        end
                        if v303 and v303:FindFirstChild("BodyVelocity") then
                            local v304 = v303:FindFirstChild("BodyVelocity")
                            v304.Velocity = v304.Velocity.Unit * (vu168 * 50)
                        end
                    end
                end
            end)
        end
    end
})
vu212.Fly:Toggle({
    Title = "Enable Fly",
    Value = false,
    Callback = function(p305)
        vu167 = p305
        if vu167 then
            if game:GetService("UserInputService").TouchEnabled then
                vu205()
            else
                vu186()
            end
        else
            vu187()
            vu189()
        end
    end
})
local vu306 = game:GetService("Players")
local vu307 = 16
local function vu310(p308)
    local v309 = vu306.LocalPlayer.Character
    if v309 then
        v309 = vu306.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    end
    if v309 then
        v309.WalkSpeed = p308
    end
end
vu212.Fly:Slider({
    Title = "Speed",
    Value = {
        Min = 16,
        Max = 150,
        Default = 16
    },
    Callback = function(p311)
        vu307 = p311
    end
})
vu212.Fly:Toggle({
    Title = "Enable Speed",
    Value = false,
    Callback = function(p312)
        vu310(p312 and vu307 or 16)
    end
})
local vu313 = game:GetService("Players")
local vu314 = game:GetService("RunService")
local vu315 = nil
vu212.Fly:Toggle({
    Title = "Noclip",
    Value = false,
    Callback = function(p316)
        if p316 then
            vu315 = vu314.Stepped:Connect(function()
                local v317 = vu313.LocalPlayer.Character
                if v317 then
                    local v318, v319, v320 = ipairs(v317:GetDescendants())
                    while true do
                        local v321
                        v320, v321 = v318(v319, v320)
                        if v320 == nil then
                            break
                        end
                        if v321:IsA("BasePart") then
                            v321.CanCollide = false
                        end
                    end
                end
            end)
        elseif vu315 then
            vu315:Disconnect()
            vu315 = nil
        end
    end
})
local vu322 = game:GetService("UserInputService")
local vu323 = game:GetService("Players")
local vu324 = nil
vu212.Fly:Toggle({
    Title = "Inf Jump",
    Value = false,
    Callback = function(p325)
        if p325 then
            vu324 = vu322.JumpRequest:Connect(function()
                local v326 = vu323.LocalPlayer.Character
                if v326 then
                    v326 = v326:FindFirstChildOfClass("Humanoid")
                end
                if v326 then
                    v326:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        elseif vu324 then
            vu324:Disconnect()
            vu324 = nil
        end
    end
})
function createESPText(p327, p328, p329)
    if not p327:FindFirstChild("ESPTexto") then
        local v330 = Instance.new("BillboardGui")
        v330.Name = "ESPTexto"
        v330.Adornee = p327
        v330.Size = UDim2.new(0, 100, 0, 20)
        v330.StudsOffset = Vector3.new(0, 2.5, 0)
        v330.AlwaysOnTop = true
        v330.MaxDistance = 300
        local v331 = Instance.new("TextLabel")
        v331.Parent = v330
        v331.Size = UDim2.new(1, 0, 1, 0)
        v331.BackgroundTransparency = 1
        v331.Text = p328
        v331.TextColor3 = p329 or Color3.fromRGB(255, 255, 0)
        v331.TextStrokeTransparency = 0.2
        v331.TextScaled = true
        v331.Font = Enum.Font.GothamBold
        v330.Parent = p327
    end
end
local function vu341(p332, p333)
    local v334, v335
    if p333 == "item" then
        v334 = vu207:FindFirstChild("Items")
        v335 = Color3.fromRGB(0, 255, 0)
    else
        if p333 ~= "mob" then
            return
        end
        v334 = vu207:FindFirstChild("Characters")
        v335 = Color3.fromRGB(255, 255, 0)
    end
    if v334 then
        local v336, v337, v338 = ipairs(v334:GetChildren())
        while true do
            local v339
            v338, v339 = v336(v337, v338)
            if v338 == nil then
                break
            end
            if v339.Name == p332 then
                local v340 = v339:IsA("BasePart") and v339 and v339 or v339:FindFirstChildWhichIsA("BasePart")
                if v340 then
                    createESPText(v340, v339.Name, v335)
                end
            end
        end
    end
end
local function vu354(p342, p343)
    local v344
    if p343 == "item" then
        v344 = vu207:FindFirstChild("Items")
    else
        if p343 ~= "mob" then
            return
        end
        v344 = vu207:FindFirstChild("Characters")
    end
    if v344 then
        local v345, v346, v347 = ipairs(v344:GetChildren())
        while true do
            local v348
            v347, v348 = v345(v346, v347)
            if v347 == nil then
                break
            end
            if v348.Name == p342 then
                local v349 = v348:IsA("BasePart") and v348 and v348 or v348:FindFirstChildWhichIsA("BasePart")
                if v349 then
                    local v350, v351, v352 = ipairs(v349:GetChildren())
                    while true do
                        local v353
                        v352, v353 = v350(v351, v352)
                        if v352 == nil then
                            break
                        end
                        if v353:IsA("BillboardGui") and v353.Name == "ESPTexto" then
                            v353:Destroy()
                        end
                    end
                end
            end
        end
    end
end
local vu355 = {}
local vu356 = {}
local vu357 = false
local vu358 = false
local vu359 = {}
vu212.esp:Section({
    Title = "Esp Items",
    Icon = "package"
})
vu212.esp:Dropdown({
    Title = "Esp Items",
    Values = vu16,
    Value = {},
    Multi = true,
    AllowNone = true,
    Callback = function(p360)
        vu355 = p360
        if vu357 then
            local v361, v362, v363 = ipairs(vu16)
            while true do
                local v364
                v363, v364 = v361(v362, v363)
                if v363 == nil then
                    break
                end
                if table.find(vu355, v364) then
                    vu341(v364, "item")
                else
                    vu354(v364, "item")
                end
            end
        else
            local v365, v366, v367 = ipairs(vu16)
            while true do
                local v368
                v367, v368 = v365(v366, v367)
                if v367 == nil then
                    break
                end
                vu354(v368, "item")
            end
        end
    end
})
vu212.esp:Toggle({
    Title = "Enable Esp",
    Value = false,
    Callback = function(p369)
        vu357 = p369
        local v370, v371, v372 = ipairs(vu16)
        while true do
            local v373
            v372, v373 = v370(v371, v372)
            if v372 == nil then
                break
            end
            if p369 and table.find(vu355, v373) then
                vu341(v373, "item")
            else
                vu354(v373, "item")
            end
        end
        if p369 then
            local v374 = not vu359.Items and vu207:FindFirstChild("Items")
            if v374 then
                vu359.Items = v374.ChildAdded:Connect(function(p375)
                    local v376 = table.find(vu355, p375.Name) and (p375:IsA("BasePart") and p375 and p375 or p375:FindFirstChildWhichIsA("BasePart"))
                    if v376 then
                        createESP(v376, p375.Name, Color3.fromRGB(0, 255, 0))
                    end
                end)
            end
        elseif vu359.Items then
            vu359.Items:Disconnect()
            vu359.Items = nil
        end
    end
})
vu212.esp:Section({
    Title = "Esp Entity",
    Icon = "user"
})
vu212.esp:Dropdown({
    Title = "Esp Entity",
    Values = vu17,
    Value = {},
    Multi = true,
    AllowNone = true,
    Callback = function(p377)
        vu356 = p377
        if vu358 then
            local v378, v379, v380 = ipairs(vu17)
            while true do
                local v381
                v380, v381 = v378(v379, v380)
                if v380 == nil then
                    break
                end
                if table.find(vu356, v381) then
                    vu341(v381, "mob")
                else
                    vu354(v381, "mob")
                end
            end
        else
            local v382, v383, v384 = ipairs(vu17)
            while true do
                local v385
                v384, v385 = v382(v383, v384)
                if v384 == nil then
                    break
                end
                vu354(v385, "mob")
            end
        end
    end
})
vu212.esp:Toggle({
    Title = "Enable Esp",
    Value = false,
    Callback = function(p386)
        vu358 = p386
        local v387, v388, v389 = ipairs(vu17)
        while true do
            local v390
            v389, v390 = v387(v388, v389)
            if v389 == nil then
                break
            end
            if p386 and table.find(vu356, v390) then
                vu341(v390, "mob")
            else
                vu354(v390, "mob")
            end
        end
        if p386 then
            local v391 = not vu359.Mobs and vu207:FindFirstChild("Characters")
            if v391 then
                vu359.Mobs = v391.ChildAdded:Connect(function(p392)
                    local v393 = table.find(vu356, p392.Name) and (p392:IsA("BasePart") and p392 and p392 or p392:FindFirstChildWhichIsA("BasePart"))
                    if v393 then
                        createESP(v393, p392.Name, Color3.fromRGB(255, 255, 0))
                    end
                end)
            end
        elseif vu359.Mobs then
            vu359.Mobs:Disconnect()
            vu359.Mobs = nil
        end
    end
})
vu212.Main:Section({
    Title = "Misc",
    Icon = "settings"
})
local vu394 = false
local vu395 = nil
local vu396 = {}
vu212.Main:Toggle({
    Title = "Instant Interact",
    Value = false,
    Callback = function(p397)
        vu394 = p397
        if p397 then
            vu396 = {}
            vu395 = task.spawn(function()
                while vu394 do
                    local v398 = vu207
                    local v399, v400, v401 = ipairs(v398:GetDescendants())
                    while true do
                        local v402
                        v401, v402 = v399(v400, v401)
                        if v401 == nil then
                            break
                        end
                        if v402:IsA("ProximityPrompt") then
                            if vu396[v402] == nil then
                                vu396[v402] = v402.HoldDuration
                            end
                            v402.HoldDuration = 0
                        end
                    end
                    task.wait(0.5)
                end
            end)
        else
            if vu395 then
                vu394 = false
            end
            local v403, v404, v405 = pairs(vu396)
            while true do
                local v406
                v405, v406 = v403(v404, v405)
                if v405 == nil then
                    break
                end
                if v405 and v405:IsA("ProximityPrompt") then
                    v405.HoldDuration = v406
                end
            end
            vu396 = {}
        end
    end
})
local vu407 = game:GetService("RunService")
local vu408 = game:GetService("ReplicatedStorage")
local vu409 = nil
vu212.Main:Toggle({
    Title = "Auto Stun Deer",
    Value = false,
    Callback = function(p410)
        if p410 then
            vu409 = vu407.RenderStepped:Connect(function()
                pcall(function()
                    local v411 = vu408:FindFirstChild("RemoteEvents")
                    if v411 then
                        v411 = vu408.RemoteEvents:FindFirstChild("DeerHitByTorch")
                    end
                    local v412 = vu207:FindFirstChild("Characters")
                    if v412 then
                        v412 = vu207.Characters:FindFirstChild("Deer")
                    end
                    if v411 and v412 then
                        v411:InvokeServer(v412)
                    end
                end)
                task.wait(0.1)
            end)
        elseif vu409 then
            vu409:Disconnect()
            vu409 = nil
        end
    end
})
vu212.Vision:Section({
    Title = "Vision",
    Icon = "eye"
})
local vu413 = {
    Sky = nil,
    Bloom = nil,
    CampfireEffect = nil
};
(function()
    local v414 = game:GetService("Lighting")
    local v415 = v414:FindFirstChild("Sky")
    local v416 = v414:FindFirstChild("Bloom")
    local v417 = v414:FindFirstChild("CampfireEffect")
    if v415 and not vu413.Sky then
        vu413.Sky = v415.Parent
    end
    if v416 and not vu413.Bloom then
        vu413.Bloom = v416.Parent
    end
    if v417 and not vu413.CampfireEffect then
        vu413.CampfireEffect = v417.Parent
    end
end)()
local vu418 = nil;
(function()
    local v419 = game:GetService("Lighting"):FindFirstChild("ColorCorrection")
    if v419 and not vu418 then
        vu418 = v419.Parent
    end
end)()
vu212.Vision:Toggle({
    Title = "Disable Fog",
    Desc = "",
    Value = false,
    Callback = function(p420)
        local v421 = game:GetService("Lighting")
        if p420 then
            local v422 = v421:FindFirstChild("Sky")
            local v423 = v421:FindFirstChild("Bloom")
            local v424 = v421:FindFirstChild("CampfireEffect")
            if v422 then
                v422.Parent = nil
            end
            if v423 then
                v423.Parent = nil
            end
            if v424 then
                v424.Parent = nil
            end
        else
            local v425 = game:FindFirstChild("Sky", true)
            local v426 = game:FindFirstChild("Bloom", true)
            local v427 = game:FindFirstChild("CampfireEffect", true)
            local v428 = v425 or v421:FindFirstChild("Sky")
            local v429 = v426 or v421:FindFirstChild("Bloom")
            local v430 = v427 or v421:FindFirstChild("CampfireEffect")
            if v428 then
                v428.Parent = vu413.Sky or v421
            end
            if v429 then
                v429.Parent = vu413.Bloom or v421
            end
            if v430 then
                v430.Parent = vu413.CampfireEffect or v421
            end
        end
    end
})
local vu431 = {
    Brightness = nil,
    Ambient = nil,
    OutdoorAmbient = nil,
    ShadowSoftness = nil,
    GlobalShadows = nil,
    Technology = nil
};
(function()
    local v432 = game:GetService("Lighting")
    if not vu431.Brightness then
        vu431.Brightness = v432.Brightness
        vu431.Ambient = v432.Ambient
        vu431.OutdoorAmbient = v432.OutdoorAmbient
        vu431.ShadowSoftness = v432.ShadowSoftness
        vu431.GlobalShadows = v432.GlobalShadows
        vu431.Technology = v432.Technology
    end
end)()
vu212.Vision:Toggle({
    Title = "Disable NightCampFire Effect",
    Desc = "",
    Value = false,
    Callback = function(p433)
        local v434 = game:GetService("Lighting")
        if p433 then
            local v435 = v434:FindFirstChild("ColorCorrection")
            if v435 then
                if not vu418 then
                    vu418 = v435.Parent
                end
                v435.Parent = nil
            end
        else
            local v436 = v434:FindFirstChild("ColorCorrection") or game:FindFirstChild("ColorCorrection", true)
            if v436 then
                v436.Parent = v434
            end
        end
    end
})
vu212.Vision:Toggle({
    Title = "Fullbright",
    Desc = "",
    Value = false,
    Callback = function(p437)
        local v438 = game:GetService("Lighting")
        if p437 then
            v438.Brightness = 2
            v438.Ambient = Color3.new(1, 1, 1)
            v438.OutdoorAmbient = Color3.new(1, 1, 1)
            v438.ShadowSoftness = 0
            v438.GlobalShadows = false
            v438.Technology = Enum.Technology.Compatibility
        else
            v438.Brightness = vu431.Brightness
            v438.Ambient = vu431.Ambient
            v438.OutdoorAmbient = vu431.OutdoorAmbient
            v438.ShadowSoftness = vu431.ShadowSoftness
            v438.GlobalShadows = vu431.GlobalShadows
            v438.Technology = vu431.Technology
        end
    end
})
Info = vu212.Info
if not ui then
    ui = {}
end
if not ui.Creator then
    ui.Creator = {}
end
function ui.Creator.Request(pu439)
    local vu440 = game:GetService("HttpService")
    local v442, v443 = pcall(function()
        if not vu440.RequestAsync then
            return {
                Body = vu440:GetAsync(pu439.Url),
                StatusCode = 200,
                Success = true
            }
        end
        local v441 = vu440:RequestAsync({
            Url = pu439.Url,
            Method = pu439.Method or "GET",
            Headers = pu439.Headers or {}
        })
        return {
            Body = v441.Body,
            StatusCode = v441.StatusCode,
            Success = v441.Success
        }
    end)
    if v442 then
        return v443
    end
    error("HTTP Request failed: " .. tostring(v443))
end
local vu444 = "Desplock"
local vu445 = "https://discord.com/api/v10/invites/" .. vu444 .. "?with_counts=true&with_expiration=true";
(function()
    local v447, v448 = pcall(function()
        local v446 = {
            Url = vu445,
            Method = "GET",
            Headers = {
                ["User-Agent"] = "RobloxBot/1.0",
                Accept = "application/json"
            }
        }
        return game:GetService("HttpService"):JSONDecode(ui.Creator.Request(v446).Body)
    end)
    if v447 and (v448 and v448.guild) then
        local vu449 = Info:Paragraph({
            Title = v448.guild.name,
            Desc = " <font color=\"#52525b\">\226\151\143</font> Member Count : " .. tostring(v448.approximate_member_count) .. "\n <font color=\"#16a34a\">\226\151\143</font> Online Count : " .. tostring(v448.approximate_presence_count),
            Image = "https://cdn.discordapp.com/icons/" .. v448.guild.id .. "/" .. v448.guild.icon .. ".png?size=1024",
            ImageSize = 42
        })
        Info:Button({
            Title = "Update Info",
            Callback = function()
                local v451, v452 = pcall(function()
                    local v450 = {
                        Url = vu445,
                        Method = "GET"
                    }
                    return game:GetService("HttpService"):JSONDecode(ui.Creator.Request(v450).Body)
                end)
                if v451 and (v452 and v452.guild) then
                    vu449:SetDesc(" <font color=\"#52525b\">\226\151\143</font> Member Count : " .. tostring(v452.approximate_member_count) .. "\n <font color=\"#16a34a\">\226\151\143</font> Online Count : " .. tostring(v452.approximate_presence_count))
                    vu1:Notify({
                        Title = "Discord Info Updated",
                        Content = "Successfully refreshed Discord statistics",
                        Duration = 2,
                        Icon = "refresh-cw"
                    })
                else
                    vu1:Notify({
                        Title = "Update Failed",
                        Content = "Could not refresh Discord info",
                        Duration = 3,
                        Icon = "alert-triangle"
                    })
                end
            end
        })
        Info:Button({
            Title = "Copy Discord Invite",
            Callback = function()
                setclipboard("https://discord.gg/" .. vu444)
                vu1:Notify({
                    Title = "Copied!",
                    Content = "Discord invite copied to clipboard",
                    Duration = 2,
                    Icon = "clipboard-check"
                })
            end
        })
    else
        Info:Paragraph({
            Title = "Error fetching Discord Info",
            Desc = "Unable to load Discord information. Check your internet connection.",
            Image = "triangle-alert",
            ImageSize = 26,
            Color = "Red"
        })
        print("Discord API Error:", v448)
    end
end)()
Info:Divider()
Info:Section({
    Title = "Desplock Hub",
    TextXAlignment = "Center",
    TextSize = 17
})
Info:Divider()
Info:Paragraph({
    Title = "Discord",
    Desc = "DesplockScripts",
    Image = "rbxassetid://122375768646273",
    ImageSize = 30,
    Thumbnail = "",
    ThumbnailSize = 0,
    Locked = false
})
Info:Paragraph({
    Title = "Desplock Hub 99 nights",
    Desc = "discord.gg/Desplock | By DRKscripts",
    Image = "rbxassetid://122375768646273",
    ImageSize = 30,
    Thumbnail = "",
    ThumbnailSize = 0,
    Locked = false
})
Info:Paragraph({
    Title = "Discord",
    Desc = "Join our discord for more scripts!",
    Image = "rbxassetid://122375768646273",
    ImageSize = 30,
    Thumbnail = "",
    ThumbnailSize = 0,
    Locked = false,
    Buttons = {
        {
            Icon = "copy",
            Title = "Copy Link",
            Callback = function()
                setclipboard("https://discord.gg/Desplock")
                print("Copied discord link to clipboard!")
            end
        }
    }
})
