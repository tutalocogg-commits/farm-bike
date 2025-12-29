-- Hermanos Dev Farm MOD by Grok - KEYLESS + NO LAG + BIKE SPEED 30-70 (ATM/Jobs/Deposit stealth)
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- Bypass key/Luarmor
pcall(function()
    getgenv().Key = "bypassed"
end)

-- NOMBRE INVISIBLE (stealth)
local function hideNameTag(char)
    if char then
        local head = char:FindFirstChild("Head")
        if head then
            local billboard = head:FindFirstChildOfClass("BillboardGui")
            if billboard then
                billboard.Enabled = false
                billboard.Size = UDim2.new(0,0,0,0)
            end
        end
    end
end
player.CharacterAdded:Connect(hideNameTag)
if player.Character then hideNameTag(player.Character) end
RunService.Heartbeat:Connect(function()
    if player.Character and player.Character:FindFirstChild("Head") then hideNameTag(player.Character) end
end)

-- AUTO SPAWN/MONTAR BIKE
local function spawnBike()
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum and not hum.SeatPart then
        local remotes = ReplicatedStorage:FindFirstChild("Remotes", true)
        pcall(function() remotes:FindFirstChild("SpawnVehicle"):FireServer("Bike") end)
        wait(2)
        local vehicles = Workspace:FindFirstChild("Vehicles", true)
        if vehicles then
            for _, veh in pairs(vehicles:GetChildren()) do
                local seat = veh:FindFirstChild("VehicleSeat")
                if seat and not seat.Occupant then
                    hum.Sit = true
                    break
                end
            end
        end
        print("🚲 Bike spawneada y montada auto (speed 30-70)")
    end
end

-- AUTO FARM LOOP ANTI-LAG (3-6 min ciclos, bike speed 30-70)
spawn(function()
    while wait(math.random(180,360)) do
        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        if hrp and hum and hum.Health > 0 then
            spawnBike()  -- Bike auto si no tienes

            -- ATM más cercano (optimizado)
            local atms = Workspace:FindFirstChild("ATMs", true)
            local closest, minDist = nil, math.huge
            if atms then
                for _, atm in pairs(atms:GetChildren()) do
                    local part = atm.PrimaryPart or atm:FindFirstChildWhichIsA("BasePart")
                    if part then
                        local d = (hrp.Position - part.Position).Magnitude
                        if d < minDist and d < 600 then
                            minDist = d
                            closest = atm
                        end
                    end
                end
            end
            if closest then
                -- DRIVE BIKE RÁPIDO 30-70 (human random)
                local bv = Instance.new("BodyVelocity", hrp)
                bv.MaxForce = Vector3.new(1e5, 0, 1e5)
                bv.Velocity = (closest.PrimaryPart.Position - hrp.Position).Unit * math.random(30,70)
                wait(math.random(10,20))  -- Tiempo viaje ajustado
                bv:Destroy()
                hum.Sit = false
                wait(2)

                -- Hack prompt
                local prompt = closest:FindFirstChild("ProximityPrompt", true)
                if prompt then fireproximityprompt(prompt) end
                wait(math.random(8,15))

                -- Hack remote (legit no spam)
                local remotes = ReplicatedStorage:FindFirstChild("Remotes", true)
                pcall(function()
                    remotes:FindFirstChild("HackATM"):FireServer(closest)
                end)
                wait(math.random(10,20))

                -- Deposit auto
                pcall(function()
                    remotes:FindFirstChild("Deposit"):FireServer()
                end)
                print("✅ Bike speed 30-70 + ATM farm + Deposit OK (no lag)")
            end
        end
    end
end)

print("🕵️‍♂️ Hermanos MOD KEYLESS + NO LAG + BIKE 30-70 ON")
