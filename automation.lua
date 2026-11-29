--[[ ZeroVector Premium Report
  Services: ReplicatedStorage
  Remotes: ReplicatedStorage.GameEvents.PetsService:FireServer, ReplicatedStorage.GameEvents.PetBoostService:FireServer, callback13.GameEvents.ActivePetService:FireServer, ReplicatedStorage.GameEvents.SprinklerService:FireServer, ReplicatedStorage.GameEvents.DeleteObject:FireServer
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
tbl.init = function(arg, callback, window, arg2, arg3, callback2, arg4, callback3, callback4, arg5, arg6, arg7, arg8, callback5, arg9)
    local tbl2, tbl3, v5, remote2, v7, tbl6, tbl7, v10, remote3, v12, tbl10, tbl11, str6, tbl13, tbl15, tab2, callback6, tbl18, tbl20, tbl21, str10, tab3, getgenv2, tbl25, getgenv3
    local createTab = window.CreateTab
    local tab = createTab(window, "Automation", "bot")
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
    createSection(tab, "Cancel READY Animation (Quick Cast)")
    local createParagraph = tab.CreateParagraph
    local tbl4 = {Title = "Pickup/Place:", Content = "None"}
    local v3 = createParagraph(tab, tbl4)
    local createDropdown2 = tab.CreateDropdown
    tbl2 = {}
    tbl2.Name = "Select Pet/s"
    tbl3 = {}
    tbl2.Options = tbl3
    tbl3 = {}
    tbl2.CurrentOption = tbl3
    tbl2.MultipleOptions = true
    tbl2.Flag = "selectPetsForCancelAnim"
    function tbl3(list)
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v3:Set({Title = "Pickup/Place:", Content = v})
    end
    tbl2.Callback = tbl3
    local v4 = createDropdown2(tab, tbl2)
    tbl2 = tab
    local createButton = tab.CreateButton
    tbl3 = {}
    tbl3.Name = "Refresh list"
    tbl3.Callback = function()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v22 = fn4()
            if not v22.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v22.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list2 = {}
            local v23, v24, v25 = ipairs(equippedPets)
            for _, v in v23, v24, v25 do
                table.insert(list2, v)
            end
            return list2
        end
        local function fn2(arg10)
            local v22 = fn4()
            if v22.PetsData.PetInventory.Data then
                local v23, v24, v25 = pairs(v22.PetsData.PetInventory.Data)
                for k, v in v23, v24, v25 do
                    if k == arg10 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list = {}
        local v17, v20, v21 = ipairs(v16)
        for _, v in v17, v20, v21 do
            table.insert(list, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v4:Refresh(list)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    createButton(tbl2, tbl3)
    tbl2 = tab
    local createButton2 = tab.CreateButton
    tbl3 = {}
    tbl3.Name = "Clear Selected"
    tbl3.Callback = function()
        v4:Set({})
        v3:Set({Title = "Pickup/Place:", Content = "None"})
    end
    createButton2(tbl2, tbl3)
    tbl2 = tab
    local createInput2 = tab.CreateInput
    tbl3 = {}
    tbl3.Name = "Animation Cancel delay"
    tbl3.CurrentValue = ""
    tbl3.PlaceholderText = "seconds"
    tbl3.RemoveTextAfterFocusLost = false
    tbl3.Flag = "animationCancelDelay"
    tbl3.Callback = function(arg10) end
    local v8 = createInput2(tbl2, tbl3)
    tbl2 = nil
    tbl3 = nil
    local function fn5(arg10)
        if tbl3 then
            return
        end
        local v = task.spawn(function()
            local now = tick()
            while true do
                if getgenv().ConfigLoaded then
                    break
                end
                if 10 <= tick() - now then
                    callback("CA failed to load, please rejoin", "", 5)
                    break
                end
                task.wait(0.5)
            end
            task.wait(3)
            local v2 = os.clock()
            while true do
                if not tbl2 then
                    break
                end
                task.wait(1)
                local v16 = os.clock() - v2
                if not tbl2 then
                    break
                end
                if 300 <= v16 then
                    arg10:Set(false)
                    task.wait(2)
                    arg10:Set(true)
                    break
                end
            end
            tbl3 = nil
        end)
        tbl3 = v
    end
    v5 = nil
    remote2 = nil
    local tbl5 = {}
    v7 = nil
    local createToggle = tab.CreateToggle
    local tbl8 = {
        Name = "Cancel Animation",
        CurrentValue = false,
        Flag = "cancelAnimation",
    }
    function tbl6(arg10)
        local remote, callback7, callback8, v17, str16, callback9
        tbl2 = arg10
        remote = tbl2
        if remote then
            remote = fn5
            callback7 = v7
            remote(callback7)
            remote = v5
            if remote then
                return
            end
            remote = game
            callback7 = remote
            remote = remote.GetService
            remote = remote(callback7, "ReplicatedStorage")
            remote = remote.GameEvents
            remote = remote.PetCooldownsUpdated
            remote = remote.OnClientEvent
            callback7 = remote
            remote = remote.Connect
            remote = remote(callback7, function(arg11, arg12)
                local v = typeof(arg12)
                do
                    local skipped = false
                    if v == "table" then
                        v = arg12[1]
                        if v then
                            v = arg12[1].Time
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
                        tbl5[arg11] = 0
                    end
                elseif typeof(v) == "number" then
                    tbl5[arg11] = v
                else
                    tbl5[arg11] = 0
                end
            end)
            remote2 = remote
            remote = {}
            callback7 = tonumber
            callback7 = callback7(v8.CurrentValue)
            local num2 = 0
            while num2 < 5 do
                callback8 = v4
                callback8 = callback8.CurrentOption
                remote = callback8 or remote
                if not callback8 then
                    callback8 = {}
                    remote = callback8
                end
                callback8 = tonumber
                v17 = v8
                v17 = v17.CurrentValue
                callback8 = callback8(v17)
                callback7 = callback8
                callback8 = #remote
                if 0 < callback8 then
                    if not callback7 then
                        callback8 = callback
                        v17 = "Invalid delay/cd input"
                        str16 = ""
                        callback9 = 3
                        callback8(v17, str16, callback9)
                        return
                    end
                    break
                end
                callback8 = task
                callback8 = callback8.wait
                v17 = 0.5
                callback8(v17)
                num2 = num2 + 0.5
            end
            callback8 = #remote
            if callback8 == 0 then
                callback8 = callback
                v17 = "Missing setup, please select pets"
                str16 = ""
                callback9 = 3
                callback8(v17, str16, callback9)
                return
            end
            callback8 = require
            v17 = game
            str16 = v17
            v17 = v17.GetService
            v17 = v17(str16, "ReplicatedStorage")
            v17 = v17.Modules
            v17 = v17.DataService
            callback8 = callback8(v17)
            function v17(arg11)
                local v, v21, v22 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                for _, tool in v, v21, v22 do
                    if tool:GetAttribute("PET_UUID") == arg11 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                    end
                end
            end
            function str16(arg11, arg12)
                local v21, v22, v23 = ipairs(arg12)
                for _, v in v21, v22, v23 do
                    if v == arg11 then
                        return true
                    end
                end
                return false
            end
            callback9 = CFrame
            callback9 = callback9.new
            callback9 = callback9(callback4():PointToWorldSpace(Vector3.new(8, 0, -50)))
            local v20 = task.spawn(function()
                local tbl28 = {}
                local petsPhysical = workspace:FindFirstChild("PetsPhysical")
                while true do
                    if not tbl2 then
                        break
                    end
                    if arg9.isSafeToPickPlace == true then
                        local currentOption = v4.CurrentOption
                        if not currentOption then
                            currentOption = {}
                        end
                        remote = currentOption
                        local v21 = os.clock()
                        local v22 = callback8
                        local v23 = v22
                        local data = v22.GetData(v23)
                        do
                            local skipped = false
                            if data then
                                v23 = data.PetsData
                                if v23 then
                                    v23 = data.PetsData.EquippedPets
                                    if v23 then
                                        skipped = true
                                    end
                                end
                            end
                            if not skipped then
                                v23 = {}
                            end
                        end
                        local tbl29 = {}
                        if petsPhysical then
                            local v24, v26, v28 = ipairs(petsPhysical:GetChildren())
                            for _, v in v24, v26, v28 do
                                local uuid = v:GetAttribute("UUID")
                                if uuid then
                                    tbl29[uuid] = true
                                end
                            end
                        end
                        local v25, v27, v29 = ipairs(remote)
                        for _, v in v25, v27, v29 do
                            if not tbl2 then
                                break
                            end
                            local v24 = v:match("^[^|]+|%s*(.+)$")
                            if not v24 then
                                v24 = ""
                            end
                            local v26 = v24:match("^%s*(.-)%s*$")
                            if v26 ~= "" then
                                local v28 = tbl5[v26]
                                if not v28 then
                                    v28 = 0
                                end
                                local v30 = str16(v26, v23)
                                if not v30 then
                                    if tbl28[v26] then
                                        tbl28[v26].expire = v21 + 1
                                    end
                                end
                                if v28 == 0 and v30 then
                                    if not tbl28[v26] then
                                        tbl28[v26] = {t = v21 + callback7, expire = v21 + callback7 + 5}
                                    end
                                end
                                local v31 = tbl28[v26]
                                if v31 then
                                    if v21 > v31.expire then
                                        tbl28[v26] = nil
                                    elseif v21 >= v31.t then
                                        if arg9.isSafeToPickPlace then
                                            if not tbl29[v26] then
                                            end
                                            game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("UnequipPet", v26)
                                            v17(v26)
                                            task.wait()
                                            v17(v26)
                                            game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("EquipPet", v26, callback9)
                                            tbl28[v26] = nil
                                        end
                                    end
                                end
                            end
                        end
                    else
                        tbl28 = {}
                    end
                    task.wait(0.1)
                end
                v5 = nil
            end)
            v5 = v20
        else
            remote = remote2
            if remote then
                remote = remote2
                callback7 = remote
                remote = remote.Disconnect
                remote(callback7)
                remote = nil
                remote2 = remote
            end
            tbl2 = false
            v5 = nil
            remote = nil
            tbl3 = remote
        end
    end
    tbl8.Callback = tbl6
    local v9 = createToggle(tab, tbl8)
    v7 = v9
    local createDivider = tab.CreateDivider
    createDivider(tab)
    local createSection2 = tab.CreateSection
    createSection2(tab, "Cancel READY Animation 2 (Quick Cast)")
    local createParagraph2 = tab.CreateParagraph
    local tbl9 = {Title = "Pickup/Place:", Content = "None"}
    local v13 = createParagraph2(tab, tbl9)
    local createDropdown3 = tab.CreateDropdown
    tbl6 = {}
    tbl6.Name = "Select Pet/s V2"
    tbl7 = {}
    tbl6.Options = tbl7
    tbl7 = {}
    tbl6.CurrentOption = tbl7
    tbl6.MultipleOptions = true
    tbl6.Flag = "selectPetsForCancelAnim_v2"
    function tbl7(list)
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v13:Set({Title = "Pickup/Place:", Content = v})
    end
    tbl6.Callback = tbl7
    local v15 = createDropdown3(tab, tbl6)
    tbl6 = tab
    local createButton3 = tab.CreateButton
    tbl7 = {}
    tbl7.Name = "Refresh list"
    tbl7.Callback = function()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            return module:GetData()
        end
        local function fn()
            local v17 = fn4()
            if not v17.PetsData then
                return nil
            end
            local equippedPets = v17.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                return nil
            end
            local list2 = {}
            local v20, v21, v22 = ipairs(equippedPets)
            for _, v in v20, v21, v22 do
                table.insert(list2, v)
            end
            return list2
        end
        local function fn2(arg10)
            local v17 = fn4()
            if v17.PetsData.PetInventory.Data then
                local v20, v21, v22 = pairs(v17.PetsData.PetInventory.Data)
                for k, v in v20, v21, v22 do
                    if k == arg10 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list = {}
        if v16 then
            local v17, v20, v21 = ipairs(v16)
            for _, v in v17, v20, v21 do
                table.insert(list, fn2(v) .. " | " .. v)
            end
        end
        if v16 then
            if 0 < #v16 then
                v15:Refresh(list)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    createButton3(tbl6, tbl7)
    tbl6 = tab
    local createButton4 = tab.CreateButton
    tbl7 = {}
    tbl7.Name = "Clear Selected"
    tbl7.Callback = function()
        v15:Set({})
        v13:Set({Title = "Pickup/Place:", Content = "None"})
    end
    createButton4(tbl6, tbl7)
    tbl6 = tab
    local createInput3 = tab.CreateInput
    tbl7 = {}
    tbl7.Name = "Animation Cancel delay"
    tbl7.CurrentValue = ""
    tbl7.PlaceholderText = "seconds"
    tbl7.RemoveTextAfterFocusLost = false
    tbl7.Flag = "animationCancelDelay_v2"
    tbl7.Callback = function(arg10) end
    local v32 = createInput3(tbl6, tbl7)
    tbl6 = nil
    tbl7 = nil
    local function fn6(arg10)
        if tbl7 then
            return
        end
        local v = task.spawn(function()
            local now = tick()
            while true do
                if getgenv().ConfigLoaded then
                    break
                end
                if 10 <= tick() - now then
                    callback("CA failed to load, please rejoin", "", 5)
                    break
                end
                task.wait(0.5)
            end
            task.wait(3)
            local v2 = os.clock()
            while true do
                if not tbl6 then
                    break
                end
                task.wait(1)
                if 300 <= os.clock() - v2 then
                    arg10:Set(false)
                    task.wait(2)
                    arg10:Set(true)
                    break
                end
            end
            tbl7 = nil
        end)
        tbl7 = v
    end
    v10 = nil
    remote3 = nil
    local tbl12 = {}
    v12 = nil
    local createToggle2 = tab.CreateToggle
    local tbl14 = {
        Name = "Cancel Animation 2",
        CurrentValue = false,
        Flag = "cancelAnimation_v2",
    }
    function tbl10(arg10)
        local remote, callback10, callback11, v17, str16, callback12
        tbl6 = arg10
        remote = tbl6
        if remote then
            remote = fn6
            callback10 = v12
            remote(callback10)
            remote = v10
            if remote then
                return
            end
            remote = game
            callback10 = remote
            remote = remote.GetService
            remote = remote(callback10, "ReplicatedStorage")
            remote = remote.GameEvents
            remote = remote.PetCooldownsUpdated
            remote = remote.OnClientEvent
            callback10 = remote
            remote = remote.Connect
            remote = remote(callback10, function(arg11, arg12)
                local v = typeof(arg12)
                do
                    local skipped = false
                    if v == "table" then
                        v = arg12[1]
                        if v then
                            v = arg12[1].Time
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
                        tbl12[arg11] = 0
                    end
                elseif typeof(v) == "number" then
                    tbl12[arg11] = v
                else
                    tbl12[arg11] = 0
                end
            end)
            remote3 = remote
            remote = {}
            callback10 = tonumber
            callback10 = callback10(v32.CurrentValue)
            local num2 = 0
            while num2 < 5 do
                callback11 = v15
                callback11 = callback11.CurrentOption
                remote = callback11 or remote
                if not callback11 then
                    callback11 = {}
                    remote = callback11
                end
                callback11 = tonumber
                v17 = v32
                v17 = v17.CurrentValue
                callback11 = callback11(v17)
                callback10 = callback11
                callback11 = #remote
                if 0 < callback11 then
                    if not callback10 then
                        callback11 = callback
                        v17 = "Invalid delay/cd input"
                        str16 = ""
                        callback12 = 3
                        callback11(v17, str16, callback12)
                        return
                    end
                    break
                end
                callback11 = task
                callback11 = callback11.wait
                v17 = 0.5
                callback11(v17)
                num2 = num2 + 0.5
            end
            callback11 = #remote
            if callback11 == 0 then
                callback11 = callback
                v17 = "Missing setup, please select pets"
                str16 = ""
                callback12 = 3
                callback11(v17, str16, callback12)
                return
            end
            callback11 = require
            v17 = game
            str16 = v17
            v17 = v17.GetService
            v17 = v17(str16, "ReplicatedStorage")
            v17 = v17.Modules
            v17 = v17.DataService
            callback11 = callback11(v17)
            function v17(arg11)
                local v, v21, v22 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                for _, tool in v, v21, v22 do
                    if tool:GetAttribute("PET_UUID") == arg11 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                    end
                end
            end
            function str16(arg11, arg12)
                local v21, v22, v23 = ipairs(arg12)
                for _, v in v21, v22, v23 do
                    if v == arg11 then
                        return true
                    end
                end
                return false
            end
            callback12 = CFrame
            callback12 = callback12.new
            callback12 = callback12(callback4():PointToWorldSpace(Vector3.new(8, 0, -50)))
            local v20 = task.spawn(function()
                local tbl28 = {}
                local petsPhysical = workspace:FindFirstChild("PetsPhysical")
                while true do
                    if not tbl6 then
                        break
                    end
                    if arg9.isSafeToPickPlace == true then
                        local currentOption = v15.CurrentOption
                        if not currentOption then
                            currentOption = {}
                        end
                        remote = currentOption
                        local v21 = os.clock()
                        local v22 = callback11
                        local v23 = v22
                        local data = v22.GetData(v23)
                        do
                            local skipped = false
                            if data then
                                v23 = data.PetsData
                                if v23 then
                                    v23 = data.PetsData.EquippedPets
                                    if v23 then
                                        skipped = true
                                    end
                                end
                            end
                            if not skipped then
                                v23 = {}
                            end
                        end
                        local tbl29 = {}
                        if petsPhysical then
                            local v24, v26, v28 = ipairs(petsPhysical:GetChildren())
                            for _, v in v24, v26, v28 do
                                local uuid = v:GetAttribute("UUID")
                                if uuid then
                                    tbl29[uuid] = true
                                end
                            end
                        end
                        local v25, v27, v29 = ipairs(remote)
                        for _, v in v25, v27, v29 do
                            if not tbl6 then
                                break
                            end
                            local v24 = v:match("^[^|]+|%s*(.+)$")
                            if not v24 then
                                v24 = ""
                            end
                            local v26 = v24:match("^%s*(.-)%s*$")
                            if v26 ~= "" then
                                local v28 = tbl12[v26]
                                if not v28 then
                                    v28 = 0
                                end
                                local v30 = str16(v26, v23)
                                if not v30 then
                                    if tbl28[v26] then
                                        tbl28[v26].expire = v21 + 1
                                    end
                                end
                                if v28 == 0 and v30 then
                                    if not tbl28[v26] then
                                        tbl28[v26] = {t = v21 + callback10, expire = v21 + callback10 + 5}
                                    end
                                end
                                local v31 = tbl28[v26]
                                if v31 then
                                    if v21 > v31.expire then
                                        tbl28[v26] = nil
                                    elseif v21 >= v31.t then
                                        if arg9.isSafeToPickPlace then
                                            game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("UnequipPet", v26)
                                            v17(v26)
                                            task.wait()
                                            v17(v26)
                                            game:GetService("ReplicatedStorage").GameEvents.PetsService:FireServer("EquipPet", v26, callback12)
                                            tbl28[v26] = nil
                                        end
                                    end
                                end
                            end
                        end
                    else
                        tbl28 = {}
                    end
                    task.wait(0.1)
                end
                v10 = nil
            end)
            v10 = v20
        else
            remote = remote3
            if remote then
                remote = remote3
                callback10 = remote
                remote = remote.Disconnect
                remote(callback10)
                remote = nil
                remote3 = remote
            end
            tbl6 = false
            v10 = nil
            remote = nil
            tbl7 = remote
        end
    end
    tbl14.Callback = tbl10
    local v33 = createToggle2(tab, tbl14)
    v12 = v33
    local createDivider2 = tab.CreateDivider
    createDivider2(tab)
    local createSection3 = tab.CreateSection
    createSection3(tab, "Auto Pet Boost")
    local createParagraph3 = tab.CreateParagraph
    local tbl16 = {Title = "Pet/s to boost:", Content = "None"}
    local v34 = createParagraph3(tab, tbl16)
    local createDropdown4 = tab.CreateDropdown
    tbl10 = {}
    tbl10.Name = "Select Pet/s"
    tbl11 = {}
    tbl10.Options = tbl11
    tbl11 = {}
    tbl10.CurrentOption = tbl11
    tbl10.MultipleOptions = true
    tbl10.Flag = "selectPetsForPetBoost"
    function tbl11(list)
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v34:Set({Title = "Pet/s to boost:", Content = v})
    end
    tbl10.Callback = tbl11
    local v35 = createDropdown4(tab, tbl10)
    tbl10 = tab
    local createButton5 = tab.CreateButton
    tbl11 = {}
    tbl11.Name = "Refresh list"
    tbl11.Callback = function()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v22 = fn4()
            if not v22.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v22.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list2 = {}
            local v23, v24, v25 = ipairs(equippedPets)
            for _, v in v23, v24, v25 do
                table.insert(list2, v)
            end
            return list2
        end
        local function fn2(arg10)
            local v22 = fn4()
            if v22.PetsData.PetInventory.Data then
                local v23, v24, v25 = pairs(v22.PetsData.PetInventory.Data)
                for k, v in v23, v24, v25 do
                    if k == arg10 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list = {}
        local v17, v20, v21 = ipairs(v16)
        for _, v in v17, v20, v21 do
            table.insert(list, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v35:Refresh(list)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    createButton5(tbl10, tbl11)
    tbl10 = tab
    local createButton6 = tab.CreateButton
    tbl11 = {}
    tbl11.Name = "Clear Selected"
    tbl11.Callback = function()
        v35:Set({})
        v34:Set({Title = "Pet/s to boost:", Content = "None"})
    end
    createButton6(tbl10, tbl11)
    tbl10 = tab
    local createDropdown5 = tab.CreateDropdown
    tbl11 = {}
    tbl11.Name = "Select Toy/s"
    local tbl19 = {
        [1] = "Small Pet Toy",
        [2] = "Medium Pet Toy",
        [3] = "Large Pet Toy",
    }
    tbl11.Options = tbl19
    local tbl22 = {}
    tbl11.CurrentOption = tbl22
    tbl11.MultipleOptions = true
    tbl11.Flag = "selectToysForPetBoost"
    tbl11.Callback = function(arg10) end
    local v36 = createDropdown5(tbl10, tbl11)
    tbl10 = false
    tbl11 = nil
    local createToggle3 = tab.CreateToggle
    local tbl23 = {
        Name = "Auto Boost",
        CurrentValue = false,
        Flag = "autoBoost",
    }
    function str6(arg10)
        tbl10 = arg10
        if tbl10 then
            if tbl11 then
                return
            end
            callback("Auto pet boost running", "", 3)
            local v16 = task.spawn(function()
                local function fn(arg11, arg12)
                    local tbl28 = {
                        ["Small Pet Toy"] = 0.1,
                        ["Medium Pet Toy"] = 0.2,
                        ["Large Pet Toy"] = 0.3,
                    }
                    local fn2 = function()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        local data = module:GetData()
                        return data
                    end
                    local v17, v20, v21 = pairs(fn2().PetsData.PetInventory.Data)
                    for k, v in v17, v20, v21 do
                        if tostring(k) == tostring(arg12) then
                            if v.PetData then
                                if v.PetData.Boosts then
                                    local v22, v23, v24 = ipairs(v.PetData.Boosts)
                                    for _, v2 in v22, v23, v24 do
                                        local boostType = v2.BoostType
                                        local boostAmount = v2.BoostAmount
                                        local time2 = v2.Time
                                        if boostType == "PASSIVE_BOOST" then
                                            if tbl28[arg11] == boostAmount then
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
                    if not tbl10 then
                        break
                    end
                    local v17 = nil
                    local v20 = nil
                    local num = 0
                    while num < 5 do
                        v17 = v35 or v17
                        if v35 then
                            v17 = v35.CurrentOption
                        end
                        v20 = v36 or v20
                        if v36 then
                            v20 = v36.CurrentOption
                        end
                        if typeof(v20) == "table" then
                            break
                        end
                        task.wait(0.5)
                        num = num + 0.5
                    end
                    do
                        local skipped = false
                        if v35 then
                            local currentOption = v35.CurrentOption
                            if currentOption then
                                skipped = true
                                if not skipped then
                                    v17 = currentOption or v17
                                end
                            end
                        end
                        if not skipped then
                            v17 = {}
                        end
                    end
                    if typeof(v20) ~= "table" or not v20 then
                        v20 = {}
                    end
                    if 0 < #v17 then
                        if 0 < #v20 then
                            local v22, v23, v24 = ipairs(v17)
                            for _, v in v22, v23, v24 do
                                local v25, v26, v27 = ipairs(v20)
                                for _, v2 in v25, v26, v27 do
                                    if not tbl10 then
                                        break
                                    end
                                    local v28 = v:match("^[^|]+|%s*(.+)$")
                                    if not v28 then
                                        v28 = ""
                                    end
                                    local v29 = v28:match("^%s*(.-)%s*$")
                                    local v30 = v2
                                    if fn(v30, v29) <= 0 then
                                        if callback2(v30) then
                                            task.wait(0.1)
                                            game:GetService("ReplicatedStorage").GameEvents.PetBoostService:FireServer("ApplyBoost", v29)
                                            task.wait(0.01)
                                            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                                        end
                                    end
                                    task.wait(0.1)
                                end
                                if not tbl10 then
                                    break
                                end
                            end
                        end
                    else
                        task.wait(1)
                    end
                    task.wait(2)
                end
                tbl11 = nil
            end)
            tbl11 = v16
        else
            tbl10 = false
            tbl11 = nil
        end
    end
    tbl23.Callback = str6
    createToggle3(tab, tbl23)
    local createDivider3 = tab.CreateDivider
    createDivider3(tab)
    local createSection4 = tab.CreateSection
    createSection4(tab, "Auto Pet Boost 2")
    local createParagraph4 = tab.CreateParagraph
    local tbl24 = {Title = "Pet/s to boost:", Content = "None"}
    local v37 = createParagraph4(tab, tbl24)
    local createDropdown6 = tab.CreateDropdown
    str6 = {}
    str6.Name = "Select Pet/s"
    tbl13 = {}
    str6.Options = tbl13
    tbl13 = {}
    str6.CurrentOption = tbl13
    str6.MultipleOptions = true
    str6.Flag = "selectPetsForPetBoost2"
    function tbl13(list)
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v37:Set({Title = "Pet/s to boost:", Content = v})
    end
    str6.Callback = tbl13
    local v38 = createDropdown6(tab, str6)
    str6 = tab
    local createButton7 = tab.CreateButton
    tbl13 = {}
    tbl13.Name = "Refresh list"
    tbl13.Callback = function()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v22 = fn4()
            if not v22.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v22.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list2 = {}
            local v23, v24, v25 = ipairs(equippedPets)
            for _, v in v23, v24, v25 do
                table.insert(list2, v)
            end
            return list2
        end
        local function fn2(arg10)
            local v22 = fn4()
            if v22.PetsData.PetInventory.Data then
                local v23, v24, v25 = pairs(v22.PetsData.PetInventory.Data)
                for k, v in v23, v24, v25 do
                    if k == arg10 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list = {}
        local v17, v20, v21 = ipairs(v16)
        for _, v in v17, v20, v21 do
            table.insert(list, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v38:Refresh(list)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    createButton7(str6, tbl13)
    str6 = tab
    local createButton8 = tab.CreateButton
    tbl13 = {}
    tbl13.Name = "Clear Selected"
    tbl13.Callback = function()
        v38:Set({})
        v37:Set({Title = "Pet/s to boost:", Content = "None"})
    end
    createButton8(str6, tbl13)
    str6 = tab
    local createDropdown7 = tab.CreateDropdown
    tbl13 = {}
    tbl13.Name = "Select Toy/s"
    local tbl30 = {
        [1] = "Small Pet Toy",
        [2] = "Medium Pet Toy",
        [3] = "Large Pet Toy",
    }
    tbl13.Options = tbl30
    local tbl31 = {}
    tbl13.CurrentOption = tbl31
    tbl13.MultipleOptions = true
    tbl13.Flag = "selectToysForPetBoost2"
    tbl13.Callback = function(arg10) end
    local v39 = createDropdown7(str6, tbl13)
    str6 = false
    tbl13 = nil
    local createToggle4 = tab.CreateToggle
    local tbl32 = {
        Name = "Auto Boost 2",
        CurrentValue = false,
        Flag = "autoBoost2",
    }
    tbl32.Callback = function(arg10)
        str6 = arg10
        if str6 then
            if tbl13 then
                return
            end
            callback("Auto pet boost 2 running", "", 3)
            local v16 = task.spawn(function()
                local function fn(arg11, arg12)
                    local tbl28 = {
                        ["Small Pet Toy"] = 0.1,
                        ["Medium Pet Toy"] = 0.2,
                        ["Large Pet Toy"] = 0.3,
                    }
                    local fn2 = function()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        local data = module:GetData()
                        return data
                    end
                    local v17, v20, v21 = pairs(fn2().PetsData.PetInventory.Data)
                    for k, v in v17, v20, v21 do
                        if tostring(k) == tostring(arg12) then
                            if v.PetData then
                                if v.PetData.Boosts then
                                    local v22, v23, v24 = ipairs(v.PetData.Boosts)
                                    for _, v2 in v22, v23, v24 do
                                        local boostType = v2.BoostType
                                        local boostAmount = v2.BoostAmount
                                        local time2 = v2.Time
                                        if boostType == "PASSIVE_BOOST" then
                                            if tbl28[arg11] == boostAmount then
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
                    if not str6 then
                        break
                    end
                    local v17 = nil
                    local v20 = nil
                    local num = 0
                    while num < 5 do
                        v17 = v38 or v17
                        if v38 then
                            v17 = v38.CurrentOption
                        end
                        v20 = v39 or v20
                        if v39 then
                            v20 = v39.CurrentOption
                        end
                        if typeof(v20) == "table" then
                            break
                        end
                        task.wait(0.5)
                        num = num + 0.5
                    end
                    do
                        local skipped = false
                        if v38 then
                            local currentOption = v38.CurrentOption
                            if currentOption then
                                skipped = true
                                if not skipped then
                                    v17 = currentOption or v17
                                end
                            end
                        end
                        if not skipped then
                            v17 = {}
                        end
                    end
                    if typeof(v20) ~= "table" or not v20 then
                        v20 = {}
                    end
                    if 0 < #v17 then
                        if 0 < #v20 then
                            local v22, v23, v24 = ipairs(v17)
                            for _, v in v22, v23, v24 do
                                local v25, v26, v27 = ipairs(v20)
                                for _, v2 in v25, v26, v27 do
                                    if not str6 then
                                        break
                                    end
                                    local v28 = v:match("^[^|]+|%s*(.+)$")
                                    if not v28 then
                                        v28 = ""
                                    end
                                    local v29 = v28:match("^%s*(.-)%s*$")
                                    local v30 = v2
                                    if fn(v30, v29) <= 0 then
                                        if callback2(v30) then
                                            task.wait(0.1)
                                            game:GetService("ReplicatedStorage").GameEvents.PetBoostService:FireServer("ApplyBoost", v29)
                                            task.wait(0.01)
                                            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                                        end
                                    end
                                    task.wait(0.1)
                                end
                                if not str6 then
                                    break
                                end
                            end
                        end
                    else
                        task.wait(1)
                    end
                    task.wait(2)
                end
                tbl13 = nil
            end)
            tbl13 = v16
        else
            str6 = false
            tbl13 = nil
        end
    end
    createToggle4(tab, tbl32)
    local createDivider4 = tab.CreateDivider
    createDivider4(tab)
    local createSection5 = tab.CreateSection
    createSection5(tab, "Auto Feed")
    local createParagraph5 = tab.CreateParagraph
    local tbl33 = {Title = "Pet/s to feed:", Content = "None"}
    local v40 = createParagraph5(tab, tbl33)
    local createDropdown8 = tab.CreateDropdown
    local tbl34 = {Name = "Select Pet/s"}
    tbl15 = {}
    tbl34.Options = tbl15
    tbl15 = {}
    tbl34.CurrentOption = tbl15
    tbl34.MultipleOptions = true
    tbl34.Flag = "selectPetsForFeed"
    function tbl15(list)
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v40:Set({Title = "Pet/s to feed:", Content = v})
    end
    tbl34.Callback = tbl15
    local v41 = createDropdown8(tab, tbl34)
    local createButton9 = tab.CreateButton
    tbl15 = {}
    tbl15.Name = "Refresh list"
    tbl15.Callback = function()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v22 = fn4()
            if not v22.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v22.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list2 = {}
            local v23, v24, v25 = ipairs(equippedPets)
            for _, v in v23, v24, v25 do
                table.insert(list2, v)
            end
            return list2
        end
        local function fn2(arg10)
            local v22 = fn4()
            if v22.PetsData.PetInventory.Data then
                local v23, v24, v25 = pairs(v22.PetsData.PetInventory.Data)
                for k, v in v23, v24, v25 do
                    if k == arg10 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list = {}
        local v17, v20, v21 = ipairs(v16)
        for _, v in v17, v20, v21 do
            table.insert(list, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v41:Refresh(list)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    createButton9(tab, tbl15)
    local tab14 = tab
    local createButton10 = tab.CreateButton
    tbl15 = {}
    tbl15.Name = "Clear Selected"
    tbl15.Callback = function()
        v41:Set({})
        v40:Set({Title = "Pet/s to feed:", Content = "None"})
    end
    createButton10(tab14, tbl15)
    local tab15 = tab
    local createInput4 = tab.CreateInput
    tbl15 = {}
    tbl15.Name = "Auto feed when Hunger % is:"
    tbl15.CurrentValue = "25"
    tbl15.PlaceholderText = "number"
    tbl15.RemoveTextAfterFocusLost = false
    tbl15.Flag = "autoFeedPercentage"
    tbl15.Callback = function(arg10) end
    local v42 = createInput4(tab15, tbl15)
    tbl15 = tab
    local createInput5 = tab.CreateInput
    local tbl35 = {
        Name = "Auto feed until % is:",
        CurrentValue = "100",
        PlaceholderText = "number",
        RemoveTextAfterFocusLost = false,
        Flag = "autoFeedUntilPercentage",
    }
    function tab2(arg10)
    end
    tbl35.Callback = tab2
    local v43 = createInput5(tbl15, tbl35)
    tbl15 = nil
    tab2 = tab
    local createDropdown9 = tab.CreateDropdown
    callback6 = {}
    callback6.Name = "Select Fruit"
    callback6.Options = arg8
    tbl18 = {}
    callback6.CurrentOption = tbl18
    callback6.MultipleOptions = true
    callback6.Flag = "selectedFruit_autoFeed"
    function tbl18(arg10)
        tbl15 = arg10
    end
    callback6.Callback = tbl18
    local v44 = createDropdown9(tab2, callback6)
    tab2 = nil
    tbl18 = tab
    callback6 = tab.CreateInput
    local tbl36 = {
        Name = "Search fruit",
        PlaceholderText = "fruit",
        RemoveTextAfterFocusLost = false,
    }
    tbl36.Callback = function(arg10)
        if tab2 then
            task.cancel(tab2)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg10)
            if text == "" then
                list = arg8
            else
                local v16, v17, v20 = ipairs(arg8)
                for _, v in v16, v17, v20 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v44:Refresh(list)
            v44:Set(tbl15)
        end)
        tab2 = v2
    end
    callback6(tbl18, tbl36)
    tbl18 = tab
    callback6 = tab.CreateButton
    local tbl37 = {Name = "Clear fruit"}
    tbl37.Callback = function()
        v44:Set({})
    end
    callback6(tbl18, tbl37)
    callback6 = false
    tbl18 = nil
    local tab16 = tab
    local createToggle5 = tab.CreateToggle
    local tbl26 = {
        Name = "Auto Feed",
        CurrentValue = false,
        Flag = "autoFeed",
    }
    function tbl20(arg10)
        local callback13, str16, type2
        callback6 = arg10
        callback13 = callback6
        if callback13 then
            callback13 = tbl18
            if callback13 then
                return
            end
            callback13 = callback
            callback13("Auto pet feed running", "", 3)
            callback13 = game
            str16 = callback13
            callback13 = callback13.GetService
            callback13 = callback13(str16, "ReplicatedStorage")
            function str16()
                local module = require(callback13.Modules.DataService)
                return module:GetData()
            end
            local success, result = pcall(function()
                return require(callback13.Data.PetRegistry.PetList)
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
            local v17, v21, v22 = pairs(result)
            for k, v in v17, v21, v22 do
                if type(v) == "table" then
                    if v.DefaultHunger then
                        type2[k] = v.DefaultHunger
                    end
                end
            end
            local v20 = task.spawn(function()
                local function fn(arg11)
                    local v23 = str16()
                    if not v23 then
                        return nil
                    end
                    local v24 = v23 or v16
                    if v23 then
                        v24 = v23.PetsData
                        if v24 then
                            v24 = v23.PetsData.PetInventory
                            if v24 then
                                v24 = v23.PetsData.PetInventory.Data
                            end
                        end
                    end
                    if not v24 then
                        return nil
                    end
                    local v25, v26, v27 = pairs(v24)
                    for k, v in v25, v26, v27 do
                        if tostring(k) == tostring(arg11) then
                            local petData = v.PetData
                            if not petData or not v.PetData.Hunger or not v.PetType then
                                return nil
                            end
                            local v29 = type2[v.PetType]
                            if not v29 then
                                return nil
                            end
                            return v.PetData.Hunger / v29 * 100
                        end
                    end
                    return nil
                end
                local function fn2(arg11, list)
                    if not arg11 or not arg11.InventoryData then
                        return nil
                    end
                    local v16, v23, v24 = pairs(arg11.InventoryData)
                    for k, v in v16, v23, v24 do
                        if v.ItemType == "Holdable" then
                            local itemData = v.ItemData
                            if itemData then
                                if not itemData.IsFavorite then
                                    if table.find(list, itemData.ItemName) then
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
                    local v16 = v41
                    do
                        local skipped = false
                        if v16 then
                            v16 = v41.CurrentOption
                            if v16 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v16 = {}
                        end
                    end
                    local v23 = v44
                    do
                        local skipped = false
                        if v23 then
                            v23 = v44.CurrentOption
                            if v23 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v23 = {}
                        end
                    end
                    local currentValue = v42.CurrentValue
                    if not currentValue then
                        currentValue = ""
                    end
                    local num = tonumber(currentValue:match("%d+"))
                    local currentValue2 = v43.CurrentValue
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
                            if 0 < #v23 then
                                local v24 = str16()
                                if v24 then
                                    local v25, v26, v27 = ipairs(v16)
                                    for _, v in v25, v26, v27 do
                                        if not callback6 then
                                            break
                                        end
                                        local v28 = v:match("^[^|]+|%s*(.+)$")
                                        if not v28 then
                                            v28 = ""
                                        end
                                        local v29 = v28:match("^%s*(.-)%s*$")
                                        if v29 ~= "" then
                                            local v30 = fn(v29)
                                            if v30 and num >= v30 then
                                                while num2 > v30 do
                                                    if not callback6 then
                                                        break
                                                    end
                                                    local v31 = fn2(v24, v23)
                                                    if v31 then
                                                        callback5(v31)
                                                        task.wait()
                                                        callback13.GameEvents.ActivePetService:FireServer("Feed", v29)
                                                        task.wait(0.2)
                                                    else
                                                        break
                                                    end
                                                    v30 = fn(v29)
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
                tbl18 = nil
            end)
            tbl18 = v20
        else
            callback6 = false
            callback13 = nil
            tbl18 = callback13
        end
    end
    tbl26.Callback = tbl20
    createToggle5(tab16, tbl26)
    local tab17 = tab
    local createDivider5 = tab.CreateDivider
    createDivider5(tab17)
    local tab18 = tab
    local createSection6 = tab.CreateSection
    createSection6(tab18, "Auto Sprinkler")
    local tab19 = tab
    local createParagraph6 = tab.CreateParagraph
    local v45 = createParagraph6(tab19, {Title = "Sprinklers", Content = "None"})
    local createDropdown10 = tab.CreateDropdown
    tbl20 = {}
    tbl20.Name = "Select Sprinkler/s"
    tbl21 = {}
    tbl21[1] = "Basic Sprinkler"
    tbl21[2] = "Advanced Sprinkler"
    tbl21[3] = "Godly Sprinkler"
    tbl21[4] = "Master Sprinkler"
    tbl21[5] = "Grandmaster Sprinkler"
    tbl21[6] = "Flower Froster Sprinkler"
    tbl21[7] = "Chocolate Sprinkler"
    tbl20.Options = tbl21
    tbl21 = {}
    tbl20.CurrentOption = tbl21
    tbl20.MultipleOptions = true
    tbl20.Flag = "selectSprinklerList"
    function tbl21(list)
        if #list == 0 then
            v45:Set({Title = "Sprinklers", Content = "None"})
        else
            v45:Set({Title = "Sprinklers", Content = table.concat(list, ", ")})
        end
    end
    tbl20.Callback = tbl21
    local v46 = createDropdown10(tab, tbl20)
    tbl20 = tab
    local createDropdown = tab.CreateDropdown
    tbl21 = {}
    tbl21.Name = "Target Location"
    str10 = {}
    str10[1] = "Middle"
    tbl21.Options = str10
    str10 = {}
    str10[1] = "Middle"
    tbl21.CurrentOption = str10
    tbl21.MultipleOptions = false
    tbl21.Flag = "autoSprinklerLocation"
    function str10(arg10)
    end
    tbl21.Callback = str10
    local v18 = createDropdown(tbl20, tbl21)
    tbl20 = false
    tbl21 = nil
    tab3 = tab
    str10 = tab.CreateToggle
    local tbl38 = {
        Name = "Auto Sprinkler",
        CurrentValue = false,
        Flag = "autoSprinkler",
    }
    tbl38.Callback = function(arg10)
        local v2, callback14
        tbl20 = arg10
        v2 = tbl20
        if v2 then
            v2 = tbl21
            if v2 then
                return
            end
            v2 = {}
            v2["Basic Sprinkler"] = 300
            v2["Advanced Sprinkler"] = 300
            v2["Godly Sprinkler"] = 300
            v2["Master Sprinkler"] = 600
            v2["Grandmaster Sprinkler"] = 600
            v2["Flower Froster Sprinkler"] = 150
            callback14 = callback
            callback14("Auto sprinkler running", "", 3)
            callback14 = {}
            local v17 = task.spawn(function()
                while true do
                    if not tbl20 then
                        break
                    end
                    local v20 = v46
                    do
                        local skipped = false
                        if v20 then
                            v20 = v46.CurrentOption
                            if v20 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v20 = {}
                        end
                    end
                    if v20 then
                        if 0 < #v20 then
                            if v20[1] ~= "None" then
                                local v22, v24, v26 = ipairs(v20)
                                for _, v in v22, v24, v26 do
                                    if tbl20 then
                                        if not callback14[v] then
                                            local v27 = callback14
                                            local v28 = task.spawn(function()
                                                local v29 = v2[v]
                                                if not v29 then
                                                    v29 = 300
                                                end
                                                while true do
                                                    if not tbl20 then
                                                        break
                                                    end
                                                    local v30 = callback4()
                                                    local vector3 = Vector3.new(8, 0, -50)
                                                    local v31 = v30:PointToWorldSpace(vector3)
                                                    local cFrame = CFrame.new(v31)
                                                    callback2(v)
                                                    task.wait(0.1)
                                                    game:GetService("ReplicatedStorage").GameEvents.SprinklerService:FireServer("Create", cFrame)
                                                    task.wait(v29)
                                                end
                                                callback14[v] = nil
                                            end)
                                            v27[v] = v28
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
                local v21, v23, v25 = pairs(callback14)
                for k, v in v21, v23, v25 do
                    callback14[k] = nil
                end
                tbl21 = nil
            end)
            tbl21 = v17
        else
            tbl20 = false
            v2 = nil
            tbl21 = v2
        end
    end
    str10(tab3, tbl38)
    tab3 = tab
    str10 = tab.CreateDivider
    str10(tab3)
    str10 = false
    tab3 = nil
    local tab20 = tab
    local createToggle6 = tab.CreateToggle
    local tbl39 = {
        Name = "Auto Shovel Sprinklers",
        CurrentValue = false,
        Flag = "autoShovelSprinklers",
    }
    tbl39.Callback = function(arg10)
        str10 = arg10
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
        if str10 then
            callback("Auto shovel sprinklers delay", "10 seconds", 5)
            task.wait(10)
            tbl20 = false
        end
        if str10 then
            if tab3 then
                return
            end
            local v = task.spawn(function()
                myFarm = callback3()
                while true do
                    if not str10 then
                        break
                    end
                    if myFarm then
                        local important = myFarm:WaitForChild("Important", 3)
                        if important then
                            local objectsPhysical = important:FindFirstChild("Objects_Physical")
                            if objectsPhysical then
                                local v2, v16, v17 = ipairs(objectsPhysical:GetChildren())
                                for _, instance in v2, v16, v17 do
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
            str10 = false
            if tab3 then
                tab3 = nil
            end
        end
    end
    createToggle6(tab20, tbl39)
    local tab21 = tab
    local createDivider6 = tab.CreateDivider
    createDivider6(tab21)
    local tab22 = tab
    local createSection7 = tab.CreateSection
    createSection7(tab22, "9 Pets Hatching team")
    local tab23 = tab
    local createParagraph7 = tab.CreateParagraph
    local tbl40 = {Title = "Core:", Content = "None"}
    local v47 = createParagraph7(tab23, tbl40)
    local tab24 = tab
    local createDropdown11 = tab.CreateDropdown
    local tbl41 = {Name = "Core Pet/s (7 Mimics)"}
    tbl41.Options = {}
    tbl41.CurrentOption = {}
    tbl41.MultipleOptions = true
    tbl41.Flag = "selectPetsForPetCore"
    tbl41.Callback = function(list)
        tbl.mimicsListFor9Pets = list
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v47:Set({Title = "Mimics:", Content = v})
    end
    local v48 = createDropdown11(tab24, tbl41)
    local tab25 = tab
    local createDropdown12 = tab.CreateDropdown
    local v49 = createDropdown12(tab25, {
        Name = "Off-field support (1 Spider)",
        Options = {},
        CurrentOption = {},
        MultipleOptions = false,
        Flag = "selectPetsForOffSupport",
        Callback = function(value)
            tbl.spiderFor9Pets = value[1]
        end,
    })
    local createDropdown13 = tab.CreateDropdown
    local tbl27 = {Name = "Egg time reducer (1 Eagle)"}
    local tbl42 = {}
    tbl27.Options = tbl42
    local tbl43 = {}
    tbl27.CurrentOption = tbl43
    tbl27.MultipleOptions = false
    tbl27.Flag = "selectPetsForEggReducer"
    tbl27.Callback = function(arg10)
        tbl.eagleFor9Pets = arg10[1]
    end
    local v50 = createDropdown13(tab, tbl27)
    local tbl44 = {
        Name = "Delay to stay in Spider",
        CurrentValue = "30",
        PlaceholderText = "seconds",
        RemoveTextAfterFocusLost = false,
        Flag = "delayToStayInSpider",
    }
    tbl44.Callback = function(arg10)
        local num = tonumber(arg10)
        if not num then
            num = 25
        end
        tbl.delayToStayInSpider = num
    end
    local input = tab:CreateInput(tbl44)
    local tab26 = tab
    local createInput = tab.CreateInput
    local tbl45 = {
        Name = "Delay to stay in Eagle",
        CurrentValue = "30",
        PlaceholderText = "seconds",
        RemoveTextAfterFocusLost = false,
        Flag = "delayToStayInEagles",
    }
    tbl45.Callback = function(arg10)
        local num = tonumber(arg10)
        if not num then
            num = 30
        end
        tbl.delayToStayInEagle = num
    end
    local v19 = createInput(tab26, tbl45)
    local tab27 = tab
    local createButton11 = tab.CreateButton
    local tbl46 = {Name = "Refresh list"}
    function getgenv2()
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data
        end
        local function fn()
            local v22 = fn4()
            if not v22.PetsData then
                warn("PetsData missing")
                return nil
            end
            local equippedPets = v22.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                warn("EquippedPets missing or invalid")
                return nil
            end
            local list2 = {}
            local v23, v24, v25 = ipairs(equippedPets)
            for _, v in v23, v24, v25 do
                table.insert(list2, v)
            end
            return list2
        end
        local function fn2(arg10)
            local v22 = fn4()
            if v22.PetsData.PetInventory.Data then
                local v23, v24, v25 = pairs(v22.PetsData.PetInventory.Data)
                for k, v in v23, v24, v25 do
                    if k == arg10 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        local v16 = fn()
        local list = {}
        local v17, v20, v21 = ipairs(v16)
        for _, v in v17, v20, v21 do
            table.insert(list, fn2(v) .. " | " .. v)
        end
        if v16 then
            if 0 < #v16 then
                v48:Refresh(list)
                v49:Refresh(list)
                v50:Refresh(list)
            end
        else
            callback("equipped pets error", "", 3)
        end
    end
    tbl46.Callback = getgenv2
    createButton11(tab27, tbl46)
    local tab28 = tab
    local createButton12 = tab.CreateButton
    local tbl47 = {Name = "Clear list"}
    function getgenv2()
        v48:Set({"None"})
        v49:Set({"None"})
        v50:Set({"None"})
        v47:Set({Title = "Mimics:", Content = "None"})
    end
    tbl47.Callback = getgenv2
    createButton12(tab28, tbl47)
    local tab29 = tab
    local createDivider7 = tab.CreateDivider
    createDivider7(tab29)
    local tab30 = tab
    local createSection8 = tab.CreateSection
    createSection8(tab30, "Static loadout switching (NOT FOR AUTO HATCHING)")
    local tab31 = tab
    local createDropdown14 = tab.CreateDropdown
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
    function getgenv2(arg10)
    end
    tbl48.Callback = getgenv2
    local v51 = createDropdown14(tab31, tbl48)
    local tab32 = tab
    local createInput6 = tab.CreateInput
    getgenv2 = {}
    getgenv2.Name = "First loadout duration"
    getgenv2.CurrentValue = ""
    getgenv2.PlaceholderText = "seconds"
    getgenv2.RemoveTextAfterFocusLost = false
    getgenv2.Flag = "firstLoadoutAutoSwitchDuration"
    function tbl25(arg10)
    end
    getgenv2.Callback = tbl25
    local v52 = createInput6(tab32, getgenv2)
    getgenv2 = tab
    local createDropdown15 = tab.CreateDropdown
    tbl25 = {}
    tbl25.Name = "Second loadout"
    getgenv3 = getgenv
    getgenv3 = getgenv3()
    getgenv3 = getgenv3.preloadedCustomLoadoutNames
    if not getgenv3 then
        getgenv3 = {}
    end
    tbl25.Options = getgenv3
    getgenv3 = {}
    tbl25.CurrentOption = getgenv3
    tbl25.MultipleOptions = false
    tbl25.Flag = "secondLoadoutAutoSwitch"
    function getgenv3(arg10)
    end
    tbl25.Callback = getgenv3
    local v53 = createDropdown15(getgenv2, tbl25)
    tbl25 = tab
    getgenv2 = tab.CreateInput
    getgenv3 = {}
    getgenv3.Name = "Second loadout duration"
    getgenv3.CurrentValue = ""
    getgenv3.PlaceholderText = "seconds"
    getgenv3.RemoveTextAfterFocusLost = false
    getgenv3.Flag = "secondLoadoutAutoSwitchDuration"
    getgenv3.Callback = function(arg10) end
    getgenv2 = getgenv2(tbl25, getgenv3)
    tbl25 = false
    getgenv3 = nil
    tab:CreateToggle({
        Name = "Auto Loadout Switcher",
        CurrentValue = false,
        Flag = "autoLoadoutSwitcher",
        Callback = function(value)
            local getgenv4, callback15, callback16, callback17
            tbl25 = value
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
                    callback15 = callback
                    callback16 = "Static switcher failed, please rejoin"
                    callback17 = ""
                    callback15(callback16, callback17, 5)
                    break
                end
                callback15 = task
                callback15 = callback15.wait
                callback16 = 0.5
                callback15(callback16)
            end
            getgenv4 = task
            getgenv4 = getgenv4.wait
            getgenv4(3)
            getgenv4 = v51
            getgenv4 = getgenv4.CurrentOption
            getgenv4 = getgenv4[1]
            callback15 = v53
            callback15 = callback15.CurrentOption
            callback15 = callback15[1]
            callback16 = tbl25
            if callback16 then
                if not getgenv4 or getgenv4 == "" then
                    callback16 = callback
                    callback17 = "Missing first loadout selection"
                    callback16(callback17, "", "1")
                    callback16 = false
                    tbl25 = callback16
                    return
                end
                if not callback15 or callback15 == "" then
                    callback16 = callback
                    callback17 = "Missing second loadout selection"
                    callback16(callback17, "", "1")
                    callback16 = false
                    tbl25 = callback16
                    return
                end
                callback16 = tonumber
                callback17 = v52
                callback17 = callback17.CurrentValue
                callback16 = callback16(callback17)
                callback17 = tonumber
                callback17 = callback17(getgenv2.CurrentValue)
                if not callback16 or callback16 <= 0 then
                    callback("Invalid first loadout duration", "", "1")
                    tbl25 = false
                    return
                end
                if not callback17 or callback17 <= 0 then
                    callback("Invalid second loadout duration", "", "1")
                    tbl25 = false
                    return
                end
                if getgenv3 then
                    return
                end
                callback("Static switcher running", "", 3)
                local v2 = task.spawn(function()
                    while true do
                        if not tbl25 then
                            break
                        end
                        arg9.isSafeToPickPlace = false
                        arg2.switchToLoadout(getgenv4, callback4, callback)
                        arg9.isSafeToPickPlace = true
                        task.wait(callback16)
                        arg9.isSafeToPickPlace = false
                        arg2.switchToLoadout(callback15, callback4, callback)
                        arg9.isSafeToPickPlace = true
                        task.wait(callback17)
                    end
                    getgenv3 = nil
                end)
                getgenv3 = v2
            else
                tbl25 = false
                callback16 = nil
                getgenv3 = callback16
            end
        end,
    })
    tab:CreateDivider()
    getgenv().LoadoutsChangedEvent.Event:Connect(function()
        local preloadedCustomLoadoutNames = getgenv().preloadedCustomLoadoutNames
        if not preloadedCustomLoadoutNames then
            preloadedCustomLoadoutNames = {}
        end
        local list = {}
        list[1] = unpack(preloadedCustomLoadoutNames)
        table.insert(list, 1, "None")
        local success, result = pcall(function()
            v51:Refresh(list)
            v53:Refresh(list)
        end)
        if not success then
            warn("Failed to refresh dropdown:", result)
        end
    end)
    getgenv().LoadoutsChangedEvent:Fire()
end
return tbl
