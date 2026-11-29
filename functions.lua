--[[ ZeroVector Premium Report
  Services: Workspace, Players, TeleportService, HttpService, CoreGui, RunService, ReplicatedStorage
  Web requests: :HttpGet x1
    https://games.roblox.com/v1/games/
  Remotes: remote:FireServer, ReplicatedStorage.GameEvents.PetsService:FireServer
]]
local Workspace2 = game:GetService("Workspace")
local service = game:GetService("Players")
local localPlayer = service.LocalPlayer
local TeleportService = game:GetService("TeleportService")
local localPlayer3 = service.LocalPlayer
local character = localPlayer3.Character
local tbl = {
    _autoBuySelectedGearsRunning = false,
    _autoBuyAllGearsRunning = false,
    _autoBuySelectedSeedsRunning = false,
    _autoBuyAllSeedsRunning = false,
    _autoBuySelectedEggsRunning = false,
    _autoBuyAllEggsRunning = false,
}
tbl.techControl = {stop = false}
tbl.shopConnections = {}
tbl._autoBuyTasks = {}
tbl.getAvailableShopList = function(instance)
    if not instance then
        warn("[BeastHub] ShopGui not found!")
        return {}
    end
    if tbl.shopConnections[instance] then
        local v, v2, v4 = ipairs(tbl.shopConnections[instance])
        for _, connection in v, v2, v4 do
            connection:Disconnect()
        end
    end
    tbl.shopConnections[instance] = {}
    local list = {}
    local frame2 = instance:FindFirstChild("Frame")
    if frame2 then
        frame2 = instance.Frame:FindFirstChild("ScrollingFrame")
    end
    if not frame2 then
        warn("[BeastHub] ScrollingFrame not found in shopGui:", instance.Name)
        return list
    end
    local v5, v6, v8 = ipairs(frame2:GetChildren())
    for _, frame in v5, v6, v8 do
        if frame:IsA("Frame") then
            local frame3 = frame:FindFirstChild("Frame")
            if frame3 then
                frame3 = frame.Frame:FindFirstChild("Value")
            end
            if frame3 then
                local tbl2 = {
                    Name = frame.Name,
                    ValueObject = frame3,
                    ParentFrame = frame,
                }
                local connection = frame3:GetPropertyChangedSignal("Value"):Connect(function() end)
                table.insert(tbl.shopConnections[instance], connection)
                table.insert(list, tbl2)
            end
        end
    end
    table.sort(list, function(instance3, instance4)
        return instance3.Name:lower() < instance4.Name:lower()
    end)
    return list
end
tbl.buyItemsLive = function(remote, callback, arg, callback2, arg2, callback3)
    if tbl._autoBuyTasks[callback2] then
        return
    end
    local v4 = task.spawn(function()
        local ipairs2
        while true do
            if not callback2() then
                break
            end
            local v5 = type(callback)
            do
                local skipped = false
                if v5 == "function" then
                    v5 = callback()
                    if v5 then
                        skipped = true
                    end
                end
                if not skipped then
                    v5 = callback
                end
            end
            local flag = false
            local v6, v8, v9 = ipairs(arg)
            for _, name2 in v6, v8, v9 do
                if not callback2() then
                    break
                end
                local instance2 = nil
                ipairs2 = ipairs
                local v11, v13
                ipairs2, v11, v13 = ipairs2(v5)
                for _, instance in ipairs2, v11, v13 do
                    if instance.Name == name2 then
                        instance2 = instance
                        break
                    end
                end
                if instance2 then
                    ipairs2 = instance2.ValueObject
                    ipairs2 = ipairs2.Value
                    if 0 < ipairs2 then
                        flag = true
                        ipairs2 = arg2
                        do
                            local skipped = false
                            if ipairs2 == "BuySeedStock" then
                                ipairs2 = {}
                                ipairs2[1] = "Shop"
                                ipairs2[2] = name2
                                if ipairs2 then
                                    skipped = true
                                end
                            end
                            if not skipped then
                                ipairs2 = {}
                                ipairs2[1] = name2
                            end
                        end
                        local v12 = pcall(function()
                            if callback2() then
                                remote:FireServer(table.unpack(ipairs2))
                            end
                        end)
                        if not v12 then
                            warn("[BeastHub] Failed to buy item:", name2)
                        end
                        if callback3 then
                            callback3(v12, name2)
                        end
                        task.wait(0.1)
                    end
                end
            end
            task.wait(flag and 0 or 1)
        end
        tbl._autoBuyTasks[callback2] = nil
    end)
    tbl._autoBuyTasks[callback2] = v4
end
tbl.delayedRejoin = function(arg)
    print("Rejoining in " .. arg .. " seconds...")
    task.wait(arg)
    TeleportService:Teleport(game.PlaceId, localPlayer3)
end
tbl.serverHop = function()
    local service2 = game:GetService("TeleportService")
    local HttpService = game:GetService("HttpService")
    local localPlayer2 = game:GetService("Players").LocalPlayer
    local fn = function()
        local str3
        local str4 = ""
        while true do
            str3 = "https://games.roblox.com/v1/games/"
            str3 = str3 .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. str4
            local success2, result2 = pcall(function()
                return game:HttpGet(str3)
            end)
            if success2 then
                local data = HttpService:JSONDecode(result2)
                local v9, v10, v11 = ipairs(data.data)
                for _, v in v9, v10, v11 do
                    if v.playing < v.maxPlayers then
                        if v.id ~= game.JobId then
                            return v.id
                        end
                    end
                end
                if data.nextPageCursor then
                    str4 = data.nextPageCursor
                else
                    break
                end
            else
                break
            end
            task.wait(1)
        end
        return nil
    end
    local v8 = fn()
    if v8 then
        service2:TeleportToPlaceInstance(game.PlaceId, v8, localPlayer2)
    else
        warn("No server found")
    end
end
tbl.instantServerHop = function()
    tbl.serverHop()
end
tbl.setNoclip = function(arg)
    local character2 = localPlayer3.Character
    if not character2 then
        return
    end
    local v, v2, v4 = ipairs(character2:GetDescendants())
    for _, basePart in v, v2, v4 do
        if basePart:IsA("BasePart") then
            basePart.CanCollide = not arg
        end
    end
end
tbl.SessionData = {
    Timer = {
        {Time = 0, Luck = 0},
        {Time = 300, Luck = 0.01},
        {Time = 600, Luck = 0.025},
        {Time = 1500, Luck = 0.05},
        {Time = 2700, Luck = 0.075},
        {Time = 4500, Luck = 0.1},
    },
}
tbl.getSessionLuck = function(arg)
    local num = 0
    local v2, v4, v5 = ipairs(tbl.SessionData.Timer)
    for _, v in v2, v4, v5 do
        if arg >= v.Time then
            num = v.Luck
        else
            break
        end
    end
    return num
end
tbl.minutesToSeconds = function(arg)
    return arg * 60
end
tbl.createLuckGUI = function()
    local instance, connection
    local service2 = game:GetService("CoreGui")
    instance = service2.FindFirstChild
    instance = instance(service2, "BeastHubLuckGUI")
    if instance then
        instance = service2.BeastHubLuckGUI
        local instance5 = instance
        instance = instance.Destroy
        instance(instance5)
    end
    instance = Instance
    instance = instance.new
    instance = instance("ScreenGui")
    instance.Name = "BeastHubLuckGUI"
    instance.Parent = service2
    local frame = Instance.new("Frame")
    frame.Name = "LuckFrame"
    frame.Size = UDim2.new(0, 85, 0, 15)
    frame.Position = UDim2.new(1, -115, 1, -20)
    frame.BackgroundTransparency = 0.3
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.Parent = instance
    local imageLabel = Instance.new("ImageLabel")
    imageLabel.Name = "BeastHubIcon"
    local uDim2 = UDim2.new(0, 15, 0, 15)
    imageLabel.Size = uDim2
    local uDim22 = UDim2.new(0, 0, 0, 0)
    imageLabel.Position = uDim22
    imageLabel.BackgroundTransparency = 1
    imageLabel.Image = "rbxassetid://88823002331312"
    imageLabel.Parent = frame
    local textLabel = Instance.new("TextLabel")
    textLabel.Name = "LuckLabel"
    local uDim23 = UDim2.new(0, 85, 0, 15)
    textLabel.Size = uDim23
    local uDim24 = UDim2.new(0, 5, 0, 0)
    textLabel.Position = uDim24
    textLabel.BackgroundTransparency = 1
    local color3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextColor3 = color3
    textLabel.TextScaled = true
    textLabel.Text = "Luck: 0%"
    textLabel.Parent = frame
    local v = os.time()
    connection = nil
    local connection2 = game:GetService("RunService").Heartbeat:Connect(function(deltaTime)
        if not instance.Parent then
            connection:Disconnect()
            return
        end
        local v2 = os.time() - v
        if v2 % 60 == 0 then
            textLabel.Text = "Luck: +" .. math.floor(tbl.getSessionLuck(v2) * 1000) / 10 .. "%"
        end
    end)
    connection = connection2
    return instance
end
tbl.getMyFarmPetEggs = function()
    if not game.Players.LocalPlayer then
        warn("[BeastHub] Local player not found!")
        return {}
    end
    local farm = Workspace2:WaitForChild("Farm")
    local instance3 = nil
    local v, v2, v4 = pairs(farm:GetChildren())
    for _, instance in v, v2, v4 do
        local v9 = instance:IsA("Folder")
        if v9 or instance:IsA("Model") then
            local important2 = instance:FindFirstChild("Important")
            if important2 then
                important2 = instance.Important:FindFirstChild("Data")
                if important2 then
                    important2 = instance.Important.Data:FindFirstChild("Owner")
                end
            end
            if important2 then
                if important2.Value == game.Players.LocalPlayer.Name then
                    instance3 = instance
                    break
                end
            end
        end
    end
    if not instance3 then
        return {}
    end
    local important = instance3:FindFirstChild("Important")
    if important then
        important = instance3.Important:FindFirstChild("Objects_Physical")
    end
    if not important then
        warn("[BeastHub] Objects_Physical folder not found in your farm!")
        return {}
    end
    local list = {}
    local v5, v6, v8 = pairs(important:GetChildren())
    for _, model in v5, v6, v8 do
        if model:IsA("Model") then
            if model.Name == "PetEgg" then
                table.insert(list, model)
            end
        end
    end
    return list
end
tbl._disableEggCollisionConnections = {}
tbl.disableEggCollision = function(arg)
    local instance4, pairs2, getChildren
    if not game.Players.LocalPlayer then
        instance4 = "[BeastHub] Local player not found!"
        warn(instance4)
        return
    end
    instance4 = Workspace2
    local waitForChild = Workspace2.WaitForChild
    local instance6 = waitForChild(instance4, "Farm")
    instance4 = nil
    pairs2 = pairs
    getChildren = instance6.GetChildren
    local v, v6, v9, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20
    getChildren, v, v6, v9, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20 = getChildren(instance6)
    local v2
    pairs2, getChildren, v2 = pairs2(getChildren, v, v6, v9, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20)
    for _, instance in pairs2, getChildren, v2 do
        local important = instance:FindFirstChild("Important")
        if important then
            important = instance.Important:FindFirstChild("Data")
            if important then
                important = instance.Important.Data:FindFirstChild("Owner")
            end
        end
        if important then
            if important.Value == game.Players.LocalPlayer.Name then
                instance4 = instance
                break
            end
        end
    end
    if not instance4 then
        return
    end
    function pairs2(instance)
        local v5, v8, v10 = pairs(instance:GetChildren())
        for _, model in v5, v8, v10 do
            if model:IsA("Model") then
                if model.Name == "PetEgg" then
                    local v21, v22, v23 = ipairs(model:GetDescendants())
                    for _, basePart in v21, v22, v23 do
                        if basePart:IsA("BasePart") then
                            basePart.CanCollide = not arg
                        end
                    end
                end
            end
        end
    end
    local instance7 = instance4
    getChildren = instance4.FindFirstChild
    getChildren = getChildren(instance7, "Important")
    if getChildren then
        getChildren = instance4.Important
        local getChildren2 = getChildren
        getChildren = getChildren.FindFirstChild
        getChildren = getChildren(getChildren2, "Objects_Physical")
    end
    if getChildren then
        pairs2(getChildren)
        if tbl._disableEggCollisionConnections[getChildren] then
            local v5, v8, v10 = ipairs(tbl._disableEggCollisionConnections[getChildren])
            for _, connection in v5, v8, v10 do
                connection:Disconnect()
            end
        end
        tbl._disableEggCollisionConnections[getChildren] = {}
        local connection2 = getChildren.ChildAdded:Connect(function()
            task.wait()
            pairs2(getChildren)
        end)
        table.insert(tbl._disableEggCollisionConnections[getChildren], connection2)
    end
    instance6.ChildAdded:Connect(function(child)
        local name = child
        local firstChild = child.FindFirstChild(name, "Important")
        if firstChild then
            local important = child.Important
            name = important
            firstChild = important.FindFirstChild(name, "Data")
            if firstChild then
                local data = child.Important.Data
                name = data
                firstChild = data.FindFirstChild(name, "Owner")
            end
        end
        if firstChild then
            name = firstChild.Value
            if name == game.Players.LocalPlayer.Name then
                instance4 = child
                name = child.Important
                local name3 = name
                name = name.FindFirstChild
                name = name(name3, "Objects_Physical")
                if name then
                    pairs2(name)
                    local connection = name.ChildAdded:Connect(function()
                        task.wait()
                        pairs2(name)
                    end)
                    tbl._disableEggCollisionConnections[name] = {connection}
                end
            end
        end
    end)
end
tbl.loadCustomTeam = function(arg, callback, callback2)
    local function fn4()
        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
        local data = module:GetData()
        return data
    end
    local fn = function()
        local v5 = fn4()
        if not v5.PetsData then
            warn("PetsData missing")
            return nil
        end
        local equippedPets = v5.PetsData.EquippedPets
        if not equippedPets or type(equippedPets) ~= "table" then
            warn("EquippedPets missing or invalid")
            return nil
        end
        local list = {}
        local v8, v10, v14 = ipairs(equippedPets)
        for _, v in v8, v10, v14 do
            table.insert(list, v)
        end
        return list
    end
    local v4 = fn()
    if v4 then
        if 0 < #v4 then
            local v5, v8, v10 = ipairs(v4)
            for _, v in v5, v8, v10 do
                local tbl2 = {"UnequipPet", v}
                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer(unpack(tbl2))
                task.wait()
            end
        end
    end
    local fn2 = function()
        local success2, result2 = pcall(function()
            local v = callback()
            if typeof(v) ~= "CFrame" then
                return nil
            end
            return v * CFrame.new(0, 0, -5)
        end)
        if success2 then
            return result2
        else
            warn("EquipLocationError " .. tostring(result2))
            return nil
        end
    end
    local v6 = fn2()
    local fn3 = function()
        local list = {}
        local success2, result2 = pcall(function()
            return readfile("BeastHub/" .. arg .. ".txt")
        end)
        if not success2 then
            warn("Failed to read " .. arg .. ".txt")
            return list
        end
        local v, v5, v8 = string.gmatch(result2, "([^\n]+)")
        for k in v, v5, v8 do
            local match = string.match(k, "({[%w%-]+})")
            if match then
                table.insert(list, match)
            end
        end
        return list
    end
    local v9 = fn3()
    if #v9 == 0 then
        callback2(arg .. " is empty", "", 3)
        return
    end
    local v11, v12, v13 = ipairs(v9)
    for _, v in v11, v12, v13 do
        local tbl2 = {"EquipPet", v, v6}
        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer(unpack(tbl2))
        task.wait()
    end
end
tbl.loadCustomTeamDropdown = function(arg, arg2, arg3, type3, type4, callback, callback2)
    local type2, callback4, num
    type2 = type
    callback4 = arg
    type2 = type2(callback4)
    do
        local skipped = false
        if type2 == "table" then
            type2 = #arg
            if type2 ~= 0 then
                skipped = true
            end
        end
        if not skipped then
            type2 = callback2
            callback4 = "Error: Mimics list is empty or invalid"
            num = 3
            type2(callback4, "", num)
            return
        end
    end
    type2 = type
    callback4 = arg2
    type2 = type2(callback4)
    if type2 ~= "string" or arg2 == "" then
        type2 = callback2
        callback4 = "Error: Spider pet not selected"
        num = 3
        type2(callback4, "", num)
        return
    end
    type2 = type
    callback4 = arg3
    type2 = type2(callback4)
    if type2 ~= "string" or arg3 == "" then
        type2 = callback2
        callback4 = "Error: Eagle pet not selected"
        num = 3
        type2(callback4, "", num)
        return
    end
    type2 = tonumber
    callback4 = type3
    type2 = type2(callback4)
    type3 = type2
    type2 = tonumber
    callback4 = type4
    type2 = type2(callback4)
    type4 = type2
    if not type3 or type3 <= 0 then
        type2 = callback2
        callback4 = "Error: Invalid spider delay, defaulting to 30s"
        num = 3
        type2(callback4, "", num)
        type3 = 30
    end
    if not type4 or type4 <= 0 then
        type2 = callback2
        callback4 = "Error: Invalid eagle delay, defaulting to 30s"
        num = 3
        type2(callback4, "", num)
        type4 = 30
    end
    type2 = string
    type2 = type2.match
    callback4 = arg2
    type2 = type2(callback4, "({[%w%-]+})")
    callback4 = string
    callback4 = callback4.match
    callback4 = callback4(arg3, "({[%w%-]+})")
    function num()
        local list = {}
        local v8 = arg
        if not v8 or type(arg) ~= "table" then
            return list
        end
        local v9, v10, v11 = ipairs(arg)
        for _, v in v9, v10, v11 do
            local match = string.match(v, "({[%w%-]+})")
            if match then
                table.insert(list, match)
            end
        end
        return list
    end
    local function fn()
        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
        return module:GetData()
    end
    local function fn2()
        local v8 = fn()
        if not v8.PetsData then
            return nil
        end
        local equippedPets = v8.PetsData.EquippedPets
        if not equippedPets or type(equippedPets) ~= "table" then
            return nil
        end
        local list = {}
        local v9, v10, v11 = ipairs(equippedPets)
        for _, v in v9, v10, v11 do
            table.insert(list, v)
        end
        return list
    end
    local function fn3(arg6, arg7)
        local num2 = 0
        callback2(arg6 .. math.floor(arg7 - num2) .. "s left", "", 1)
        while arg7 > num2 do
            if tbl.techControl.stop then
                break
            end
            num2 = num2 + task.wait(1)
        end
    end
    local fn4 = function()
        local success2, result2 = pcall(function()
            local v = callback()
            if typeof(v) ~= "CFrame" then
                return nil
            end
            return v * CFrame.new(0, 0, -5)
        end)
        if success2 then
            return result2
        else
            warn("EquipLocationError " .. tostring(result2))
            return nil
        end
    end
    local v3 = fn4()
    task.spawn(function()
        while true do
            if tbl.techControl.stop then
                break
            end
            if type2 then
                if not tbl.techControl.stop then
                    local v8 = fn2()
                    if v8 then
                        if 0 < #v8 then
                            local v9, v11, v13 = ipairs(v8)
                            for _, v in v9, v11, v13 do
                                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("UnequipPet", v)
                                task.wait()
                            end
                        end
                    end
                    local v10 = num()
                    if #v10 == 0 then
                        callback2("Missing setup! Check Automations tab -> 9 Pets tech", "", 3)
                        return
                    end
                    local v12, v14, v15 = ipairs(v10)
                    for _, v in v12, v14, v15 do
                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("EquipPet", v, v3)
                        task.wait()
                    end
                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("EquipPet", type2, v3)
                    fn3("Spider delay: ", type3)
                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("UnequipPet", type2)
                end
            end
            if tbl.techControl.stop then
                break
            end
            if callback4 then
                if not tbl.techControl.stop then
                    local v8 = fn2()
                    if v8 then
                        if 0 < #v8 then
                            local v9, v11, v13 = ipairs(v8)
                            for _, v in v9, v11, v13 do
                                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("UnequipPet", v)
                                task.wait()
                            end
                        end
                    end
                    local v10 = num()
                    if #v10 == 0 then
                        callback2("Missing setup! Check Automations tab -> 9 Pets tech", "", 3)
                        return
                    end
                    local v12, v14, v15 = ipairs(v10)
                    for _, v in v12, v14, v15 do
                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("EquipPet", v, v3)
                        task.wait()
                    end
                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("EquipPet", callback4, v3)
                    fn3("Eagle delay: ", type4)
                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("PetsService", 9000000000):FireServer("UnequipPet", callback4)
                end
            end
            if tbl.techControl.stop then
                break
            end
        end
    end)
end
tbl.switchToLoadoutWithTech = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
    local success2, result2 = pcall(function()
        tbl.loadCustomTeamDropdown(arg, arg2, arg3, arg4, arg5, arg6, arg7)
    end)
    if not success2 then
        print("Error in switching to loadout")
    end
end
tbl.switchToLoadout = function(arg, arg2, arg3)
    local success2, result2 = pcall(function()
        if arg then
            tbl.loadCustomTeam(arg, arg2, arg3)
        end
    end)
    if not success2 then
        print("Error in switching to loadout")
    end
end
tbl.petOdds = {}
tbl.getPetOdds = function()
    local module = require(game:GetService("ReplicatedStorage").Data.PetRegistry)
    local tbl2 = {}
    if not module.PetEggs then
        warn("PetRegistry.PetEggs not found!")
        return tbl2
    end
    local v4, v5, v6 = pairs(module.PetEggs)
    for k, v in v4, v5, v6 do
        if k ~= "Fake Egg" then
            if v.RarityData then
                if v.RarityData.Items then
                    local v8, v9, v10 = pairs(v.RarityData.Items)
                    for k2, v2 in v8, v9, v10 do
                        if v2.ItemOdd then
                            tbl2[k2] = v2.ItemOdd
                        end
                    end
                end
            end
        end
    end
    return tbl2
end
tbl.getPetList = function()
    local module = require(game:GetService("ReplicatedStorage").Data.PetRegistry)
    local list = {}
    if not module.PetList then
        warn("PetRegistry.PetList not found!")
        return list
    end
    local v2, v4, v5 = pairs(module.PetList)
    for k, v in v2, v4, v5 do
        table.insert(list, k)
    end
    return list
end
task.wait()
local success, result = pcall(tbl.getPetOdds)
if not success then
    warn("Failed to get Pet Odds: ", result)
    tbl.petOdds = {}
else
    tbl.petOdds = result
end
tbl.getRarePets = function(arg)
    local list = {}
    local success2, result2 = pcall(function()
        local v2, v4, v5 = pairs(arg)
        for k, v in v2, v4, v5 do
            if (tonumber(v) <= 2 or k == "Golem" or k == "Seal" or k == "Dilophosaurus") and k ~= "Ankylosaurus" then
                table.insert(list, k)
            end
        end
    end)
    if not success2 then
        warn("Error while filtering rare pets: ", result2)
    end
    return list
end
tbl.rarePets = tbl.getRarePets(tbl.petOdds)
tbl.isRarePet = function(arg)
    local v2, v4, v5 = ipairs(tbl.rarePets)
    for _, v in v2, v4, v5 do
        if v == arg then
            return true
        end
    end
    return false
end
tbl.eggESPenabled = false
tbl.eggESP = function(arg)
    tbl.eggESPenabled = arg
    if tbl.eggESPenabled then
        task.spawn(function()
            while true do
                if not tbl.eggESPenabled then
                    break
                end
                tbl.eggESPsupport()
                task.wait(1)
            end
        end)
    end
end
tbl.eggESPsupport = function()
    local farm = Workspace:FindFirstChild("Farm")
    if not farm then
        warn("Farm folder not found in Workspace")
        return
    end
    local v, v2, v4 = ipairs(farm:GetChildren())
    for _, instance in v, v2, v4 do
        local instance8 = instance
        local findFirstChild = instance.FindFirstChild
        local str2 = "Important"
        local instance3 = findFirstChild(instance8, str2)
        local instance4 = instance3 or instance8
        if instance3 then
            str2 = instance3
            instance4 = instance3.FindFirstChild(str2, "Data")
        end
        local stringValue = instance4 or str2
        if instance4 then
            stringValue = instance4:FindFirstChild("Owner")
        end
        if stringValue then
            if stringValue:IsA("StringValue") then
                if stringValue.Value == localPlayer3.Name then
                    local objectsPhysical = instance3:FindFirstChild("Objects_Physical")
                    if objectsPhysical then
                        local v6, v8, v9 = ipairs(objectsPhysical:GetChildren())
                        for _, model in v6, v8, v9 do
                            if model:IsA("Model") then
                                if model.Name == "PetEgg" then
                                    local esp = model:FindFirstChild("ESP")
                                    if esp then
                                        local v10, v11, v12 = ipairs(esp:GetChildren())
                                        for _, boxHandleAdornment in v10, v11, v12 do
                                            if boxHandleAdornment:IsA("BoxHandleAdornment") then
                                                local billboardGui = boxHandleAdornment:FindFirstChildWhichIsA("BillboardGui")
                                                if billboardGui then
                                                    local textLabel = billboardGui:FindFirstChildWhichIsA("TextLabel")
                                                    if textLabel then
                                                        local text = textLabel.Text
                                                        local match = string.match(text, "0%)'>(.-)</font>")
                                                        local match2 = string.match(text, ">([^>]-)KG")
                                                        if match and match2 then
                                                            local v13 = match2:match("^%s*(.-)%s*$")
                                                            local text2 = "<font color='rgb(100,255,100)'>" .. match .. "</font>"
                                                            if tbl.isRarePet(match) then
                                                                text2 = "<font color='rgb(255,0,0)'>" .. match .. "</font>"
                                                            end
                                                            local text3 = "<font color='rgb(100,255,100)'>" .. v13 .. "</font>"
                                                            local num = tonumber(v13)
                                                            local text4 = nil
                                                            if num and num < 3 then
                                                                text4 = text2 .. "=" .. text3
                                                            elseif num and 3 <= num then
                                                                text4 = "<b><font color='rgb(255,0,0)' size='12'>HUGE</font></b><br/>" .. text2 .. "=" .. text3
                                                            end
                                                            if text4 then
                                                                if text4 ~= textLabel.Text then
                                                                    textLabel.Text = text4
                                                                end
                                                            end
                                                        end
                                                    else
                                                        print("BillboardGui has no TextLabel")
                                                    end
                                                else
                                                    print("No BillboardGui found under BoxHandleAdornment")
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    else
                        warn("Objects_Physical folder not found inside Important for your farm")
                    end
                    return
                end
            end
        end
    end
    warn("No farm found with Owner = " .. localPlayer3.Name)
end
tbl._hideOtherFarmsRunning = false
tbl._originalFarmParents = {}
tbl.hideOtherPlayersGarden = function(arg)
    local warn2, str2
    if not game.Players.LocalPlayer then
        warn2 = warn
        str2 = "[BeastHub] Local player not found!"
        warn2(str2)
        return
    end
    warn2 = Workspace2
    str2 = warn2
    warn2 = warn2.WaitForChild
    warn2 = warn2(str2, "Farm")
    str2 = tbl
    str2._hideOtherFarmsRunning = arg
    function str2(instance3)
        local v = instance3:IsA("Folder")
        if v or instance3:IsA("Model") then
            local important = instance3:FindFirstChild("Important")
            if important then
                important = instance3.Important:FindFirstChild("Data")
                if important then
                    important = instance3.Important.Data:FindFirstChild("Owner")
                end
            end
            if important then
                if important.Value ~= game.Players.LocalPlayer.Name then
                    if arg then
                        if not tbl._originalFarmParents[instance3] then
                            tbl._originalFarmParents[instance3] = instance3.Parent
                            instance3.Parent = nil
                        end
                    elseif tbl._originalFarmParents[instance3] then
                        local parent = tbl._originalFarmParents[instance3]
                        if not parent then
                            parent = warn2
                        end
                        instance3.Parent = parent
                        tbl._originalFarmParents[instance3] = nil
                    end
                end
            end
        end
    end
    local v2, v5, v8 = pairs(warn2:GetChildren())
    for _, v in v2, v5, v8 do
        str2(v)
    end
    if arg then
        if not tbl._hideOtherFarmsConnection then
            local connection = warn2.ChildAdded:Connect(function(child)
                task.wait()
                if tbl._hideOtherFarmsRunning then
                    str2(child)
                end
            end)
            tbl._hideOtherFarmsConnection = connection
        end
    else
        local v4, v6, v9 = pairs(tbl._originalFarmParents)
        for k, v in v4, v6, v9 do
            if k then
                if k.Parent == nil then
                    k.Parent = warn2
                end
            end
        end
        tbl._originalFarmParents = {}
        if tbl._hideOtherFarmsConnection then
            tbl._hideOtherFarmsConnection:Disconnect()
            tbl._hideOtherFarmsConnection = nil
        end
    end
end
tbl._fairyAutoRejoinRunning = false
tbl.canRun = function()
    return tonumber(os.date("%M")) < 20
end
tbl.autoRejoinOnFairyEvent = function(arg)
    tbl._fairyAutoRejoinRunning = true
    while true do
        if not tbl._fairyAutoRejoinRunning then
            break
        end
        if tbl.canRun() then
            print("Hourly event active, auto rejoin will trigger now. (" .. os.date("%H:%M:%S") .. ")")
            print("Auto rejoin will be 20mins for max upgraded fairy event duration.")
            print("Auto rejoin will stop after 20mins")
            tbl.delayedRejoin(arg)
        else
            print("Not hourly event yet. Auto rejoin will not run (" .. os.date("%H:%M:%S") .. ")")
            task.wait(10)
        end
        task.wait(5)
    end
    print("Fairy auto rejoin stopped.")
end
tbl.stopFairyAutoRejoin = function()
    tbl._fairyAutoRejoinRunning = false
end
tbl.moveFallFestivalToWorkspace = function()
    pcall(function()
        local fairyEvent = Workspace2:FindFirstChild("FairyEvent")
        if fairyEvent then
            fairyEvent:Destroy()
        end
        local interaction = Workspace2:FindFirstChild("Interaction")
        if interaction then
            local updateItems = interaction:FindFirstChild("UpdateItems")
            if updateItems then
                local fairyGenius = updateItems:FindFirstChild("FairyGenius")
                if fairyGenius then
                    fairyGenius:Destroy()
                end
            end
        end
        local fallFestival = game:GetService("ReplicatedStorage").Modules.UpdateService:FindFirstChild("Fall Festival")
        if fallFestival then
            if fallFestival.Parent ~= Workspace2 then
                fallFestival.Parent = Workspace2
            end
        end
    end)
end
return tbl
