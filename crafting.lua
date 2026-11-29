--[[ ZeroVector Premium Report
  Services: ReplicatedStorage, Players
  Remotes: ReplicatedStorage.GameEvents.CraftingGlobalObjectService:FireServer
]]
return {
    init = function(arg, callback, window, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14)
        local fn, v4, v5, createDropdown, tab2, tbl3, tbl4, tbl5, tbl6, str2, tab3
        local tab = window:CreateTab("Inventory")
        local createSection = tab.CreateSection
        createSection(tab, "General Crafting")
        local fn4 = function()
            local module = require(game:GetService("ReplicatedStorage").Data.CraftingData.CraftingObjectRegistry)
            local v2, v3, v7 = pairs(module)
            for _, v in v2, v3, v7 do
            end
        end
        fn4()
        local list = {}
        local tbl = {
            GearEventWorkbench = true,
            SeedEventWorkbench = true,
            AncientTrialsWorkbench = true,
        }
        local tbl2 = {}
        local tbl7 = {}
        fn = function()
            local module = require(game:GetService("ReplicatedStorage").Data.CraftingData.CraftingRecipeRegistry)
            local v7, v8, v9 = pairs(module)
            for k, v in v7, v8, v9 do
                if k == "RecipiesSortedByMachineType" then
                    local v10, v11, v12 = pairs(v)
                    for k2, v2 in v10, v11, v12 do
                        if tbl[k2] then
                            table.insert(list, k2)
                        end
                        tbl2[k2] = {}
                        tbl7[k2] = {}
                        local v13, v14, v15 = pairs(v2)
                        for k3, v3 in v13, v14, v15 do
                            table.insert(tbl2[k2], k3)
                            tbl7[k2][k3] = v3
                        end
                    end
                end
            end
        end
        fn()
        fn = nil
        v4 = nil
        v5 = nil
        tab2 = tab
        createDropdown = tab.CreateDropdown
        tbl3 = {}
        tbl3.Name = "Select Workbench (For craft or claim)"
        tbl3.Options = list
        tbl4 = {}
        tbl3.CurrentOption = tbl4
        tbl3.MultipleOptions = false
        tbl3.Flag = "dropdownSelectedWorkbench"
        function tbl4(arg15)
            local list2 = {}
            v4 = arg15[1]
            if tbl2[v4] then
                local v2, v3, v7 = ipairs(tbl2[v4])
                for _, v in v2, v3, v7 do
                    table.insert(list2, v)
                end
            end
            if fn then
                fn:Refresh(list2)
            end
            if parag_materials then
                parag_materials:Set({Title = "Crafting Materials", Content = ""})
            end
        end
        tbl3.Callback = tbl4
        createDropdown(tab2, tbl3)
        createDropdown = nil
        tbl3 = tab
        tab2 = tab.CreateDropdown
        tbl4 = {}
        tbl4.Name = "Select Recipe"
        tbl5 = {}
        tbl4.Options = tbl5
        tbl5 = {}
        tbl4.CurrentOption = tbl5
        tbl4.MultipleOptions = false
        tbl4.Flag = "dropdownSelectedRecipeGeneral"
        function tbl5(arg15)
            v5 = arg15[1]
            if not v4 then
                return
            end
            local v2 = tbl7[v4]
            if v2 then
                v2 = tbl7[v4][v5]
            end
            if not v2 then
                return
            end
            local str4 = ""
            local inputs = v2.Inputs
            if not inputs then
                inputs = {}
            end
            local v3, v7, v8 = ipairs(inputs)
            for _, v in v3, v7, v8 do
                local str5 = "Unknown"
                if v.ItemData then
                    if v.ItemData.ItemName then
                        str5 = v.ItemData.ItemName .. "|" .. v.ItemType .. "\n"
                    end
                end
                str4 = str4 .. ">" .. str5
            end
            if createDropdown then
                createDropdown:Set({Title = "Crafting Materials:", Content = str4})
            end
        end
        tbl4.Callback = tbl5
        tab2 = tab2(tbl3, tbl4)
        fn = tab2
        tbl3 = tab
        tab2 = tab.CreateParagraph
        tbl4 = {}
        tbl4.Title = "Crafting Materials:"
        tbl4.Content = ""
        tab2 = tab2(tbl3, tbl4)
        createDropdown = tab2
        tab2 = false
        tbl3 = nil
        tbl5 = tab
        tbl4 = tab.CreateToggle
        tbl6 = {}
        tbl6.Name = "Auto Craft/Claim"
        tbl6.CurrentValue = false
        tbl6.Flag = "autoCraft"
        function str2(arg15)
            local getgenv2, callback2, str4, str5, num
            tab2 = arg15
            if tab2 then
                if tbl3 then
                    return
                end
                local now = tick()
                while true do
                    getgenv2 = getgenv
                    getgenv2 = getgenv2()
                    getgenv2 = getgenv2.ConfigLoaded
                    if getgenv2 then
                        break
                    end
                    getgenv2 = tick
                    getgenv2 = getgenv2()
                    getgenv2 = getgenv2 - now
                    if 10 <= getgenv2 then
                        callback2 = callback
                        str4 = "UI failed to load, please rejoin"
                        str5 = ""
                        num = 5
                        callback2(str4, str5, num)
                        return
                    end
                    callback2 = task
                    callback2 = callback2.wait
                    str4 = 0.5
                    callback2(str4)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Craft running", "", 3)
                function getgenv2(arg16)
                    local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
                    local character = game.Players.LocalPlayer.Character
                    if not character then
                        character = game.Players.LocalPlayer.CharacterAdded:Wait()
                    end
                    local humanoid = character:WaitForChild("Humanoid")
                    humanoid:UnequipTools()
                    local v, v2, v3 = ipairs(backpack:GetChildren())
                    for _, tool in v, v2, v3 do
                        if tool:IsA("Tool") then
                            if tool:GetAttribute("c") == arg16 then
                                humanoid:EquipTool(tool)
                                return true
                            end
                        end
                    end
                    return false
                end
                function callback2(arg16, arg17, arg18)
                    local fn2 = function()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        return module:GetData()
                    end
                    local v2 = fn2()
                    if not v2 or not v2.InventoryData then
                        return nil
                    end
                    local v3, v9, v10 = pairs(v2.InventoryData)
                    for k, v in v3, v9, v10 do
                        if not arg18[k] then
                            if v.ItemType == arg17 then
                                local itemData = v.ItemData
                                local itemType = v.ItemType
                                if itemData then
                                    if itemData.ItemName == arg16 then
                                        if not itemData.IsFavorite then
                                            arg18[k] = true
                                            return k
                                        end
                                    end
                                end
                                if arg17 == "PetEgg" and itemData then
                                    if itemData.EggName == arg16 then
                                        arg18[k] = true
                                        return k
                                    end
                                end
                                if arg17 == "Seed Pack" and itemData then
                                    if itemData.Type == arg16 then
                                        arg18[k] = true
                                        return k
                                    end
                                end
                                if arg17 == "PetShard" and itemData then
                                    if itemData.ShardType == arg16 then
                                        arg18[k] = true
                                        return k
                                    end
                                end
                                if arg17 == "Harvest Tool" and itemType and itemType == arg16 then
                                    arg18[k] = true
                                    return k
                                end
                            end
                        end
                    end
                    return nil
                end
                function str4()
                    local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                    local data = module:GetData()
                    if not v4 then
                        return false
                    end
                    if not data or not data.CraftingData or not data.CraftingData.GlobalCraftingObjectData then
                        return false
                    end
                    local v3, v9, v10 = pairs(data.CraftingData.GlobalCraftingObjectData)
                    for _, v in v3, v9, v10 do
                        local machineData = v.MachineData
                        if machineData then
                            local v11 = machineData[v4]
                            if v11 then
                                local craftingItems = v11.CraftingItems
                                if craftingItems then
                                    local v12, v13, v14 = ipairs(craftingItems)
                                    for _, v2 in v12, v13, v14 do
                                        if v2.IsDone == false then
                                            return false
                                        end
                                    end
                                end
                            end
                        end
                    end
                    return true
                end
                function str5()
                    local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                    local data = module:GetData()
                    if not data or not data.CraftingData or not data.CraftingData.GlobalCraftingObjectData then
                        return false
                    end
                    local v9, v10, v11 = pairs(data.CraftingData.GlobalCraftingObjectData)
                    for _, v in v9, v10, v11 do
                        local machineData = v.MachineData
                        if machineData then
                            local v12, v13, v14 = pairs(machineData)
                            for k, v2 in v12, v13, v14 do
                                local craftingItems = v2.CraftingItems
                                if craftingItems then
                                    local v15, v16, v17 = ipairs(craftingItems)
                                    for _, v3 in v15, v16, v17 do
                                        if v3.IsDone == true then
                                            if v3.TimeRemaining == 0 and k then
                                                local v18
                                                if v4 == "GiantBeanstalkEventWorkbench" then
                                                    local tbl8 = {"Claim"}
                                                    local giantCraftingWorkBench = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("CraftingTable", 9000000000):WaitForChild("GiantCraftingWorkBench", 9000000000)
                                                    tbl8[2] = giantCraftingWorkBench
                                                    tbl8[3] = k
                                                    tbl8[4] = 1
                                                    v18 = tbl8
                                                elseif v4 == "AncientTrialsWorkbench" then
                                                    local tbl8 = {"Claim"}
                                                    local craftingTable = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("AncientTrialsModel", 9000000000):WaitForChild("Saved", 9000000000):WaitForChild("CraftingTable", 9000000000)
                                                    tbl8[2] = craftingTable:WaitForChild("AncientTrialsWorkbench", 9000000000)
                                                    tbl8[3] = k
                                                    tbl8[4] = 1
                                                    v18 = tbl8
                                                else
                                                    local tbl8 = {
                                                        "Claim",
                                                        workspace:WaitForChild("NPCS", 9000000000):WaitForChild("CraftingTables", 9000000000):WaitForChild("EventCraftingWorkBench", 9000000000),
                                                    }
                                                    tbl8[3] = k
                                                    tbl8[4] = 1
                                                    v18 = tbl8
                                                end
                                                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("CraftingGlobalObjectService", 9000000000):FireServer(unpack(v18))
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    return false
                end
                function num(instance, arg16, arg17, arg18)
                    local localPlayer = game:GetService("Players").LocalPlayer
                    local character = localPlayer.Character
                    if not character then
                        character = localPlayer.CharacterAdded:Wait()
                    end
                    local humanoid = character:FindFirstChildOfClass("Humanoid")
                    local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                    if not instance then
                        return
                    end
                    local pivot
                    if instance:IsA("Model") then
                        pivot = instance:GetPivot()
                    elseif instance:IsA("BasePart") then
                        pivot = instance.CFrame
                    else
                        return
                    end
                    local cframe = CFrame.new(pivot.Position + pivot.LookVector * 6 + Vector3.new(arg16, arg17, arg18)) * pivot.Rotation
                    humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                    humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
                    humanoidRootPart.CFrame = cframe
                    if humanoid then
                        humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                    end
                    return humanoidRootPart
                end
                local v8 = task.spawn(function()
                    while true do
                        if not tab2 then
                            break
                        end
                        if v4 then
                            str5()
                        end
                        task.wait()
                        if v4 then
                            if v5 then
                                local flag = false
                                if v4 == "AncientTrialsWorkbench" then
                                    local fn3 = function()
                                        local name = "Interaction"
                                        local instance2 = workspace:FindFirstChild(name)
                                        local instance3 = instance2 or workspace
                                        local str6
                                        if instance2 then
                                            name = instance2
                                            local findFirstChild2 = instance2.FindFirstChild
                                            str6 = "AncientTrialsModel"
                                            instance3 = findFirstChild2(name, str6)
                                        end
                                        local instance4 = instance3 or name
                                        local str7
                                        if instance3 then
                                            str6 = instance3
                                            local findFirstChild2 = instance3.FindFirstChild
                                            str7 = "Important"
                                            instance4 = findFirstChild2(str6, str7)
                                        end
                                        local instance5 = instance4 or str6
                                        local str8
                                        if instance4 then
                                            str7 = instance4
                                            local findFirstChild2 = instance4.FindFirstChild
                                            str8 = "TimerBoard"
                                            instance5 = findFirstChild2(str7, str8)
                                        end
                                        local instance6 = instance5 or str7
                                        if instance5 then
                                            str8 = instance5
                                            instance6 = instance5.FindFirstChild(str8, "OpenTimerBillboard")
                                        end
                                        local label = instance6 or str8
                                        if instance6 then
                                            label = instance6:FindFirstChild("Timer")
                                        end
                                        if label then
                                            local contentText = label.ContentText
                                            if not contentText then
                                                contentText = label.Text
                                            end
                                            return typeof(contentText) == "string" and contentText ~= ""
                                        end
                                        return false
                                    end
                                    if not fn3() then
                                        flag = true
                                    end
                                end
                                if not flag then
                                    local localPlayer = game:GetService("Players").LocalPlayer
                                    local character = localPlayer.Character
                                    if not character then
                                        character = localPlayer.CharacterAdded:Wait()
                                    end
                                    local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                                    local cframe = humanoidRootPart.CFrame
                                    local v2 = tbl7[v4]
                                    if v2 then
                                        v2 = tbl7[v4][v5]
                                    end
                                    if not v2 then
                                        warn("[AutoCraft] Recipe data not found")
                                    end
                                    task.wait(0.25)
                                    local v3 = str4()
                                    if v2 then
                                        if v2.Inputs and v3 then
                                            local v9
                                            if v4 == "GiantBeanstalkEventWorkbench" then
                                                local tbl8 = {"SetRecipe"}
                                                local giantCraftingWorkBench = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("CraftingTable", 9000000000):WaitForChild("GiantCraftingWorkBench", 9000000000)
                                                tbl8[2] = giantCraftingWorkBench
                                                tbl8[3] = v4
                                                tbl8[4] = v5
                                                v9 = tbl8
                                            elseif v4 == "AncientTrialsWorkbench" then
                                                num(workspace.Interaction.AncientTrialsModel.Saved.CraftingTable.AncientTrialsWorkbench, 0, 0, 0)
                                                local tbl8 = {"SetRecipe"}
                                                local craftingTable = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("AncientTrialsModel", 9000000000):WaitForChild("Saved", 9000000000):WaitForChild("CraftingTable", 9000000000)
                                                tbl8[2] = craftingTable:WaitForChild("AncientTrialsWorkbench", 9000000000)
                                                tbl8[3] = v4
                                                tbl8[4] = v5
                                                v9 = tbl8
                                                task.wait(0.5)
                                            else
                                                local tbl8 = {
                                                    "SetRecipe",
                                                    workspace:WaitForChild("NPCS", 9000000000):WaitForChild("CraftingTables", 9000000000):WaitForChild("EventCraftingWorkBench", 9000000000),
                                                }
                                                tbl8[3] = v4
                                                tbl8[4] = v5
                                                v9 = tbl8
                                            end
                                            local craftingGlobalObjectService = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("CraftingGlobalObjectService", 9000000000)
                                            local v10, v12, v14, v16, v17, v18, itemData2, v20, v21, v23, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35 = unpack(v9)
                                            craftingGlobalObjectService:FireServer(v10, v12, v14, v16, v17, v18, itemData2, v20, v21, v23, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35)
                                            task.wait(0.25)
                                            local tbl9 = {}
                                            local flag2 = true
                                            local v11, v13, v15 = ipairs(v2.Inputs)
                                            for k, v in v11, v13, v15 do
                                                local itemData = v.ItemData
                                                itemData2 = itemData or itemData2
                                                if itemData then
                                                    itemData2 = itemData.ItemName
                                                end
                                                local itemType = v.ItemType
                                                if itemData2 and itemType then
                                                    local v22 = callback2(itemData2, itemType, tbl9)
                                                    if v22 then
                                                        getgenv2(v22)
                                                        local v24
                                                        if v4 == "GiantBeanstalkEventWorkbench" then
                                                            local tbl10 = {"InputItem"}
                                                            local giantCraftingWorkBench = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("CraftingTable", 9000000000):WaitForChild("GiantCraftingWorkBench", 9000000000)
                                                            tbl10[2] = giantCraftingWorkBench
                                                            tbl10[3] = v4
                                                            tbl10[4] = k
                                                            tbl10[5] = {ItemType = itemType, ItemData = {UUID = v22}}
                                                            v24 = tbl10
                                                        elseif v4 == "AncientTrialsWorkbench" then
                                                            local tbl10 = {"InputItem"}
                                                            local craftingTable = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("AncientTrialsModel", 9000000000):WaitForChild("Saved", 9000000000):WaitForChild("CraftingTable", 9000000000)
                                                            tbl10[2] = craftingTable:WaitForChild("AncientTrialsWorkbench", 9000000000)
                                                            tbl10[3] = v4
                                                            tbl10[4] = k
                                                            tbl10[5] = {ItemType = itemType, ItemData = {UUID = v22}}
                                                            v24 = tbl10
                                                        else
                                                            local tbl10 = {
                                                                "InputItem",
                                                                workspace:WaitForChild("NPCS", 9000000000):WaitForChild("CraftingTables", 9000000000):WaitForChild("EventCraftingWorkBench", 9000000000),
                                                            }
                                                            tbl10[3] = v4
                                                            tbl10[4] = k
                                                            tbl10[5] = {ItemType = itemType, ItemData = {UUID = v22}}
                                                            v24 = tbl10
                                                        end
                                                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("CraftingGlobalObjectService", 9000000000):FireServer(unpack(v24))
                                                        task.wait(0.1)
                                                    else
                                                        warn("[AutoCraft] Missing material:", itemData2, itemType)
                                                        flag2 = false
                                                        break
                                                    end
                                                else
                                                    warn("[AutoCraft] Invalid input data at slot", k)
                                                end
                                            end
                                            task.wait(0.25)
                                            if flag2 then
                                                if v4 == "GiantBeanstalkEventWorkbench" then
                                                    local tbl10 = {"Craft"}
                                                    local giantCraftingWorkBench = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("CraftingTable", 9000000000):WaitForChild("GiantCraftingWorkBench", 9000000000)
                                                    tbl10[2] = giantCraftingWorkBench
                                                    tbl10[3] = v4
                                                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("CraftingGlobalObjectService", 9000000000):FireServer(unpack(tbl10))
                                                elseif v4 == "AncientTrialsWorkbench" then
                                                    local tbl10 = {"Craft"}
                                                    local craftingTable = workspace:WaitForChild("Interaction", 9000000000):WaitForChild("AncientTrialsModel", 9000000000):WaitForChild("Saved", 9000000000):WaitForChild("CraftingTable", 9000000000)
                                                    tbl10[2] = craftingTable:WaitForChild("AncientTrialsWorkbench", 9000000000)
                                                    tbl10[3] = v4
                                                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("CraftingGlobalObjectService", 9000000000):FireServer(unpack(tbl10))
                                                    task.wait(2)
                                                    humanoidRootPart.CFrame = cframe
                                                else
                                                    local tbl10 = {
                                                        "Craft",
                                                        workspace:WaitForChild("NPCS", 9000000000):WaitForChild("CraftingTables", 9000000000):WaitForChild("EventCraftingWorkBench", 9000000000),
                                                    }
                                                    tbl10[3] = v4
                                                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("CraftingGlobalObjectService", 9000000000):FireServer(unpack(tbl10))
                                                end
                                            else
                                                warn("[AutoCraft] Craft cancelled due to missing materials")
                                            end
                                        end
                                    elseif not v3 then
                                    end
                                end
                            end
                        end
                        task.wait(2)
                    end
                    print("[AutoCraft] Thread stopped")
                    tbl3 = nil
                end)
                tbl3 = v8
            else
                tab2 = false
                if tbl3 then
                    tbl3 = nil
                end
            end
        end
        tbl6.Callback = str2
        tbl4(tbl5, tbl6)
        tbl5 = tab
        tbl4 = tab.CreateParagraph
        tbl6 = {}
        tbl6.Title = "Current Crafting:"
        tbl6.Content = "No active crafting"
        tbl4 = tbl4(tbl5, tbl6)
        tbl5 = task
        tbl5 = tbl5.spawn
        function tbl6()
            while true do
                if not task.wait(2) then
                    break
                end
                local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                local data = module:GetData()
                local str4 = ""
                if data then
                    if data.CraftingData then
                        if data.CraftingData.GlobalCraftingObjectData then
                            local v7, v8, v9 = pairs(data.CraftingData.GlobalCraftingObjectData)
                            for _, v in v7, v8, v9 do
                                local machineData = v.MachineData
                                if machineData then
                                    local v10, v11, v12 = pairs(machineData)
                                    for k, v2 in v10, v11, v12 do
                                        local craftingItems = v2.CraftingItems
                                        if craftingItems then
                                            if 0 < #craftingItems then
                                                local v13, v14, v15 = ipairs(craftingItems)
                                                for _, v3 in v13, v14, v15 do
                                                    local recipeId = v3.RecipeId
                                                    if not recipeId then
                                                        recipeId = "Unknown"
                                                    end
                                                    if v3.IsDone then
                                                        if v3.TimeRemaining == 0 then
                                                            str4 = str4 .. ">>>" .. k .. "\n" .. "=>" .. recipeId .. " (Ready To Claim)\n\n"
                                                        end
                                                    else
                                                        local v16 = str4
                                                        local timeRemaining = v3.TimeRemaining
                                                        if not timeRemaining then
                                                            timeRemaining = "?"
                                                        end
                                                        str4 = v16 .. ">>>" .. k .. "\n" .. "=>" .. recipeId .. " (" .. tostring(timeRemaining) .. "s)\n\n"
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
                if str4 == "" then
                    str4 = "No active crafting"
                end
                if tbl4 then
                    tbl4:Set({Title = "Current Crafting:", Content = str4})
                end
            end
        end
        tbl5 = tbl5(tbl6)
        str2 = tab
        tbl6 = tab.CreateDivider
        tbl6(str2)
        str2 = tab
        tbl6 = tab.CreateSection
        tbl6(str2, "Seedpacks/Chests")
        tbl6 = nil
        tab3 = tab
        str2 = tab.CreateToggle
        str2(tab3, {
            Name = "Auto Skip Seedpacks/Chests",
            CurrentValue = false,
            Flag = "autoSkipSeedpacksChests",
            Callback = function(value)
                local v, skip, v2
                if value then
                    if tbl6 then
                        return
                    end
                    v = game
                    v = game.GetService(v, "Players").LocalPlayer.PlayerGui.RollCrate_UI
                    v = v.Frame
                    skip = v.Skip
                    function v2(guiButton)
                        if guiButton then
                            if guiButton:IsA("GuiButton") then
                                firesignal(guiButton.Activated)
                            end
                        end
                    end
                    local function fn2()
                        if v.Visible then
                            v2(skip)
                        end
                    end
                    fn2()
                    tbl6 = v:GetPropertyChangedSignal("Visible"):Connect(fn2)
                elseif tbl6 then
                    local connection = tbl6
                    v = connection
                    connection.Disconnect(v)
                    tbl6 = nil
                end
            end,
        })
        str2 = false
        tab3 = nil
        tab:CreateToggle({
            Name = "Auto Open Held Pack/Chest",
            CurrentValue = false,
            Flag = "autoOpenHeldPackChest",
            Callback = function(value)
                local getgenv2
                str2 = value
                if str2 then
                    if tab3 then
                        return
                    end
                    local now = tick()
                    while true do
                        getgenv2 = getgenv
                        getgenv2 = getgenv2()
                        getgenv2 = getgenv2.ConfigLoaded
                        if getgenv2 then
                            break
                        end
                        getgenv2 = tick
                        getgenv2 = getgenv2()
                        getgenv2 = getgenv2 - now
                        if 10 <= getgenv2 then
                            callback("UI failed to load, please rejoin", "", 5)
                            return
                        end
                        task.wait(0.5)
                    end
                    getgenv2 = task
                    getgenv2 = getgenv2.wait
                    getgenv2(1)
                    getgenv2 = callback
                    getgenv2("Auto Open Held Pack/Chest running", "", 3)
                    function getgenv2()
                        local character = game:GetService("Players").LocalPlayer.Character
                        local instance = character or game
                        if character then
                            instance = character:FindFirstChildOfClass("Tool")
                        end
                        if not instance then
                            return false
                        end
                        return string.find(string.lower(instance.Name), "pack", 1, true) ~= nil
                    end
                    local v = task.spawn(function()
                        while true do
                            if not str2 then
                                break
                            end
                            if getgenv2() then
                                local localPlayer = game:GetService("Players").LocalPlayer
                                local character = localPlayer.Character
                                if not character then
                                    character = localPlayer.CharacterAdded:Wait()
                                end
                                local tool = character:FindFirstChildOfClass("Tool")
                                if tool then
                                    tool:Activate()
                                end
                            end
                            task.wait(1)
                        end
                        tab3 = nil
                    end)
                    tab3 = v
                else
                    str2 = false
                    tab3 = nil
                end
            end,
        })
        tab:CreateDivider()
    end,
}
