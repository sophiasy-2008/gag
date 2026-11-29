--[[ ZeroVector Premium Report
  Services: ReplicatedStorage
  Remotes: ReplicatedStorage.GameEvents.PetsService:FireServer, ReplicatedStorage.GameEvents.PetBoostService:FireServer, callback11.GameEvents.ActivePetService:FireServer, ReplicatedStorage.GameEvents.SprinklerService:FireServer, ReplicatedStorage.GameEvents.DeleteObject:FireServer
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
local tbl = {
    mimicsListFor9Pets = "",
    spiderFor9Pets = "",
    eagleFor9Pets = "",
    delayToStayInSpider = 30,
    delayToStayInEagle = 30,
}
tbl.init = function(arg, callback, window, arg2, arg3, callback2, arg4, callback3, callback4, arg5, arg6, arg7, arg8, callback5, arg9, arg10)
    local tbl2, tbl3, v5, remote2, tbl5, tbl6, v8, remote3, tbl8, tbl9, v11, remote4, tbl11, tbl12, tbl14, tbl15, tbl17, tab2, callback6, tbl20, tbl22, tbl23, str8, tab3, instance2, tab4, callback7, str12, getgenv2, tbl27, getgenv3
    local createTab = window.CreateTab
    local tab = createTab(window, "Automation")
    local function fn3(name)
        local v, v2, v16 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
        for _, tool in v, v2, v16 do
            if tool:IsA("Tool") then
                if tool.Name == name then
                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                    return true
                end
            end
        end
        return false
    end
    local createSection = tab.CreateSection
    createSection(tab, "Cancel Animation A")
    local createParagraph = tab.CreateParagraph
    local tbl4 = {Title = "Pickup/Place:", Content = "None"}
    local v3 = createParagraph(tab, tbl4)
    local createDropdown4 = tab.CreateDropdown
    tbl2 = {}
    tbl2.Name = "Select Pet/s"
    tbl3 = {}
    tbl2.Options = tbl3
    tbl3 = {}
    tbl2.CurrentOption = tbl3
    tbl2.MultipleOptions = true
    tbl2.Flag = "selectPetsForCancelAnim"
    function tbl3(list3)
        local v = table.concat(list3, ", ")
        if v == "" then
            v = "None"
        end
        v3:Set({Title = "Pickup/Place:", Content = v})
    end
    tbl2.Callback = tbl3
    local v4 = createDropdown4(tab, tbl2)
    tbl2 = tab
    local createButton = tab.CreateButton
    tbl3 = {}
    tbl3.Name = "Refresh list"
    function v5()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v4:Refresh(list3)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    tbl3.Callback = v5
    createButton(tbl2, tbl3)
    tbl2 = tab
    local createButton2 = tab.CreateButton
    tbl3 = {}
    tbl3.Name = "Clear Selected"
    function v5()
        v4:Set({})
        v3:Set({Title = "Pickup/Place:", Content = "None"})
    end
    tbl3.Callback = v5
    createButton2(tbl2, tbl3)
    tbl2 = tab
    local createInput2 = tab.CreateInput
    tbl3 = {}
    tbl3.Name = "Animation Cancel delay"
    tbl3.CurrentValue = ""
    tbl3.PlaceholderText = "seconds"
    tbl3.RemoveTextAfterFocusLost = false
    tbl3.Flag = "animationCancelDelay"
    function v5(arg11)
    end
    tbl3.Callback = v5
    local v7 = createInput2(tbl2, tbl3)
    tbl2 = false
    tbl3 = 0
    v5 = nil
    remote2 = nil
    local createToggle = tab.CreateToggle
    local tbl7 = {
        Name = "Cancel Animation",
        CurrentValue = false,
        Flag = "cancelAnimation",
    }
    function tbl5(arg11)
        local getgenv4, instance, remote, num, v2, callback8
        tbl2 = arg11
        local now = tick()
        while true do
            getgenv4 = getgenv
            getgenv4 = getgenv4()
            getgenv4 = getgenv4.ConfigLoaded
            if getgenv4 then
                break
            end
            getgenv4 = tick
            getgenv4 = getgenv4()
            getgenv4 = getgenv4 - now
            if 30 <= getgenv4 then
                getgenv4 = callback
                instance = "CA failed to load, please rejoin"
                remote = ""
                num = 5
                getgenv4(instance, remote, num)
                break
            end
            getgenv4 = task
            getgenv4 = getgenv4.wait
            instance = 0.5
            getgenv4(instance)
        end
        getgenv4 = task
        getgenv4 = getgenv4.wait
        instance = 2
        getgenv4(instance)
        getgenv4 = arg10
        getgenv4 = tbl2
        if getgenv4 then
            getgenv4 = arg9
            getgenv4.isSafeToPickPlace = true
            function getgenv4()
                local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                local data = module:GetData()
                return data
            end
            instance = getgenv4
            instance = instance()
            remote = table
            remote = remote.clear
            num = arg2
            num = num.allowedCancelAnimPets
            remote(num)
            remote = ipairs
            num = instance.PetsData
            num = num.EquippedPets
            if not num then
                num = {}
            end
            local v27
            remote, num, v27 = remote(num)
            for _, v in remote, num, v27 do
                callback8 = arg2
                callback8 = callback8.allowedCancelAnimPets
                callback8[v] = true
            end
            remote = v5
            if remote then
                return
            end
            remote = game
            num = remote
            remote = remote.GetService
            remote = remote(num, "ReplicatedStorage")
            remote = remote.GameEvents
            remote = remote.PetCooldownsUpdated
            remote = remote.OnClientEvent
            num = remote
            remote = remote.Connect
            remote = remote(num, function(arg12, arg13)
                local v = typeof(arg13)
                do
                    local skipped = false
                    if v == "table" then
                        v = arg13[1]
                        if v then
                            v = arg13[1].Time
                            if v then
                                skipped = true
                            end
                        end
                    end
                    if not skipped then
                        v = 0
                    end
                end
                if typeof(v) == "string" then
                    if string.lower(v) == "ready" then
                        arg2.petCooldownsCancelAnim[arg12] = 0
                    end
                elseif typeof(v) == "number" then
                    arg2.petCooldownsCancelAnim[arg12] = v
                else
                    arg2.petCooldownsCancelAnim[arg12] = 0
                end
            end)
            remote2 = remote
            remote = {}
            num = tonumber
            num = num(v7.CurrentValue)
            local num3 = 0
            while num3 < 5 do
                v2 = v4
                v2 = v2.CurrentOption
                remote = v2 or remote
                if not v2 then
                    v2 = {}
                    remote = v2
                end
                v2 = tonumber
                v2 = v2(v7.CurrentValue)
                num = v2
                if num and num < 0.2 then
                    num = 0.2
                end
                v2 = #remote
                if 0 < v2 then
                    if not num then
                        v2 = callback
                        callback8 = ""
                        v2("Invalid delay/cd input", callback8, 3)
                        return
                    end
                    break
                end
                v2 = task
                v2 = v2.wait
                v2(0.5)
                num3 = num3 + 0.5
            end
            v2 = #remote
            if v2 == 0 then
                v2 = callback
                callback8 = ""
                v2("Missing setup, please select pets", callback8, 3)
                return
            end
            function v2(arg12)
                local v, v29, v30 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                for _, tool in v, v29, v30 do
                    if tool:GetAttribute("PET_UUID") == arg12 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                    end
                end
            end
            callback8 = CFrame
            callback8 = callback8.new
            callback8 = callback8(callback4():PointToWorldSpace(Vector3.new(8, 0, -50)))
            local v28 = task.spawn(function()
                local tbl32 = {}
                callback("CA Delay: " .. num, "", 2)
                while true do
                    if not tbl2 then
                        break
                    end
                    if not arg9.isSafeToPickPlace then
                        table.clear(arg2.pendingCancelAt)
                        task.wait(0.2)
                    else
                        local currentOption = v4.CurrentOption
                        if not currentOption then
                            currentOption = {}
                        end
                        remote = currentOption
                        local v29 = tbl3
                        local v30, v31, v32 = ipairs(remote)
                        for _, v in v30, v31, v32 do
                            if not arg9.isSafeToPickPlace then
                                table.clear(arg2.pendingCancelAt)
                            end
                            if not tbl2 then
                                break
                            end
                            local v33 = v:match("^[^|]+|%s*(.+)$")
                            if not v33 then
                                v33 = ""
                            end
                            local v34 = v33:match("^%s*(.-)%s*$")
                            if v34 ~= "" then
                                local v35 = arg2.petCooldownsCancelAnim[v34]
                                local isMatch = arg2.allowedCancelAnimPets[v34] == true
                                local v36 = os.clock()
                                if not isMatch then
                                    if arg2.pendingCancelAt[v34] then
                                        arg2.pendingCancelAt[v34].expire = v36 + 1
                                    end
                                end
                                local v37 = tbl32[v34]
                                if v37 and v36 >= v37 then
                                    tbl32[v34] = nil
                                    v37 = nil
                                end
                                if v37 then
                                elseif isMatch and v35 then
                                    if v35 <= 0 or v35 == math.huge then
                                        if not arg2.pendingCancelAt[v34] then
                                            arg2.pendingCancelAt[v34] = {t = v36 + num, expire = v36 + num + 1, gen = v29}
                                        end
                                    end
                                end
                                local v38 = arg2.pendingCancelAt[v34]
                                if v38 then
                                    if v38.expire then
                                        if v36 > v38.expire then
                                            arg2.pendingCancelAt[v34] = nil
                                        end
                                    elseif v38.t then
                                        if v36 >= v38.t then
                                            if arg9.isSafeToPickPlace then
                                                task.wait()
                                                local v39 = os.clock()
                                                local isMatch2 = arg2.pendingCancelAt[v34] ~= nil
                                                local expire = v38.expire
                                                local jump = false
                                                if not (v39 > expire) then
                                                    expire = arg2.pendingCancelAt[v34]
                                                    if expire == v38 then
                                                        jump = true
                                                    end
                                                end
                                                if not jump then
                                                    expire = arg2.pendingCancelAt[v34]
                                                end
                                                if not jump and expire == v38 then
                                                    arg2.pendingCancelAt[v34] = nil
                                                elseif jump then
                                                    if isMatch2 then
                                                        tbl32[v34] = v39 + 1
                                                        game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("UnequipPet", v34)
                                                        task.wait()
                                                        if arg9.isSafeToPickPlace then
                                                            local v40 = os.clock()
                                                            local isMatch3 = arg2.pendingCancelAt[v34] ~= nil
                                                            if not arg9.isSafeToPickPlace then
                                                                table.clear(arg2.pendingCancelAt)
                                                            end
                                                            if isMatch3 then
                                                                if arg2.pendingCancelAt[v34] == v38 then
                                                                    if arg9.isSafeToPickPlace then
                                                                        v2(v34)
                                                                        game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("EquipPet", v34, callback8)
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if arg2.pendingCancelAt[v34] == v38 then
                                                            arg2.pendingCancelAt[v34] = nil
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(0.1)
                end
                v5 = nil
            end)
            v5 = v28
        else
            getgenv4 = tbl3
            getgenv4 = getgenv4 + 1
            tbl3 = getgenv4
            getgenv4 = remote2
            if getgenv4 then
                getgenv4 = remote2
                instance = getgenv4
                getgenv4 = getgenv4.Disconnect
                getgenv4(instance)
                getgenv4 = nil
                remote2 = getgenv4
            end
            getgenv4 = arg2
            instance = {}
            getgenv4.petCooldownsCancelAnim = instance
            tbl2 = false
            getgenv4 = nil
            v5 = getgenv4
        end
    end
    tbl7.Callback = tbl5
    local v10 = createToggle(tab, tbl7)
    local createDivider = tab.CreateDivider
    createDivider(tab)
    local createSection2 = tab.CreateSection
    createSection2(tab, "Cancel Animation B")
    local createParagraph2 = tab.CreateParagraph
    local tbl10 = {Title = "Pickup/Place B:", Content = "None"}
    local v13 = createParagraph2(tab, tbl10)
    local createDropdown5 = tab.CreateDropdown
    tbl5 = {}
    tbl5.Name = "Select Pet/s B"
    tbl6 = {}
    tbl5.Options = tbl6
    tbl6 = {}
    tbl5.CurrentOption = tbl6
    tbl5.MultipleOptions = true
    tbl5.Flag = "selectPetsForCancelAnimB"
    function tbl6(list3)
        local v = table.concat(list3, ", ")
        if v == "" then
            v = "None"
        end
        v13:Set({Title = "Pickup/Place B:", Content = v})
    end
    tbl5.Callback = tbl6
    local v15 = createDropdown5(tab, tbl5)
    tbl5 = tab
    local createButton3 = tab.CreateButton
    tbl6 = {}
    tbl6.Name = "Refresh list B"
    function v8()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v15:Refresh(list3)
            end
        else
            callback("equipped pets error B", "", 3)
        end
    end
    tbl6.Callback = v8
    createButton3(tbl5, tbl6)
    tbl5 = tab
    local createButton4 = tab.CreateButton
    tbl6 = {}
    tbl6.Name = "Clear Selected B"
    function v8()
        v15:Set({})
        v13:Set({Title = "Pickup/Place B:", Content = "None"})
    end
    tbl6.Callback = v8
    createButton4(tbl5, tbl6)
    tbl5 = tab
    local createInput3 = tab.CreateInput
    tbl6 = {}
    tbl6.Name = "Animation Cancel delay B"
    tbl6.CurrentValue = ""
    tbl6.PlaceholderText = "seconds"
    tbl6.RemoveTextAfterFocusLost = false
    tbl6.Flag = "animationCancelDelayB"
    function v8(arg11)
    end
    tbl6.Callback = v8
    local v17 = createInput3(tbl5, tbl6)
    tbl5 = false
    tbl6 = 0
    v8 = nil
    remote3 = nil
    local createToggle2 = tab.CreateToggle
    local tbl13 = {
        Name = "Cancel Animation B",
        CurrentValue = false,
        Flag = "cancelAnimationB",
    }
    function tbl8(arg11)
        local getgenv4, instance, remote, num, v2, callback9
        tbl5 = arg11
        local now = tick()
        while true do
            getgenv4 = getgenv
            getgenv4 = getgenv4()
            getgenv4 = getgenv4.ConfigLoaded
            if getgenv4 then
                break
            end
            getgenv4 = tick
            getgenv4 = getgenv4()
            getgenv4 = getgenv4 - now
            if 30 <= getgenv4 then
                getgenv4 = callback
                instance = "CA B failed to load, please rejoin"
                remote = ""
                num = 5
                getgenv4(instance, remote, num)
                break
            end
            getgenv4 = task
            getgenv4 = getgenv4.wait
            instance = 0.5
            getgenv4(instance)
        end
        getgenv4 = task
        getgenv4 = getgenv4.wait
        instance = 2
        getgenv4(instance)
        getgenv4 = arg10
        getgenv4 = tbl5
        if getgenv4 then
            getgenv4 = arg9
            getgenv4.isSafeToPickPlace = true
            function getgenv4()
                local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                local data = module:GetData()
                return data
            end
            instance = getgenv4
            instance = instance()
            remote = table
            remote = remote.clear
            num = arg2
            num = num.allowedCancelAnimPetsB
            remote(num)
            remote = ipairs
            num = instance.PetsData
            num = num.EquippedPets
            if not num then
                num = {}
            end
            local v27
            remote, num, v27 = remote(num)
            for _, v in remote, num, v27 do
                callback9 = arg2
                callback9 = callback9.allowedCancelAnimPetsB
                callback9[v] = true
            end
            remote = v8
            if remote then
                return
            end
            remote = game
            num = remote
            remote = remote.GetService
            remote = remote(num, "ReplicatedStorage")
            remote = remote.GameEvents
            remote = remote.PetCooldownsUpdated
            remote = remote.OnClientEvent
            num = remote
            remote = remote.Connect
            remote = remote(num, function(arg12, arg13)
                local v = typeof(arg13)
                do
                    local skipped = false
                    if v == "table" then
                        v = arg13[1]
                        if v then
                            v = arg13[1].Time
                            if v then
                                skipped = true
                            end
                        end
                    end
                    if not skipped then
                        v = 0
                    end
                end
                if typeof(v) == "string" then
                    if string.lower(v) == "ready" then
                        arg2.petCooldownsCancelAnimB[arg12] = 0
                    end
                elseif typeof(v) == "number" then
                    arg2.petCooldownsCancelAnimB[arg12] = v
                else
                    arg2.petCooldownsCancelAnimB[arg12] = 0
                end
            end)
            remote3 = remote
            remote = {}
            num = tonumber
            num = num(v17.CurrentValue)
            local num3 = 0
            while num3 < 5 do
                v2 = v15
                v2 = v2.CurrentOption
                remote = v2 or remote
                if not v2 then
                    v2 = {}
                    remote = v2
                end
                v2 = tonumber
                v2 = v2(v17.CurrentValue)
                num = v2
                if num and num < 0.2 then
                    num = 0.2
                end
                v2 = #remote
                if 0 < v2 then
                    if not num then
                        v2 = callback
                        callback9 = ""
                        v2("Invalid delay/cd input B", callback9, 3)
                        return
                    end
                    break
                end
                v2 = task
                v2 = v2.wait
                v2(0.5)
                num3 = num3 + 0.5
            end
            v2 = #remote
            if v2 == 0 then
                v2 = callback
                callback9 = ""
                v2("Missing setup B, please select pets", callback9, 3)
                return
            end
            function v2(arg12)
                local v, v29, v30 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                for _, tool in v, v29, v30 do
                    if tool:GetAttribute("PET_UUID") == arg12 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                    end
                end
            end
            callback9 = CFrame
            callback9 = callback9.new
            callback9 = callback9(callback4():PointToWorldSpace(Vector3.new(8, 0, -50)))
            local v28 = task.spawn(function()
                local tbl32 = {}
                callback("CA B Delay: " .. num, "", 2)
                while true do
                    if not tbl5 then
                        break
                    end
                    if not arg9.isSafeToPickPlace then
                        table.clear(arg2.pendingCancelAtB)
                        task.wait(0.2)
                    else
                        local currentOption = v15.CurrentOption
                        if not currentOption then
                            currentOption = {}
                        end
                        remote = currentOption
                        local v29 = tbl6
                        local v30, v31, v32 = ipairs(remote)
                        for _, v in v30, v31, v32 do
                            if not arg9.isSafeToPickPlace then
                                table.clear(arg2.pendingCancelAtB)
                            end
                            if not tbl5 then
                                break
                            end
                            local v33 = v:match("^[^|]+|%s*(.+)$")
                            if not v33 then
                                v33 = ""
                            end
                            local v34 = v33:match("^%s*(.-)%s*$")
                            if v34 ~= "" then
                                local v35 = arg2.petCooldownsCancelAnimB[v34]
                                local isMatch = arg2.allowedCancelAnimPetsB[v34] == true
                                local v36 = os.clock()
                                if not isMatch then
                                    if arg2.pendingCancelAtB[v34] then
                                        arg2.pendingCancelAtB[v34].expire = v36 + 1
                                    end
                                end
                                local v37 = tbl32[v34]
                                if v37 and v36 >= v37 then
                                    tbl32[v34] = nil
                                    v37 = nil
                                end
                                if not v37 and isMatch and v35 then
                                    if v35 <= 0 or v35 == math.huge then
                                        if not arg2.pendingCancelAtB[v34] then
                                            arg2.pendingCancelAtB[v34] = {t = v36 + num, expire = v36 + num + 1, gen = v29}
                                        end
                                    end
                                end
                                local v38 = arg2.pendingCancelAtB[v34]
                                if v38 then
                                    if v38.expire then
                                        if v36 > v38.expire then
                                            arg2.pendingCancelAtB[v34] = nil
                                        end
                                    elseif v38.t then
                                        if v36 >= v38.t then
                                            if arg9.isSafeToPickPlace then
                                                task.wait()
                                                local v39 = os.clock()
                                                local isMatch2 = arg2.pendingCancelAtB[v34] ~= nil
                                                local expire = v38.expire
                                                local jump = false
                                                if not (v39 > expire) then
                                                    expire = arg2.pendingCancelAtB[v34]
                                                    if expire == v38 then
                                                        jump = true
                                                    end
                                                end
                                                if not jump then
                                                    expire = arg2.pendingCancelAtB[v34]
                                                end
                                                if not jump and expire == v38 then
                                                    arg2.pendingCancelAtB[v34] = nil
                                                elseif jump then
                                                    if isMatch2 then
                                                        tbl32[v34] = v39 + 1
                                                        game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("UnequipPet", v34)
                                                        task.wait()
                                                        if arg9.isSafeToPickPlace then
                                                            local v40 = os.clock()
                                                            local isMatch3 = arg2.pendingCancelAtB[v34] ~= nil
                                                            if not arg9.isSafeToPickPlace then
                                                                table.clear(arg2.pendingCancelAtB)
                                                            end
                                                            if isMatch3 then
                                                                if arg2.pendingCancelAtB[v34] == v38 then
                                                                    if arg9.isSafeToPickPlace then
                                                                        v2(v34)
                                                                        game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("EquipPet", v34, callback9)
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if arg2.pendingCancelAtB[v34] == v38 then
                                                            arg2.pendingCancelAtB[v34] = nil
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(0.1)
                end
                v8 = nil
            end)
            v8 = v28
        else
            getgenv4 = tbl6
            getgenv4 = getgenv4 + 1
            tbl6 = getgenv4
            getgenv4 = remote3
            if getgenv4 then
                getgenv4 = remote3
                instance = getgenv4
                getgenv4 = getgenv4.Disconnect
                getgenv4(instance)
                getgenv4 = nil
                remote3 = getgenv4
            end
            getgenv4 = arg2
            instance = {}
            getgenv4.petCooldownsCancelAnimB = instance
            tbl5 = false
            getgenv4 = nil
            v8 = getgenv4
        end
    end
    tbl13.Callback = tbl8
    local v18 = createToggle2(tab, tbl13)
    local createDivider2 = tab.CreateDivider
    createDivider2(tab)
    local createSection3 = tab.CreateSection
    createSection3(tab, "Cancel Animation C")
    local createParagraph3 = tab.CreateParagraph
    local tbl16 = {Title = "Pickup/Place C:", Content = "None"}
    local v19 = createParagraph3(tab, tbl16)
    local createDropdown6 = tab.CreateDropdown
    tbl8 = {}
    tbl8.Name = "Select Pet/s C"
    tbl9 = {}
    tbl8.Options = tbl9
    tbl9 = {}
    tbl8.CurrentOption = tbl9
    tbl8.MultipleOptions = true
    tbl8.Flag = "selectPetsForCancelAnimC"
    function tbl9(list3)
        local v = table.concat(list3, ", ")
        if v == "" then
            v = "None"
        end
        v19:Set({Title = "Pickup/Place C:", Content = v})
    end
    tbl8.Callback = tbl9
    local v20 = createDropdown6(tab, tbl8)
    tbl8 = tab
    local createButton5 = tab.CreateButton
    tbl9 = {}
    tbl9.Name = "Refresh list C"
    function v11()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v20:Refresh(list3)
            end
        else
            callback("equipped pets error C", "", 3)
        end
    end
    tbl9.Callback = v11
    createButton5(tbl8, tbl9)
    tbl8 = tab
    local createButton6 = tab.CreateButton
    tbl9 = {}
    tbl9.Name = "Clear Selected C"
    function v11()
        v20:Set({})
        v19:Set({Title = "Pickup/Place C:", Content = "None"})
    end
    tbl9.Callback = v11
    createButton6(tbl8, tbl9)
    tbl8 = tab
    local createInput4 = tab.CreateInput
    tbl9 = {}
    tbl9.Name = "Animation Cancel delay C"
    tbl9.CurrentValue = ""
    tbl9.PlaceholderText = "seconds"
    tbl9.RemoveTextAfterFocusLost = false
    tbl9.Flag = "animationCancelDelayC"
    function v11(arg11)
    end
    tbl9.Callback = v11
    local v21 = createInput4(tbl8, tbl9)
    tbl8 = false
    tbl9 = 0
    v11 = nil
    remote4 = nil
    local createToggle3 = tab.CreateToggle
    local tbl18 = {
        Name = "Cancel Animation C",
        CurrentValue = false,
        Flag = "cancelAnimationC",
    }
    tbl18.Callback = function(arg11)
        local getgenv4, instance, remote, num, v2, callback10
        tbl8 = arg11
        local now = tick()
        while true do
            getgenv4 = getgenv
            getgenv4 = getgenv4()
            getgenv4 = getgenv4.ConfigLoaded
            if getgenv4 then
                break
            end
            getgenv4 = tick
            getgenv4 = getgenv4()
            getgenv4 = getgenv4 - now
            if 30 <= getgenv4 then
                getgenv4 = callback
                instance = "CA C failed to load, please rejoin"
                remote = ""
                num = 5
                getgenv4(instance, remote, num)
                break
            end
            getgenv4 = task
            getgenv4 = getgenv4.wait
            instance = 0.5
            getgenv4(instance)
        end
        getgenv4 = task
        getgenv4 = getgenv4.wait
        instance = 2
        getgenv4(instance)
        getgenv4 = arg10
        getgenv4 = tbl8
        if getgenv4 then
            getgenv4 = arg9
            getgenv4.isSafeToPickPlace = true
            function getgenv4()
                local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                local data = module:GetData()
                return data
            end
            instance = getgenv4
            instance = instance()
            remote = table
            remote = remote.clear
            num = arg2
            num = num.allowedCancelAnimPetsC
            remote(num)
            remote = ipairs
            num = instance.PetsData
            num = num.EquippedPets
            if not num then
                num = {}
            end
            local v27
            remote, num, v27 = remote(num)
            for _, v in remote, num, v27 do
                callback10 = arg2
                callback10 = callback10.allowedCancelAnimPetsC
                callback10[v] = true
            end
            remote = v11
            if remote then
                return
            end
            remote = game
            num = remote
            remote = remote.GetService
            remote = remote(num, "ReplicatedStorage")
            remote = remote.GameEvents
            remote = remote.PetCooldownsUpdated
            remote = remote.OnClientEvent
            num = remote
            remote = remote.Connect
            remote = remote(num, function(arg12, arg13)
                local v = typeof(arg13)
                do
                    local skipped = false
                    if v == "table" then
                        v = arg13[1]
                        if v then
                            v = arg13[1].Time
                            if v then
                                skipped = true
                            end
                        end
                    end
                    if not skipped then
                        v = 0
                    end
                end
                if typeof(v) == "string" then
                    if string.lower(v) == "ready" then
                        arg2.petCooldownsCancelAnimC[arg12] = 0
                    end
                elseif typeof(v) == "number" then
                    arg2.petCooldownsCancelAnimC[arg12] = v
                else
                    arg2.petCooldownsCancelAnimC[arg12] = 0
                end
            end)
            remote4 = remote
            remote = {}
            num = tonumber
            num = num(v21.CurrentValue)
            local num3 = 0
            while num3 < 5 do
                v2 = v20
                v2 = v2.CurrentOption
                remote = v2 or remote
                if not v2 then
                    v2 = {}
                    remote = v2
                end
                v2 = tonumber
                v2 = v2(v21.CurrentValue)
                num = v2
                if num and num < 0.2 then
                    num = 0.2
                end
                v2 = #remote
                if 0 < v2 then
                    if not num then
                        v2 = callback
                        callback10 = ""
                        v2("Invalid delay/cd input C", callback10, 3)
                        return
                    end
                    break
                end
                v2 = task
                v2 = v2.wait
                v2(0.5)
                num3 = num3 + 0.5
            end
            v2 = #remote
            if v2 == 0 then
                v2 = callback
                callback10 = ""
                v2("Missing setup C, please select pets", callback10, 3)
                return
            end
            function v2(arg12)
                local v, v29, v30 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                for _, tool in v, v29, v30 do
                    if tool:GetAttribute("PET_UUID") == arg12 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                    end
                end
            end
            callback10 = CFrame
            callback10 = callback10.new
            callback10 = callback10(callback4():PointToWorldSpace(Vector3.new(8, 0, -50)))
            local v28 = task.spawn(function()
                local tbl32 = {}
                callback("CA C Delay: " .. num, "", 2)
                while true do
                    if not tbl8 then
                        break
                    end
                    if not arg9.isSafeToPickPlace then
                        table.clear(arg2.pendingCancelAtC)
                        task.wait(0.2)
                    else
                        local currentOption = v20.CurrentOption
                        if not currentOption then
                            currentOption = {}
                        end
                        remote = currentOption
                        local v29 = tbl9
                        local v30, v31, v32 = ipairs(remote)
                        for _, v in v30, v31, v32 do
                            if not arg9.isSafeToPickPlace then
                                table.clear(arg2.pendingCancelAtC)
                            end
                            if not tbl8 then
                                break
                            end
                            local v33 = v:match("^[^|]+|%s*(.+)$")
                            if not v33 then
                                v33 = ""
                            end
                            local v34 = v33:match("^%s*(.-)%s*$")
                            if v34 ~= "" then
                                local v35 = arg2.petCooldownsCancelAnimC[v34]
                                local isMatch = arg2.allowedCancelAnimPetsC[v34] == true
                                local v36 = os.clock()
                                if not isMatch then
                                    if arg2.pendingCancelAtC[v34] then
                                        arg2.pendingCancelAtC[v34].expire = v36 + 1
                                    end
                                end
                                local v37 = tbl32[v34]
                                if v37 and v36 >= v37 then
                                    tbl32[v34] = nil
                                    v37 = nil
                                end
                                if v37 then
                                elseif isMatch and v35 then
                                    if v35 <= 0 or v35 == math.huge then
                                        if not arg2.pendingCancelAtC[v34] then
                                            arg2.pendingCancelAtC[v34] = {t = v36 + num, expire = v36 + num + 1, gen = v29}
                                        end
                                    end
                                end
                                local v38 = arg2.pendingCancelAtC[v34]
                                if v38 then
                                    if v38.expire then
                                        if v36 > v38.expire then
                                            arg2.pendingCancelAtC[v34] = nil
                                        end
                                    elseif v38.t then
                                        if v36 >= v38.t then
                                            if arg9.isSafeToPickPlace then
                                                task.wait()
                                                local v39 = os.clock()
                                                local isMatch2 = arg2.pendingCancelAtC[v34] ~= nil
                                                local expire = v38.expire
                                                local jump = false
                                                if not (v39 > expire) then
                                                    expire = arg2.pendingCancelAtC[v34]
                                                    if expire == v38 then
                                                        jump = true
                                                    end
                                                end
                                                if not jump then
                                                    expire = arg2.pendingCancelAtC[v34]
                                                end
                                                if not jump and expire == v38 then
                                                    arg2.pendingCancelAtC[v34] = nil
                                                elseif jump then
                                                    if isMatch2 then
                                                        tbl32[v34] = v39 + 1
                                                        game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("UnequipPet", v34)
                                                        task.wait()
                                                        if arg9.isSafeToPickPlace then
                                                            local v40 = os.clock()
                                                            local isMatch3 = arg2.pendingCancelAtC[v34] ~= nil
                                                            if not arg9.isSafeToPickPlace then
                                                                table.clear(arg2.pendingCancelAtC)
                                                            end
                                                            if isMatch3 then
                                                                if arg2.pendingCancelAtC[v34] == v38 then
                                                                    if arg9.isSafeToPickPlace then
                                                                        v2(v34)
                                                                        game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("EquipPet", v34, callback10)
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if arg2.pendingCancelAtC[v34] == v38 then
                                                            arg2.pendingCancelAtC[v34] = nil
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(0.1)
                end
                v11 = nil
            end)
            v11 = v28
        else
            getgenv4 = tbl9
            getgenv4 = getgenv4 + 1
            tbl9 = getgenv4
            getgenv4 = remote4
            if getgenv4 then
                getgenv4 = remote4
                instance = getgenv4
                getgenv4 = getgenv4.Disconnect
                getgenv4(instance)
                getgenv4 = nil
                remote4 = getgenv4
            end
            getgenv4 = arg2
            instance = {}
            getgenv4.petCooldownsCancelAnimC = instance
            tbl8 = false
            getgenv4 = nil
            v11 = getgenv4
        end
    end
    local v22 = createToggle3(tab, tbl18)
    local createDivider3 = tab.CreateDivider
    createDivider3(tab)
    local createSection4 = tab.CreateSection
    createSection4(tab, "Auto Pet Boost")
    local createParagraph4 = tab.CreateParagraph
    local tbl21 = {Title = "Pet/s to boost:", Content = "None"}
    local v41 = createParagraph4(tab, tbl21)
    local list = {}
    local createDropdown7 = tab.CreateDropdown
    local tbl28 = {Name = "Select Pet/s"}
    tbl11 = {}
    tbl28.Options = tbl11
    tbl11 = {}
    tbl28.CurrentOption = tbl11
    tbl28.MultipleOptions = true
    tbl28.Flag = "selectPetsForPetBoost"
    function tbl11(list3)
        table.clear(list)
        local v2, v27, v28 = ipairs(list3)
        for _, v in v2, v27, v28 do
            local v29 = v:match("^[^|]+|%s*(.+)$")
            if not v29 then
                v29 = ""
            end
            local v30 = v29:match("^%s*(.-)%s*$")
            if v30 ~= "" then
                table.insert(list, v30)
            end
        end
        local v16 = table.concat(list3, ", ")
        if v16 == "" then
            v16 = "None"
        end
        v41:Set({Title = "Pet/s to boost:", Content = v16})
    end
    tbl28.Callback = tbl11
    local v42 = createDropdown7(tab, tbl28)
    local createButton7 = tab.CreateButton
    tbl11 = {}
    tbl11.Name = "Refresh list"
    function tbl12()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v42:Refresh(list3)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    tbl11.Callback = tbl12
    createButton7(tab, tbl11)
    local createButton8 = tab.CreateButton
    tbl11 = {}
    tbl11.Name = "Clear Selected"
    function tbl12()
        v42:Set({})
        v41:Set({Title = "Pet/s to boost:", Content = "None"})
    end
    tbl11.Callback = tbl12
    createButton8(tab, tbl11)
    local list2 = {}
    tbl11 = tab
    local createDropdown = tab.CreateDropdown
    tbl12 = {}
    tbl12.Name = "Select Toy/s"
    local tbl24 = {
        [1] = "Small Pet Toy",
        [2] = "Medium Pet Toy",
        [3] = "Large Pet Toy",
    }
    tbl12.Options = tbl24
    local tbl25 = {}
    tbl12.CurrentOption = tbl25
    tbl12.MultipleOptions = true
    tbl12.Flag = "selectToysForPetBoost"
    tbl12.Callback = function(arg11)
        table.clear(list2)
        local v2, v16, v27 = ipairs(arg11)
        for _, v in v2, v16, v27 do
            table.insert(list2, v)
        end
    end
    local v23 = createDropdown(tbl11, tbl12)
    tbl11 = false
    tbl12 = nil
    local createToggle4 = tab.CreateToggle
    local tbl26 = {
        Name = "Auto Boost",
        CurrentValue = false,
        Flag = "autoBoost",
    }
    tbl26.Callback = function(arg11)
        tbl11 = arg11
        if tbl11 then
            if tbl12 then
                return
            end
            local now = tick()
            while true do
                if getgenv().ConfigLoaded then
                    break
                end
                if 10 <= tick() - now then
                    callback("UI failed to load, please rejoin", "", 5)
                    return
                end
                task.wait(0.5)
            end
            task.wait(1)
            callback("Auto pet boost running", "", 3)
            local v16 = task.spawn(function()
                local function fn(arg12, arg13)
                    local tbl32 = {
                        ["Small Pet Toy"] = 0.1,
                        ["Medium Pet Toy"] = 0.2,
                        ["Large Pet Toy"] = 0.3,
                    }
                    local fn2 = function()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        local data = module:GetData()
                        return data
                    end
                    local v27, v28, v29 = pairs(fn2().PetsData.PetInventory.Data)
                    for k, v in v27, v28, v29 do
                        if tostring(k) == tostring(arg13) then
                            if v.PetData then
                                if v.PetData.Boosts then
                                    local v30, v31, v32 = ipairs(v.PetData.Boosts)
                                    for _, v2 in v30, v31, v32 do
                                        local boostType = v2.BoostType
                                        local boostAmount = v2.BoostAmount
                                        local time2 = v2.Time
                                        if boostType == "PASSIVE_BOOST" then
                                            if tbl32[arg12] == boostAmount then
                                                return time2
                                            end
                                        end
                                    end
                                    return 0
                                end
                            else
                                return 0
                            end
                        end
                    end
                end
                while true do
                    if not tbl11 then
                        break
                    end
                    if 0 < #list then
                        if 0 < #list2 then
                            local v29, v30, v31 = ipairs(list)
                            for _, v in v29, v30, v31 do
                                local v32, v33, v34 = ipairs(list2)
                                for _, v2 in v32, v33, v34 do
                                    if not tbl11 then
                                        break
                                    end
                                    local v35 = v
                                    local v36 = v2
                                    if fn(v36, v35) <= 0 then
                                        if callback2(v36) then
                                            task.wait(0.1)
                                            game:GetService("ReplicatedStorage").GameEvents.PetBoostService:FireServer("ApplyBoost", v35)
                                            task.wait(0.01)
                                            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                                        end
                                    end
                                    task.wait(0.1)
                                end
                                if not tbl11 then
                                    break
                                end
                            end
                        end
                    else
                        task.wait(1)
                    end
                    task.wait(2)
                end
                tbl12 = nil
            end)
            tbl12 = v16
        else
            tbl11 = false
            if tbl12 then
                tbl12 = nil
            end
        end
    end
    createToggle4(tab, tbl26)
    local createDivider4 = tab.CreateDivider
    createDivider4(tab)
    local createSection5 = tab.CreateSection
    createSection5(tab, "Auto Pet Boost 2")
    local createParagraph5 = tab.CreateParagraph
    local tbl33 = {Title = "Pet/s to boost:", Content = "None"}
    local v43 = createParagraph5(tab, tbl33)
    local list5 = {}
    local createDropdown8 = tab.CreateDropdown
    local tbl29 = {Name = "Select Pet/s"}
    tbl14 = {}
    tbl29.Options = tbl14
    tbl14 = {}
    tbl29.CurrentOption = tbl14
    tbl29.MultipleOptions = true
    tbl29.Flag = "selectPetsForPetBoost2"
    function tbl14(list3)
        table.clear(list5)
        local v2, v27, v28 = ipairs(list3)
        for _, v in v2, v27, v28 do
            local v29 = v:match("^[^|]+|%s*(.+)$")
            if not v29 then
                v29 = ""
            end
            local v30 = v29:match("^%s*(.-)%s*$")
            if v30 ~= "" then
                table.insert(list5, v30)
            end
        end
        local v16 = table.concat(list3, ", ")
        if v16 == "" then
            v16 = "None"
        end
        v43:Set({Title = "Pet/s to boost:", Content = v16})
    end
    tbl29.Callback = tbl14
    local v44 = createDropdown8(tab, tbl29)
    local createButton9 = tab.CreateButton
    tbl14 = {}
    tbl14.Name = "Refresh list"
    function tbl15()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v44:Refresh(list3)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    tbl14.Callback = tbl15
    createButton9(tab, tbl14)
    local createButton10 = tab.CreateButton
    tbl14 = {}
    tbl14.Name = "Clear Selected"
    function tbl15()
        v44:Set({})
        v43:Set({Title = "Pet/s to boost:", Content = "None"})
    end
    tbl14.Callback = tbl15
    createButton10(tab, tbl14)
    local list6 = {}
    tbl14 = tab
    local createDropdown2 = tab.CreateDropdown
    tbl15 = {}
    tbl15.Name = "Select Toy/s"
    local tbl34 = {
        [1] = "Small Pet Toy",
        [2] = "Medium Pet Toy",
        [3] = "Large Pet Toy",
    }
    tbl15.Options = tbl34
    local tbl35 = {}
    tbl15.CurrentOption = tbl35
    tbl15.MultipleOptions = true
    tbl15.Flag = "selectToysForPetBoost2"
    tbl15.Callback = function(arg11)
        table.clear(list6)
        local v2, v16, v27 = ipairs(arg11)
        for _, v in v2, v16, v27 do
            table.insert(list6, v)
        end
    end
    local v24 = createDropdown2(tbl14, tbl15)
    tbl14 = false
    tbl15 = nil
    local createToggle5 = tab.CreateToggle
    local tbl36 = {
        Name = "Auto Boost 2",
        CurrentValue = false,
        Flag = "autoBoost2",
    }
    tbl36.Callback = function(arg11)
        tbl14 = arg11
        if tbl14 then
            if tbl15 then
                return
            end
            local now = tick()
            while true do
                if getgenv().ConfigLoaded then
                    break
                end
                if 10 <= tick() - now then
                    callback("UI failed to load, please rejoin", "", 5)
                    return
                end
                task.wait(0.5)
            end
            task.wait(1)
            callback("Auto pet boost 2 running", "", 3)
            local v16 = task.spawn(function()
                local function fn(arg12, arg13)
                    local tbl32 = {
                        ["Small Pet Toy"] = 0.1,
                        ["Medium Pet Toy"] = 0.2,
                        ["Large Pet Toy"] = 0.3,
                    }
                    local fn2 = function()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        local data = module:GetData()
                        return data
                    end
                    local v27, v28, v29 = pairs(fn2().PetsData.PetInventory.Data)
                    for k, v in v27, v28, v29 do
                        if tostring(k) == tostring(arg13) then
                            if v.PetData then
                                if v.PetData.Boosts then
                                    local v30, v31, v32 = ipairs(v.PetData.Boosts)
                                    for _, v2 in v30, v31, v32 do
                                        local boostType = v2.BoostType
                                        local boostAmount = v2.BoostAmount
                                        local time2 = v2.Time
                                        if boostType == "PASSIVE_BOOST" then
                                            if tbl32[arg12] == boostAmount then
                                                return time2
                                            end
                                        end
                                    end
                                    return 0
                                end
                            else
                                return 0
                            end
                        end
                    end
                end
                while true do
                    if not tbl14 then
                        break
                    end
                    if 0 < #list5 then
                        if 0 < #list6 then
                            local v29, v30, v31 = ipairs(list5)
                            for _, v in v29, v30, v31 do
                                local v32, v33, v34 = ipairs(list6)
                                for _, v2 in v32, v33, v34 do
                                    if not tbl14 then
                                        break
                                    end
                                    local v35 = v
                                    local v36 = v2
                                    if fn(v36, v35) <= 0 then
                                        if callback2(v36) then
                                            task.wait(0.1)
                                            game:GetService("ReplicatedStorage").GameEvents.PetBoostService:FireServer("ApplyBoost", v35)
                                            task.wait(0.01)
                                            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                                        end
                                    end
                                    task.wait(0.1)
                                end
                                if not tbl14 then
                                    break
                                end
                            end
                        end
                    else
                        task.wait(1)
                    end
                    task.wait(2)
                end
                tbl15 = nil
            end)
            tbl15 = v16
        else
            tbl14 = false
            if tbl15 then
                tbl15 = nil
            end
        end
    end
    createToggle5(tab, tbl36)
    local tab14 = tab
    local createDivider5 = tab.CreateDivider
    createDivider5(tab14)
    local tab15 = tab
    local createSection6 = tab.CreateSection
    createSection6(tab15, "Auto Feed")
    local tab16 = tab
    local createParagraph6 = tab.CreateParagraph
    local tbl37 = {Title = "Pet/s to feed:", Content = "None"}
    local v45 = createParagraph6(tab16, tbl37)
    local tab17 = tab
    local createDropdown9 = tab.CreateDropdown
    local tbl38 = {Name = "Select Pet/s"}
    tbl17 = {}
    tbl38.Options = tbl17
    tbl17 = {}
    tbl38.CurrentOption = tbl17
    tbl38.MultipleOptions = true
    tbl38.Flag = "selectPetsForFeed"
    function tbl17(list3)
        local v = table.concat(list3, ", ")
        if v == "" then
            v = "None"
        end
        v45:Set({Title = "Pet/s to feed:", Content = v})
    end
    tbl38.Callback = tbl17
    local v46 = createDropdown9(tab17, tbl38)
    local tab18 = tab
    local createButton11 = tab.CreateButton
    tbl17 = {}
    tbl17.Name = "Refresh list"
    tbl17.Callback = function()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v46:Refresh(list3)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    createButton11(tab18, tbl17)
    local tab19 = tab
    local createButton12 = tab.CreateButton
    tbl17 = {}
    tbl17.Name = "Clear Selected"
    tbl17.Callback = function()
        v46:Set({})
        v45:Set({Title = "Pet/s to feed:", Content = "None"})
    end
    createButton12(tab19, tbl17)
    local tab20 = tab
    local createInput5 = tab.CreateInput
    tbl17 = {}
    tbl17.Name = "Auto feed when Hunger % is:"
    tbl17.CurrentValue = "25"
    tbl17.PlaceholderText = "number"
    tbl17.RemoveTextAfterFocusLost = false
    tbl17.Flag = "autoFeedPercentage"
    tbl17.Callback = function(arg11) end
    local v47 = createInput5(tab20, tbl17)
    tbl17 = tab
    local createInput6 = tab.CreateInput
    local tbl39 = {
        Name = "Auto feed until % is:",
        CurrentValue = "100",
        PlaceholderText = "number",
        RemoveTextAfterFocusLost = false,
        Flag = "autoFeedUntilPercentage",
    }
    function tab2(arg11)
    end
    tbl39.Callback = tab2
    local v48 = createInput6(tbl17, tbl39)
    tbl17 = nil
    tab2 = tab
    local createDropdown10 = tab.CreateDropdown
    callback6 = {}
    callback6.Name = "Select Fruit"
    callback6.Options = arg8
    tbl20 = {}
    callback6.CurrentOption = tbl20
    callback6.MultipleOptions = true
    callback6.Flag = "selectedFruit_autoFeed"
    function tbl20(arg11)
        tbl17 = arg11
    end
    callback6.Callback = tbl20
    local v49 = createDropdown10(tab2, callback6)
    tab2 = nil
    tbl20 = tab
    callback6 = tab.CreateInput
    local tbl40 = {
        Name = "Search fruit",
        PlaceholderText = "fruit",
        RemoveTextAfterFocusLost = false,
    }
    tbl40.Callback = function(arg11)
        if tab2 then
            task.cancel(tab2)
        end
        local v2 = task.delay(0.5, function()
            local list3 = {}
            local text = string.lower(arg11)
            if text == "" then
                list3 = arg8
            else
                local v16, v27, v28 = ipairs(arg8)
                for _, v in v16, v27, v28 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list3, v)
                    end
                end
            end
            v49:Refresh(list3)
            v49:Set(tbl17)
        end)
        tab2 = v2
    end
    callback6(tbl20, tbl40)
    tbl20 = tab
    callback6 = tab.CreateButton
    local tbl41 = {Name = "Clear fruit"}
    tbl41.Callback = function()
        v49:Set({})
    end
    callback6(tbl20, tbl41)
    callback6 = false
    tbl20 = nil
    local tab21 = tab
    local createToggle6 = tab.CreateToggle
    local tbl30 = {
        Name = "Auto Feed",
        CurrentValue = false,
        Flag = "autoFeed",
    }
    function tbl22(arg11)
        local callback11, str13, type2
        callback6 = arg11
        callback11 = callback6
        if callback11 then
            callback11 = tbl20
            if callback11 then
                return
            end
            callback11 = callback
            callback11("Auto pet feed running", "", 3)
            callback11 = game
            str13 = callback11
            callback11 = callback11.GetService
            callback11 = callback11(str13, "ReplicatedStorage")
            function str13()
                local module = require(callback11.Modules.DataService)
                return module:GetData()
            end
            local success, result = pcall(function()
                return require(callback11.Data.PetRegistry.PetList)
            end)
            do
                local skipped = false
                if success then
                    type2 = type
                    type2 = type2(result)
                    if type2 == "table" then
                        skipped = true
                    end
                end
                if not skipped then
                    type2 = warn
                    type2("AutoFeed: failed to load PetRegistry")
                    return
                end
            end
            type2 = {}
            local v27, v29, v30 = pairs(result)
            for k, v in v27, v29, v30 do
                if type(v) == "table" then
                    if v.DefaultHunger then
                        type2[k] = v.DefaultHunger
                    end
                end
            end
            local v28 = task.spawn(function()
                local function fn(arg12)
                    local v31 = str13()
                    if not v31 then
                        return nil
                    end
                    local v32 = v31 or v16
                    if v31 then
                        v32 = v31.PetsData
                        if v32 then
                            v32 = v31.PetsData.PetInventory
                            if v32 then
                                v32 = v31.PetsData.PetInventory.Data
                            end
                        end
                    end
                    if not v32 then
                        return nil
                    end
                    local v33, v34, v35 = pairs(v32)
                    for k, v in v33, v34, v35 do
                        if tostring(k) == tostring(arg12) then
                            local petData = v.PetData
                            if not petData or not v.PetData.Hunger or not v.PetType then
                                return nil
                            end
                            local v37 = type2[v.PetType]
                            if not v37 then
                                return nil
                            end
                            return v.PetData.Hunger / v37 * 100
                        end
                    end
                    return nil
                end
                local function fn2(arg12, list3)
                    if not arg12 or not arg12.InventoryData then
                        return nil
                    end
                    local v16, v31, v32 = pairs(arg12.InventoryData)
                    for k, v in v16, v31, v32 do
                        if v.ItemType == "Holdable" then
                            local itemData = v.ItemData
                            if itemData then
                                if not itemData.IsFavorite then
                                    if table.find(list3, itemData.ItemName) then
                                        return k
                                    end
                                end
                            end
                        end
                    end
                    return nil
                end
                while true do
                    if not callback6 then
                        break
                    end
                    local v16 = v46
                    do
                        local skipped = false
                        if v16 then
                            v16 = v46.CurrentOption
                            if v16 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v16 = {}
                        end
                    end
                    local v31 = v49
                    do
                        local skipped = false
                        if v31 then
                            v31 = v49.CurrentOption
                            if v31 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v31 = {}
                        end
                    end
                    local currentValue = v47.CurrentValue
                    if not currentValue then
                        currentValue = ""
                    end
                    local num = tonumber(currentValue:match("%d+"))
                    local currentValue2 = v48.CurrentValue
                    if not currentValue2 then
                        currentValue2 = ""
                    end
                    local num2 = tonumber(currentValue2:match("%d+"))
                    if not num2 then
                        num2 = 100
                    end
                    if 100 <= num2 then
                        num2 = 99
                    end
                    if num and 0 < num and num < 100 then
                        if 0 < #v16 then
                            if 0 < #v31 then
                                local v32 = str13()
                                if v32 then
                                    local v33, v34, v35 = ipairs(v16)
                                    for _, v in v33, v34, v35 do
                                        if not callback6 then
                                            break
                                        end
                                        local v36 = v:match("^[^|]+|%s*(.+)$")
                                        if not v36 then
                                            v36 = ""
                                        end
                                        local v37 = v36:match("^%s*(.-)%s*$")
                                        if v37 ~= "" then
                                            local v38 = fn(v37)
                                            if v38 and num >= v38 then
                                                while num2 > v38 do
                                                    if not callback6 then
                                                        break
                                                    end
                                                    local v39 = fn2(v32, v31)
                                                    if v39 then
                                                        callback5(v39)
                                                        task.wait()
                                                        callback11.GameEvents.ActivePetService:FireServer("Feed", v37)
                                                        task.wait(0.2)
                                                    else
                                                        break
                                                    end
                                                    v38 = fn(v37)
                                                end
                                            end
                                        end
                                    end
                                else
                                    task.wait(1)
                                end
                            end
                        end
                    else
                        task.wait(1)
                    end
                    task.wait(2)
                end
                tbl20 = nil
            end)
            tbl20 = v28
        else
            callback6 = false
            callback11 = nil
            tbl20 = callback11
        end
    end
    tbl30.Callback = tbl22
    createToggle6(tab21, tbl30)
    local tab22 = tab
    local createDivider6 = tab.CreateDivider
    createDivider6(tab22)
    local tab23 = tab
    local createSection7 = tab.CreateSection
    createSection7(tab23, "Auto Sprinkler")
    local tab24 = tab
    local createParagraph7 = tab.CreateParagraph
    local v50 = createParagraph7(tab24, {Title = "Sprinklers", Content = "None"})
    local createDropdown11 = tab.CreateDropdown
    tbl22 = {}
    tbl22.Name = "Select Sprinkler/s"
    tbl23 = {}
    tbl23[1] = "Basic Sprinkler"
    tbl23[2] = "Advanced Sprinkler"
    tbl23[3] = "Godly Sprinkler"
    tbl23[4] = "Master Sprinkler"
    tbl23[5] = "Grandmaster Sprinkler"
    tbl23[6] = "Flower Froster Sprinkler"
    tbl23[7] = "Chocolate Sprinkler"
    tbl23[8] = "Haunted Sprinkler"
    tbl22.Options = tbl23
    tbl23 = {}
    tbl22.CurrentOption = tbl23
    tbl22.MultipleOptions = true
    tbl22.Flag = "selectSprinklerList"
    function tbl23(list3)
        if #list3 == 0 then
            v50:Set({Title = "Sprinklers", Content = "None"})
        else
            v50:Set({Title = "Sprinklers", Content = table.concat(list3, ", ")})
        end
    end
    tbl22.Callback = tbl23
    local v51 = createDropdown11(tab, tbl22)
    tbl22 = tab
    local createDropdown3 = tab.CreateDropdown
    tbl23 = {}
    tbl23.Name = "Target Location"
    str8 = {}
    str8[1] = "Middle"
    tbl23.Options = str8
    str8 = {}
    str8[1] = "Middle"
    tbl23.CurrentOption = str8
    tbl23.MultipleOptions = false
    tbl23.Flag = "autoSprinklerLocation"
    function str8(arg11)
    end
    tbl23.Callback = str8
    local v25 = createDropdown3(tbl22, tbl23)
    tbl22 = false
    tbl23 = nil
    tab3 = tab
    str8 = tab.CreateToggle
    instance2 = {}
    instance2.Name = "Auto Sprinkler"
    instance2.CurrentValue = false
    instance2.Flag = "autoSprinkler"
    function tab4(arg11)
        local getgenv4, callback12
        tbl22 = arg11
        if tbl22 then
            if tbl23 then
                return
            end
            local now = tick()
            while true do
                getgenv4 = getgenv
                getgenv4 = getgenv4()
                getgenv4 = getgenv4.ConfigLoaded
                if getgenv4 then
                    break
                end
                getgenv4 = tick
                getgenv4 = getgenv4()
                getgenv4 = getgenv4 - now
                if 10 <= getgenv4 then
                    getgenv4 = callback
                    callback12 = "Auto Sprinkler failed to load, please rejoin"
                    getgenv4(callback12, "", 5)
                    break
                end
                getgenv4 = task
                getgenv4 = getgenv4.wait
                callback12 = 0.5
                getgenv4(callback12)
            end
            getgenv4 = task
            getgenv4 = getgenv4.wait
            getgenv4(1)
            getgenv4 = {}
            getgenv4["Basic Sprinkler"] = 300
            getgenv4["Advanced Sprinkler"] = 300
            getgenv4["Godly Sprinkler"] = 300
            getgenv4["Master Sprinkler"] = 600
            getgenv4["Grandmaster Sprinkler"] = 600
            getgenv4["Flower Froster Sprinkler"] = 150
            getgenv4["Chocolate Sprinkler"] = 60
            getgenv4["Haunted Sprinkler"] = 60
            callback12 = callback
            callback12("Auto sprinkler running", "", 3)
            callback12 = {}
            local v2 = task.spawn(function()
                while true do
                    if not tbl22 then
                        break
                    end
                    local v16 = v51
                    do
                        local skipped = false
                        if v16 then
                            v16 = v51.CurrentOption
                            if v16 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v16 = {}
                        end
                    end
                    if v16 then
                        if 0 < #v16 then
                            if v16[1] ~= "None" then
                                local v28, v30, v32 = ipairs(v16)
                                for _, v in v28, v30, v32 do
                                    if tbl22 then
                                        if not callback12[v] then
                                            local v33 = callback12
                                            local v34 = task.spawn(function()
                                                local v35 = getgenv4[v]
                                                if not v35 then
                                                    v35 = 300
                                                end
                                                while true do
                                                    if not tbl22 then
                                                        break
                                                    end
                                                    local v36 = callback4()
                                                    local vector3 = Vector3.new(8, 0, -50)
                                                    local v37 = v36:PointToWorldSpace(vector3)
                                                    local cFrame = CFrame.new(v37)
                                                    callback2(v)
                                                    task.wait(0.1)
                                                    game:GetService("ReplicatedStorage").GameEvents.SprinklerService:FireServer("Create", cFrame)
                                                    task.wait(v35)
                                                end
                                                callback12[v] = nil
                                            end)
                                            v33[v] = v34
                                            task.wait(0.5)
                                        end
                                    end
                                end
                            end
                        end
                    else
                        task.wait(1)
                    end
                    task.wait(1)
                end
                local v27, v29, v31 = pairs(callback12)
                for k, v in v27, v29, v31 do
                    callback12[k] = nil
                end
                tbl23 = nil
            end)
            tbl23 = v2
        else
            tbl22 = false
            tbl23 = nil
        end
    end
    instance2.Callback = tab4
    str8(tab3, instance2)
    tab3 = tab
    str8 = tab.CreateDivider
    str8(tab3)
    str8 = false
    tab3 = nil
    tab4 = tab
    instance2 = tab.CreateToggle
    callback7 = {}
    callback7.Name = "Auto Shovel Sprinklers"
    callback7.CurrentValue = false
    callback7.Flag = "autoShovelSprinklers"
    function str12(arg11)
        str8 = arg11
        local now = tick()
        while true do
            if getgenv().ConfigLoaded then
                break
            end
            if 10 <= tick() - now then
                callback("Auto shovel sprinklers failed, please rejoin", "", 5)
                break
            end
            task.wait(0.5)
        end
        if str8 then
            callback("Auto shovel sprinklers delay", "10 seconds", 5)
            task.wait(10)
            tbl22 = false
        end
        if str8 then
            if tab3 then
                return
            end
            local v = task.spawn(function()
                myFarm = callback3()
                while true do
                    if not str8 then
                        break
                    end
                    if myFarm then
                        local important = myFarm:WaitForChild("Important", 3)
                        if important then
                            local objectsPhysical = important:FindFirstChild("Objects_Physical")
                            if objectsPhysical then
                                local v2, v16, v27 = ipairs(objectsPhysical:GetChildren())
                                for _, instance in v2, v16, v27 do
                                    if string.find(instance.Name, "Sprinkler") then
                                        fn3("Shovel [Destroy Plants]")
                                        task.wait(0.1)
                                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("DeleteObject", 5):FireServer(instance)
                                        task.wait(0.15)
                                    end
                                end
                            else
                                task.wait(0.5)
                            end
                        else
                            task.wait(0.5)
                        end
                    end
                    task.wait(1)
                end
                tab3 = nil
            end)
            tab3 = v
        else
            str8 = false
            if tab3 then
                tab3 = nil
            end
        end
    end
    callback7.Callback = str12
    instance2(tab4, callback7)
    tab4 = tab
    instance2 = tab.CreateDivider
    instance2(tab4)
    tab4 = tab
    instance2 = tab.CreateSection
    instance2(tab4, "9 Pets Hatching team")
    tab4 = tab
    instance2 = tab.CreateParagraph
    callback7 = {}
    callback7.Title = "Core:"
    callback7.Content = "None"
    instance2 = instance2(tab4, callback7)
    callback7 = tab
    tab4 = tab.CreateDropdown
    str12 = {}
    str12.Name = "Core Pet/s (7 Mimics)"
    str12.Options = {}
    str12.CurrentOption = {}
    str12.MultipleOptions = true
    str12.Flag = "selectPetsForPetCore"
    str12.Callback = function(list3)
        tbl.mimicsListFor9Pets = list3
        local v = table.concat(list3, ", ")
        if v == "" then
            v = "None"
        end
        instance2:Set({Title = "Mimics:", Content = v})
    end
    tab4 = tab4(callback7, str12)
    str12 = tab
    callback7 = tab.CreateDropdown
    callback7 = callback7(str12, {
        Name = "Off-field support (1 Spider)",
        Options = {},
        CurrentOption = {},
        MultipleOptions = false,
        Flag = "selectPetsForOffSupport",
        Callback = function(value)
            tbl.spiderFor9Pets = value[1]
        end,
    })
    str12 = tab.CreateDropdown
    local tbl31 = {Name = "Egg time reducer (1 Eagle)"}
    local tbl42 = {}
    tbl31.Options = tbl42
    local tbl43 = {}
    tbl31.CurrentOption = tbl43
    tbl31.MultipleOptions = false
    tbl31.Flag = "selectPetsForEggReducer"
    tbl31.Callback = function(arg11)
        tbl.eagleFor9Pets = arg11[1]
    end
    str12 = str12(tab, tbl31)
    local tbl44 = {
        Name = "Delay to stay in Spider",
        CurrentValue = "30",
        PlaceholderText = "seconds",
        RemoveTextAfterFocusLost = false,
        Flag = "delayToStayInSpider",
    }
    tbl44.Callback = function(arg11)
        local num = tonumber(arg11)
        if not num then
            num = 25
        end
        tbl.delayToStayInSpider = num
    end
    local input = tab:CreateInput(tbl44)
    local tab25 = tab
    local createInput = tab.CreateInput
    local tbl45 = {
        Name = "Delay to stay in Eagle",
        CurrentValue = "30",
        PlaceholderText = "seconds",
        RemoveTextAfterFocusLost = false,
        Flag = "delayToStayInEagles",
    }
    tbl45.Callback = function(arg11)
        local num = tonumber(arg11)
        if not num then
            num = 30
        end
        tbl.delayToStayInEagle = num
    end
    local v26 = createInput(tab25, tbl45)
    local tab26 = tab
    local createButton13 = tab.CreateButton
    local tbl46 = {Name = "Refresh list"}
    function getgenv2()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v30 = fn4()
            if not v30.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v30.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list4 = {}
            local v31, v32, v33 = ipairs(equippedPets)
            for _, v in v31, v32, v33 do
                table.insert(list4, v)
            end
            return list4
        end
        local function fn2(arg11)
            local v30 = fn4()
            if v30.PetsData.PetInventory.Data then
                local v31, v32, v33 = pairs(v30.PetsData.PetInventory.Data)
                for k, v in v31, v32, v33 do
                    if k == arg11 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list3 = {}
        local v27, v28, v29 = ipairs(v16)
        for _, v in v27, v28, v29 do
            table.insert(list3, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                tab4:Refresh(list3)
                callback7:Refresh(list3)
                str12:Refresh(list3)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    tbl46.Callback = getgenv2
    createButton13(tab26, tbl46)
    local tab27 = tab
    local createButton14 = tab.CreateButton
    local tbl47 = {Name = "Clear list"}
    function getgenv2()
        tab4:Set({"None"})
        callback7:Set({"None"})
        str12:Set({"None"})
        instance2:Set({Title = "Mimics:", Content = "None"})
    end
    tbl47.Callback = getgenv2
    createButton14(tab27, tbl47)
    local tab28 = tab
    local createDivider7 = tab.CreateDivider
    createDivider7(tab28)
    local tab29 = tab
    local createSection8 = tab.CreateSection
    createSection8(tab29, "Static loadout switching (NOT FOR AUTO HATCHING)")
    local tab30 = tab
    local createDropdown12 = tab.CreateDropdown
    local tbl48 = {Name = "First loadout"}
    getgenv2 = getgenv
    getgenv2 = getgenv2()
    getgenv2 = getgenv2.preloadedCustomLoadoutNames
    if not getgenv2 then
        getgenv2 = {}
    end
    tbl48.Options = getgenv2
    getgenv2 = {}
    tbl48.CurrentOption = getgenv2
    tbl48.MultipleOptions = false
    tbl48.Flag = "firstLoadoutAutoSwitch"
    function getgenv2(arg11)
    end
    tbl48.Callback = getgenv2
    local v52 = createDropdown12(tab30, tbl48)
    local tab31 = tab
    local createInput7 = tab.CreateInput
    getgenv2 = {}
    getgenv2.Name = "First loadout duration"
    getgenv2.CurrentValue = ""
    getgenv2.PlaceholderText = "seconds"
    getgenv2.RemoveTextAfterFocusLost = false
    getgenv2.Flag = "firstLoadoutAutoSwitchDuration"
    function tbl27(arg11)
    end
    getgenv2.Callback = tbl27
    local v53 = createInput7(tab31, getgenv2)
    getgenv2 = tab
    local createDropdown13 = tab.CreateDropdown
    tbl27 = {}
    tbl27.Name = "Second loadout"
    getgenv3 = getgenv
    getgenv3 = getgenv3()
    getgenv3 = getgenv3.preloadedCustomLoadoutNames
    if not getgenv3 then
        getgenv3 = {}
    end
    tbl27.Options = getgenv3
    getgenv3 = {}
    tbl27.CurrentOption = getgenv3
    tbl27.MultipleOptions = false
    tbl27.Flag = "secondLoadoutAutoSwitch"
    function getgenv3(arg11)
    end
    tbl27.Callback = getgenv3
    local v54 = createDropdown13(getgenv2, tbl27)
    tbl27 = tab
    getgenv2 = tab.CreateInput
    getgenv3 = {}
    getgenv3.Name = "Second loadout duration"
    getgenv3.CurrentValue = ""
    getgenv3.PlaceholderText = "seconds"
    getgenv3.RemoveTextAfterFocusLost = false
    getgenv3.Flag = "secondLoadoutAutoSwitchDuration"
    getgenv3.Callback = function(arg11) end
    getgenv2 = getgenv2(tbl27, getgenv3)
    tbl27 = false
    getgenv3 = nil
    tab:CreateToggle({
        Name = "Auto Loadout Switcher",
        CurrentValue = false,
        Flag = "autoLoadoutSwitcher",
        Callback = function(value)
            local getgenv4, callback13, callback14, callback15
            tbl27 = value
            local now = tick()
            while true do
                getgenv4 = getgenv
                getgenv4 = getgenv4()
                getgenv4 = getgenv4.ConfigLoaded
                if getgenv4 then
                    break
                end
                getgenv4 = tick
                getgenv4 = getgenv4()
                getgenv4 = getgenv4 - now
                if 10 <= getgenv4 then
                    callback13 = callback
                    callback14 = "Static switcher failed, please rejoin"
                    callback15 = ""
                    callback13(callback14, callback15, 5)
                    break
                end
                callback13 = task
                callback13 = callback13.wait
                callback14 = 0.5
                callback13(callback14)
            end
            getgenv4 = task
            getgenv4 = getgenv4.wait
            getgenv4(3)
            getgenv4 = v52
            getgenv4 = getgenv4.CurrentOption
            getgenv4 = getgenv4[1]
            callback13 = v54
            callback13 = callback13.CurrentOption
            callback13 = callback13[1]
            callback14 = tbl27
            if callback14 then
                if not getgenv4 or getgenv4 == "" then
                    callback14 = callback
                    callback15 = "Missing first loadout selection"
                    callback14(callback15, "", "1")
                    callback14 = false
                    tbl27 = callback14
                    return
                end
                if not callback13 or callback13 == "" then
                    callback14 = callback
                    callback15 = "Missing second loadout selection"
                    callback14(callback15, "", "1")
                    callback14 = false
                    tbl27 = callback14
                    return
                end
                callback14 = tonumber
                callback15 = v53
                callback15 = callback15.CurrentValue
                callback14 = callback14(callback15)
                callback15 = tonumber
                callback15 = callback15(getgenv2.CurrentValue)
                if not callback14 or callback14 <= 0 then
                    callback("Invalid first loadout duration", "", "1")
                    tbl27 = false
                    return
                end
                if not callback15 or callback15 <= 0 then
                    callback("Invalid second loadout duration", "", "1")
                    tbl27 = false
                    return
                end
                if getgenv3 then
                    return
                end
                callback("Static switcher running", "", 3)
                local v2 = task.spawn(function()
                    while true do
                        if not tbl27 then
                            break
                        end
                        arg9.isSafeToPickPlace = false
                        arg2.switchToLoadout(getgenv4, callback4, callback)
                        arg9.isSafeToPickPlace = true
                        task.wait(callback14)
                        arg9.isSafeToPickPlace = false
                        arg2.switchToLoadout(callback13, callback4, callback)
                        arg9.isSafeToPickPlace = true
                        task.wait(callback15)
                    end
                    getgenv3 = nil
                end)
                getgenv3 = v2
            else
                tbl27 = false
                callback14 = nil
                getgenv3 = callback14
            end
        end,
    })
    tab:CreateDivider()
    getgenv().LoadoutsChangedEvent.Event:Connect(function()
        local preloadedCustomLoadoutNames = getgenv().preloadedCustomLoadoutNames
        if not preloadedCustomLoadoutNames then
            preloadedCustomLoadoutNames = {}
        end
        local list3 = {}
        list3[1] = unpack(preloadedCustomLoadoutNames)
        table.insert(list3, 1, "None")
        local success, result = pcall(function()
            v52:Refresh(list3)
            v54:Refresh(list3)
        end)
        if not success then
            warn("Failed to refresh dropdown:", result)
        end
    end)
    getgenv().LoadoutsChangedEvent:Fire()
end
return tbl
