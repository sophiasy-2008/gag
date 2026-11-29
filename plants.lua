--[[ ZeroVector Premium Report
  Services: ReplicatedStorage, Players
  Remotes: ReplicatedStorage.GameEvents.Sell_Inventory:FireServer, ReplicatedStorage.GameEvents.Crops.Collect:FireServer, ReplicatedStorage.GameEvents.Remove_Item:FireServer, ReplicatedStorage.GameEvents.Plant_RE:FireServer, ReplicatedStorage.GameEvents.Water_RE:FireServer, ReplicatedStorage.GameEvents.ReclaimerService_RE:FireServer, favoriteItem:FireServer
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
return {
    init = function(arg, callback, window, arg2, arg3, arg4, callback2, callback4, callback3, arg6, arg7, arg8, arg9, arg10)
        local flag3, flag4, callback5, tab2, tab3, tbl3, flag5, v5, tab4, callback6, tbl8, tbl9, tbl10, tbl11, tbl13, tbl15, tbl19, str7, createToggle3, tbl20, tbl21, tbl22, tbl23, tab5, callback7, tbl25, list, tbl26, tbl27, tbl28, callback8, tbl30, tbl31, tbl32, callback9, tbl34, tbl35, tbl36, tbl37, tbl38, tbl39, tbl40, tbl41, tbl42, tbl43, tbl44, tbl45, tbl46, tbl47, tbl48, tab6, tab7, callback10, tbl51
        local createTab = window.CreateTab
        local tab = createTab(window, "Plants", "leaf")
        local instance3 = callback4()
        flag3 = false
        flag4 = false
        local onClientEvent = game:GetService("ReplicatedStorage").GameEvents.Notification.OnClientEvent
        local connect = onClientEvent.Connect
        connect(onClientEvent, function(arg11)
            if typeof(arg11) == "string" then
                if arg11:lower():find("max backpack space! go sell!") then
                    flag3 = true
                    flag4 = true
                end
            end
        end)
        local function fn(name)
            local v, v16, v17 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
            for _, tool in v, v16, v17 do
                if tool:IsA("Tool") then
                    if tool.Name == name then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                        return true
                    end
                end
            end
            return false
        end
        local fn3 = function()
            local module = require(game:GetService("ReplicatedStorage"):WaitForChild("Data"):WaitForChild("EnumRegistry"):WaitForChild("MutationEnums"))
            if typeof(module) ~= "table" then
                return nil
            end
            return module
        end
        local v24 = fn3()
        local fn2 = function(arg11)
            if typeof(arg11) ~= "table" then
                return {}
            end
            local list2 = {}
            local v, v16, v17 = pairs(arg11)
            for k in v, v16, v17 do
                table.insert(list2, tostring(k))
            end
            table.sort(list2)
            return list2
        end
        callback5 = v24
        local v3 = fn2(callback5)
        callback5 = tab.CreateSection
        callback5(tab, "Auto Collect Fruit")
        callback5 = {}
        tab2 = tab
        local createDropdown = tab.CreateDropdown
        local v7 = createDropdown(tab2, {
            Name = "Select Fruit",
            Options = arg9,
            CurrentOption = {},
            MultipleOptions = true,
            Flag = "selectedFruit_autoCollect",
            Callback = function(value)
                callback5 = value
            end,
        })
        tab2 = nil
        local tbl = {
            Name = "Search fruit",
            PlaceholderText = "fruit",
            RemoveTextAfterFocusLost = false,
        }
        function tab3(arg11)
            if tab2 then
                task.cancel(tab2)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v7:Refresh(list2)
                v7:Set(callback5)
            end)
            tab2 = v16
        end
        tbl.Callback = tab3
        tab:CreateInput(tbl)
        local tbl2 = {Name = "Select all fruits"}
        function tab3()
            if arg9 then
                local list2 = {}
                local v16, v17, v18 = ipairs(arg9)
                for _, v in v16, v17, v18 do
                    table.insert(list2, v)
                end
                v7:Set(list2)
            end
        end
        tbl2.Callback = tab3
        tab:CreateButton(tbl2)
        local tbl4 = {Name = "Clear fruit"}
        function tab3()
            v7:Set({})
        end
        tbl4.Callback = tab3
        tab:CreateButton(tbl4)
        local fn4 = function()
            local module = require(game:GetService("ReplicatedStorage"):WaitForChild("Item_Module"))
            local variantNames = module.VariantNames
            if typeof(variantNames) ~= "table" then
                return nil
            end
            local list2 = {}
            local v16, v17, v18 = pairs(variantNames)
            for _, v in v16, v17, v18 do
                if typeof(v) == "string" then
                    table.insert(list2, v)
                end
            end
            return list2
        end
        local v25 = fn4()
        tab3 = tab
        local createDropdown2 = tab.CreateDropdown
        local tbl5 = {Name = "Select Variant"}
        tbl5.Options = v25
        tbl3 = {}
        tbl5.CurrentOption = tbl3
        tbl5.MultipleOptions = true
        tbl5.Flag = "selectedFruitVariant_autoCollect"
        function tbl3(arg11)
        end
        tbl5.Callback = tbl3
        local v8 = createDropdown2(tab3, tbl5)
        tab3 = {}
        tbl3 = tab
        local createDropdown3 = tab.CreateDropdown
        local tbl6 = {Name = "Select Mutation"}
        tbl6.Options = v3
        local tbl12 = {}
        tbl6.CurrentOption = tbl12
        tbl6.MultipleOptions = true
        tbl6.Flag = "selectedFruitMutation_autoCollect"
        tbl6.Callback = function(arg11)
            tab3 = arg11
        end
        local v10 = createDropdown3(tbl3, tbl6)
        tbl3 = nil
        local createInput3 = tab.CreateInput
        local tbl52 = {
            Name = "Search mutation",
            PlaceholderText = "mutation",
            RemoveTextAfterFocusLost = false,
        }
        tbl52.Callback = function(arg11)
            if tbl3 then
                task.cancel(tbl3)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = v3
                else
                    local v17, v18, v19 = ipairs(v3)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v10:Refresh(list2)
                v10:Set(tab3)
            end)
            tbl3 = v16
        end
        createInput3(tab, tbl52)
        local createButton3 = tab.CreateButton
        local tbl53 = {Name = "Select all mutations"}
        tbl53.Callback = function()
            if v3 then
                local list2 = {}
                local v16, v17, v18 = ipairs(v3)
                for _, v in v16, v17, v18 do
                    table.insert(list2, v)
                end
                v10:Set(list2)
            end
        end
        createButton3(tab, tbl53)
        local createButton4 = tab.CreateButton
        local tbl54 = {Name = "Clear mutation"}
        tbl54.Callback = function()
            v10:Set({})
        end
        createButton4(tab, tbl54)
        local createDropdown4 = tab.CreateDropdown
        local tbl55 = {Name = "Below kg or Above kg"}
        local tbl14 = {[1] = "Below", [2] = "Above"}
        tbl55.Options = tbl14
        local tbl16 = {[1] = "Above"}
        tbl55.CurrentOption = tbl16
        tbl55.MultipleOptions = false
        tbl55.Flag = "selectedFruitBelowOrAbove_autoCollect"
        tbl55.Callback = function(arg11) end
        local v11 = createDropdown4(tab, tbl55)
        local createInput4 = tab.CreateInput
        local tbl17 = {
            Name = "KG",
            CurrentValue = "0",
            PlaceholderText = "number",
            RemoveTextAfterFocusLost = false,
            Flag = "autoCollect_kg",
        }
        tbl17.Callback = function(arg11) end
        local v12 = createInput4(tab, tbl17)
        local createInput = tab.CreateInput
        local tbl18 = {
            Name = "Delay to Collect",
            CurrentValue = "0",
            PlaceholderText = "number",
            RemoveTextAfterFocusLost = false,
            Flag = "delayToCollectFruits",
        }
        function flag5(arg11)
        end
        tbl18.Callback = flag5
        local v26 = createInput(tab, tbl18)
        local function fn8(name)
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            local npc = workspace:WaitForChild("NPCS"):WaitForChild(name)
            local cframe
            if npc.PrimaryPart then
                cframe = npc.PrimaryPart.CFrame
            else
                cframe = npc:GetPivot()
            end
            humanoidRootPart.CFrame = cframe + (cframe.LookVector * 6 + Vector3.new(0, 4, 0))
            return humanoidRootPart
        end
        local function fn9()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            local cframe = humanoidRootPart.CFrame
            fn8("Steven")
            task.wait(1)
            local v = pcall(function()
                local tbl57 = {}
                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Sell_Inventory", 9000000000):FireServer(unpack(tbl57))
            end)
            if v then
                task.wait(0.5)
                humanoidRootPart.CFrame = cframe
            end
        end
        flag5 = false
        v5 = nil
        tab4 = tab
        local createToggle = tab.CreateToggle
        callback6 = {}
        callback6.Name = "Auto Sell All fruits When Full"
        callback6.CurrentValue = false
        callback6.Flag = "autoSellWhenFull"
        function tbl8(arg11)
            flag5 = arg11
            if flag5 then
                if v5 then
                    return
                end
                local v = task.spawn(function()
                    while true do
                        if not flag5 then
                            break
                        end
                        if flag4 then
                            flag4 = false
                            fn9()
                        end
                        task.wait(2)
                    end
                    v5 = nil
                end)
                v5 = v
            else
                flag5 = false
                if v5 then
                    v5 = nil
                end
            end
        end
        callback6.Callback = tbl8
        createToggle(tab4, callback6)
        tab4 = tab
        local createToggle2 = tab.CreateToggle
        callback6 = {}
        callback6.Name = "Stop collect when full"
        callback6.CurrentValue = false
        callback6.Flag = "stopCollectWhenFull"
        function tbl8(arg11)
        end
        callback6.Callback = tbl8
        local v13 = createToggle2(tab4, callback6)
        callback6 = tab
        tab4 = tab.CreateParagraph
        tbl8 = {}
        tbl8.Title = "Rest Collect:"
        tbl8.Content = "Set duration for collection and set delay for next collection. Set 0 or blank if you don't want to use delays. Example: 30sec duration and 30sec delay. It will collect fruits for 30seconds, then stop collect for 30seconds, and then go back to collection again"
        tab4(callback6, tbl8)
        tab4 = nil
        tbl8 = tab
        callback6 = tab.CreateInput
        tbl9 = {}
        tbl9.Name = "Collect Duration"
        tbl9.CurrentValue = ""
        tbl9.PlaceholderText = "seconds"
        tbl9.RemoveTextAfterFocusLost = false
        tbl9.Flag = "collectDuration"
        function tbl10(arg11)
            local num = tonumber(arg11)
            if num then
                tab4 = num
            else
                tab4 = 0
            end
        end
        tbl9.Callback = tbl10
        callback6(tbl8, tbl9)
        callback6 = nil
        tbl9 = tab
        tbl8 = tab.CreateInput
        tbl10 = {}
        tbl10.Name = "Next Collect Delay"
        tbl10.CurrentValue = ""
        tbl10.PlaceholderText = "seconds"
        tbl10.RemoveTextAfterFocusLost = false
        tbl10.Flag = "collectDelay"
        tbl10.Callback = function(arg11)
            local num = tonumber(arg11)
            if num then
                callback6 = num
            else
                callback6 = 0
            end
        end
        tbl8(tbl9, tbl10)
        tbl8 = false
        tbl9 = nil
        tbl10 = tab.CreateToggle
        tbl11 = {}
        tbl11.Name = "Auto Collect Fruit"
        tbl11.CurrentValue = false
        tbl11.Flag = "autoCollectFruit"
        tbl11.Callback = function(arg11)
            local v16, getgenv3, getgenv4, getgenv5, getgenv6, num, getgenv2, callback11, str10, callback12
            tbl8 = arg11
            v16 = tbl8
            if v16 then
                flag3 = false
                v16 = tbl9
                if v16 then
                    return
                end
                v16 = nil
                getgenv3 = nil
                getgenv4 = nil
                getgenv5 = nil
                num = nil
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
                        callback11 = callback
                        str10 = "Auto collect fruits failed to load, please rejoin"
                        callback12 = ""
                        callback11(str10, callback12, 5)
                        break
                    end
                    callback11 = task
                    callback11 = callback11.wait
                    str10 = 0.5
                    callback11(str10)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = typeof
                callback11 = v16
                getgenv2 = getgenv2(callback11)
                if getgenv2 ~= "table" or not v16 then
                    getgenv2 = {}
                    v16 = getgenv2
                end
                getgenv2 = v8
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v8
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv3 = getgenv2 or getgenv3
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        getgenv3 = getgenv2
                    end
                end
                getgenv2 = v10
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v10
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv4 = getgenv2 or getgenv4
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        getgenv4 = getgenv2
                    end
                end
                getgenv2 = v11
                getgenv5 = getgenv2 or getgenv5
                if getgenv2 then
                    getgenv2 = v11
                    getgenv5 = getgenv2.CurrentOption
                end
                getgenv2 = tonumber
                callback11 = v12
                if callback11 then
                    callback11 = tonumber
                    str10 = v12
                    str10 = str10.CurrentValue
                    callback11 = callback11(str10)
                end
                getgenv2 = getgenv2(callback11)
                getgenv6 = getgenv2
                getgenv2 = typeof
                callback11 = num
                getgenv2 = getgenv2(callback11)
                if getgenv2 ~= "number" or not num then
                    num = 0
                end
                getgenv2 = #getgenv3
                if getgenv2 == 0 then
                    getgenv2 = {}
                    callback11 = nil
                    getgenv2[1] = callback11
                    getgenv3 = getgenv2
                end
                getgenv2 = #getgenv4
                if getgenv2 == 0 then
                    getgenv2 = {}
                    callback11 = nil
                    getgenv2[1] = callback11
                    getgenv4 = getgenv2
                end
                function getgenv2(arg12, arg13)
                    if not arg13 or #arg13 == 0 or arg13[1] == nil then
                        return true
                    end
                    local v27, v28, v29 = ipairs(arg13)
                    for _, v in v27, v28, v29 do
                        if arg12:GetAttribute(v) then
                            return true
                        end
                    end
                    return false
                end
                function callback11(instance, arg12)
                    if not arg12 or #arg12 == 0 or arg12[1] == nil then
                        return true
                    end
                    local variant = instance:FindFirstChild("Variant")
                    if not variant then
                        return false
                    end
                    local v27, v28, v29 = ipairs(arg12)
                    for _, v in v27, v28, v29 do
                        if variant.Value == v then
                            return true
                        end
                    end
                    return false
                end
                function str10(instance, arg12, arg13)
                    if not instance then
                        return false
                    end
                    if not arg12 or #arg12 == 0 then
                        return true
                    end
                    if not arg13 then
                        return false
                    end
                    local weight = instance:FindFirstChild("Weight")
                    if not weight then
                        return false
                    end
                    local num4 = tonumber(weight.Value)
                    if not num4 then
                        return false
                    end
                    local v = arg12[1]
                    if v == "Above" then
                        return arg13 < num4
                    elseif v == "Below" then
                        return arg13 > num4
                    else
                        return false
                    end
                end
                callback12 = os
                callback12 = callback12.clock
                callback12 = callback12()
                local v22 = task.spawn(function()
                    while true do
                        if not tbl8 then
                            break
                        end
                        if instance3 then
                            local num4 = 3
                            local waitForChild = instance3.WaitForChild
                            local str12 = "Important"
                            local instance4 = waitForChild(instance3, str12, num4)
                            local instance5 = instance4 or instance3
                            if instance4 then
                                str12 = instance4
                                instance5 = instance4.WaitForChild(str12, "Plants_Physical", num4)
                            end
                            do
                                local skipped = false
                                if instance5 then
                                    str12 = instance5:GetChildren()
                                    if str12 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    str12 = {}
                                end
                            end
                            local v28, v29, v30 = ipairs(str12)
                            for _, instance in v28, v29, v30 do
                                local v31 = instance:IsA("Model")
                                if v31 or instance:IsA("Folder") then
                                    local fruits = instance:FindFirstChild("Fruits")
                                    if fruits then
                                        local v32, v33, v34 = ipairs(fruits:GetChildren())
                                        for _, model in v32, v33, v34 do
                                            if not tbl8 then
                                                break
                                            end
                                            local name = model.Name
                                            local v35 = callback11(model, getgenv3)
                                            local v36 = getgenv2(model, getgenv4)
                                            local v37 = str10(model, getgenv5, getgenv6)
                                            local isMatch = #v16 == 0
                                            if not isMatch then
                                                local v38, v39, v40 = ipairs(v16)
                                                for _, v in v38, v39, v40 do
                                                    if v == name or "Easter " .. v == name then
                                                        isMatch = true
                                                        break
                                                    end
                                                end
                                            end
                                            if isMatch and v35 and v36 and v37 then
                                                if flag3 then
                                                    if v13.CurrentValue == true then
                                                        task.wait(10)
                                                        flag3 = false
                                                    end
                                                end
                                                if tab4 then
                                                    if callback6 then
                                                        if 0 < tab4 then
                                                            if 0 < callback6 then
                                                                if os.clock() - callback12 >= tab4 then
                                                                    callback("Resting collect: " .. tostring(callback6), "", callback6)
                                                                    task.wait(callback6)
                                                                    callback12 = os.clock()
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                                if model:IsA("Model") then
                                                    local tbl57 = {{model}}
                                                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Crops", 5):WaitForChild("Collect", 5):FireServer(unpack(tbl57))
                                                end
                                                task.wait(num)
                                            end
                                        end
                                    else
                                        local name = instance.Name
                                        local v = callback11(instance, getgenv3)
                                        local v32 = getgenv2(instance, getgenv4)
                                        local v33 = str10(instance, getgenv5, getgenv6)
                                        if #v16 == 0 and v and v32 and v33 then
                                            if flag3 then
                                                if v13.CurrentValue == true then
                                                    task.wait(60)
                                                    flag3 = false
                                                end
                                            end
                                            if instance:IsA("Model") then
                                                local tbl57 = {{instance}}
                                                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Crops", 5):WaitForChild("Collect", 5):FireServer(unpack(tbl57))
                                                task.wait(num)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(0.05)
                    end
                    tbl9 = nil
                end)
                tbl9 = v22
            else
                tbl8 = false
                v16 = nil
                tbl9 = v16
            end
        end
        tbl10(tab, tbl11)
        tbl10 = tab.CreateDivider
        tbl10(tab)
        tbl10 = tab.CreateSection
        tbl10(tab, "Auto Shovel Fruit")
        tbl10 = {}
        tbl11 = tab
        local createDropdown5 = tab.CreateDropdown
        local tbl49 = {Name = "Select Fruit"}
        tbl49.Options = arg9
        tbl13 = {}
        tbl49.CurrentOption = tbl13
        tbl49.MultipleOptions = true
        tbl49.Flag = "selectedFruit_autoShovel"
        function tbl13(arg11)
            tbl10 = arg11
        end
        tbl49.Callback = tbl13
        local v23 = createDropdown5(tbl11, tbl49)
        tbl11 = nil
        tbl13 = tab
        local createInput5 = tab.CreateInput
        local tbl58 = {
            Name = "Search fruit",
            PlaceholderText = "fruit",
            RemoveTextAfterFocusLost = false,
        }
        function tbl15(arg11)
            if tbl11 then
                task.cancel(tbl11)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v23:Refresh(list2)
                v23:Set(tbl10)
            end)
            tbl11 = v16
        end
        tbl58.Callback = tbl15
        createInput5(tbl13, tbl58)
        tbl13 = tab
        local createButton5 = tab.CreateButton
        local tbl59 = {Name = "Select all fruits"}
        function tbl15()
            if arg9 then
                local list2 = {}
                local v16, v17, v18 = ipairs(arg9)
                for _, v in v16, v17, v18 do
                    table.insert(list2, v)
                end
                v23:Set(list2)
            end
        end
        tbl59.Callback = tbl15
        createButton5(tbl13, tbl59)
        tbl13 = tab
        local createButton6 = tab.CreateButton
        local tbl60 = {Name = "Clear fruit"}
        function tbl15()
            v23:Set({})
        end
        tbl60.Callback = tbl15
        createButton6(tbl13, tbl60)
        tbl13 = tab
        local createDropdown6 = tab.CreateDropdown
        local tbl61 = {Name = "Select Variant"}
        tbl61.Options = v25
        tbl15 = {}
        tbl61.CurrentOption = tbl15
        tbl61.MultipleOptions = true
        tbl61.Flag = "selectedFruitVariant_autoShovel"
        function tbl15()
        end
        tbl61.Callback = tbl15
        local v41 = createDropdown6(tbl13, tbl61)
        tbl13 = {}
        tbl15 = tab
        local createDropdown7 = tab.CreateDropdown
        local tbl62 = {Name = "Select Mutation"}
        tbl62.Options = v3
        local tbl63 = {}
        tbl62.CurrentOption = tbl63
        tbl62.MultipleOptions = true
        tbl62.Flag = "selectedFruitMutation_autoShovel"
        tbl62.Callback = function(arg11)
            tbl13 = arg11
        end
        local v42 = createDropdown7(tbl15, tbl62)
        tbl15 = nil
        local createInput6 = tab.CreateInput
        local tbl64 = {
            Name = "Search Mutation",
            PlaceholderText = "mutation",
            RemoveTextAfterFocusLost = false,
        }
        function tbl19(arg11)
            if tbl15 then
                task.cancel(tbl15)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = v3
                else
                    local v17, v18, v19 = ipairs(v3)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v42:Refresh(list2)
                v42:Set(tbl13)
            end)
            tbl15 = v16
        end
        tbl64.Callback = tbl19
        createInput6(tab, tbl64)
        local createButton7 = tab.CreateButton
        local tbl65 = {Name = "Select all mutations"}
        function tbl19()
            if v3 then
                local list2 = {}
                local v16, v17, v18 = ipairs(v3)
                for _, v in v16, v17, v18 do
                    table.insert(list2, v)
                end
                v42:Set(list2)
            end
        end
        tbl65.Callback = tbl19
        createButton7(tab, tbl65)
        local createButton8 = tab.CreateButton
        local tbl66 = {Name = "Clear Mutation"}
        function tbl19()
            v42:Set({})
        end
        tbl66.Callback = tbl19
        createButton8(tab, tbl66)
        local createDropdown8 = tab.CreateDropdown
        local tbl67 = {Name = "Below kg or Above kg"}
        tbl19 = {}
        tbl19[1] = "Below"
        tbl19[2] = "Above"
        tbl67.Options = tbl19
        tbl19 = {}
        tbl19[1] = "Below"
        tbl67.CurrentOption = tbl19
        tbl67.MultipleOptions = false
        tbl67.Flag = "selectedFruitKGMode_autoShovel"
        function tbl19()
        end
        tbl67.Callback = tbl19
        local v43 = createDropdown8(tab, tbl67)
        local createInput7 = tab.CreateInput
        tbl19 = {}
        tbl19.Name = "KG"
        tbl19.CurrentValue = ""
        tbl19.PlaceholderText = "number"
        tbl19.RemoveTextAfterFocusLost = false
        tbl19.Flag = "selectedFruitKG_autoShovel"
        function str7()
        end
        tbl19.Callback = str7
        local v44 = createInput7(tab, tbl19)
        tbl19 = tab
        local createInput8 = tab.CreateInput
        str7 = {}
        str7.Name = "Shovel Delay (sec)"
        str7.CurrentValue = "0"
        str7.PlaceholderText = "number"
        str7.RemoveTextAfterFocusLost = false
        str7.Flag = "autoShovelDelay"
        function createToggle3()
        end
        str7.Callback = createToggle3
        local v45 = createInput8(tbl19, str7)
        tbl19 = false
        str7 = nil
        createToggle3 = tab.CreateToggle
        tbl20 = {}
        tbl20.Name = "Auto Shovel Fruit"
        tbl20.CurrentValue = false
        tbl20.Flag = "autoShovelFruit"
        tbl20.Callback = function(arg11)
            local v16, getgenv7, getgenv8, getgenv9, getgenv10, getgenv2, callback13, str10, str11, num, v22
            tbl19 = arg11
            v16 = tbl19
            if v16 then
                v16 = str7
                if v16 then
                    return
                end
                v16 = nil
                getgenv7 = nil
                getgenv8 = nil
                getgenv9 = nil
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
                        callback13 = callback
                        str10 = "Plants tab UI failed to load, please rejoin"
                        str11 = ""
                        num = 5
                        callback13(str10, str11, num)
                        break
                    end
                    callback13 = task
                    callback13 = callback13.wait
                    str10 = 0.5
                    callback13(str10)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                callback13 = 3
                getgenv2(callback13)
                getgenv2 = v23
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v23
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                v16 = getgenv2 or v16
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        v16 = getgenv2
                    end
                end
                getgenv2 = v41
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v41
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv7 = getgenv2 or getgenv7
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        getgenv7 = getgenv2
                    end
                end
                getgenv2 = v42
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v42
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv8 = getgenv2 or getgenv8
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        getgenv8 = getgenv2
                    end
                end
                getgenv2 = v43
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v43
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv9 = getgenv2 or getgenv9
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        callback13 = "Below"
                        getgenv2[1] = callback13
                        getgenv9 = getgenv2
                    end
                end
                getgenv2 = tonumber
                callback13 = v44
                if callback13 then
                    callback13 = v44
                    callback13 = callback13.CurrentValue
                end
                getgenv2 = getgenv2(callback13)
                getgenv10 = getgenv2
                getgenv2 = typeof
                callback13 = v16
                getgenv2 = getgenv2(callback13)
                do
                    local skipped = false
                    if getgenv2 == "table" then
                        getgenv2 = #v16
                        if getgenv2 ~= 0 then
                            skipped = true
                        end
                    end
                    if not skipped then
                        getgenv2 = callback
                        callback13 = "Please select at least one fruit"
                        str10 = ""
                        str11 = 5
                        getgenv2(callback13, str10, str11)
                        getgenv2 = false
                        tbl19 = getgenv2
                        return
                    end
                end
                if not getgenv10 then
                    getgenv2 = callback
                    callback13 = "Please enter a valid KG value"
                    str10 = ""
                    str11 = 5
                    getgenv2(callback13, str10, str11)
                    getgenv2 = false
                    tbl19 = getgenv2
                    return
                end
                getgenv2 = tonumber
                callback13 = v45
                if callback13 then
                    callback13 = v45
                    callback13 = callback13.CurrentValue
                end
                getgenv2 = getgenv2(callback13)
                if not getgenv2 then
                    getgenv2 = 0
                end
                function callback13(arg12, arg13)
                    if not arg13 or #arg13 == 0 or arg13[1] == nil then
                        return true
                    end
                    local v28, v29, v30 = ipairs(arg13)
                    for _, v in v28, v29, v30 do
                        if arg12:GetAttribute(v) then
                            return true
                        end
                    end
                    return false
                end
                function str10(instance, arg12)
                    if not arg12 or #arg12 == 0 or arg12[1] == nil then
                        return true
                    end
                    local variant = instance:FindFirstChild("Variant")
                    if not variant then
                        return false
                    end
                    local v28, v29, v30 = ipairs(arg12)
                    for _, v in v28, v29, v30 do
                        if variant.Value == v then
                            return true
                        end
                    end
                    return false
                end
                function str11(instance, arg12, arg13)
                    if not (instance and arg12) or not arg13 then
                        return false
                    end
                    local weight = instance:FindFirstChild("Weight")
                    if not weight then
                        return false
                    end
                    local num3 = tonumber(weight.Value)
                    if not num3 then
                        return false
                    end
                    if arg12[1] == "Above" then
                        return arg13 < num3
                    end
                    return arg13 > num3
                end
                function num(arg12)
                    return arg12:GetAttribute("Favorited") == true
                end
                function v22(instance2)
                    local v, v28, v29 = ipairs(instance2:GetChildren())
                    for _, instance in v, v28, v29 do
                        if tonumber(instance.Name) then
                            return instance
                        end
                    end
                    return nil
                end
                local v27 = task.spawn(function()
                    while true do
                        if not tbl19 then
                            break
                        end
                        if instance3 then
                            local important = instance3:FindFirstChild("Important")
                            if important then
                                local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                if plantsPhysical then
                                    local v28, v29, v30 = ipairs(plantsPhysical:GetChildren())
                                    for _, instance in v28, v29, v30 do
                                        if not tbl19 then
                                            break
                                        end
                                        local v31 = instance:IsA("Model")
                                        if v31 or instance:IsA("Folder") then
                                            local fruits = instance:FindFirstChild("Fruits")
                                            if fruits then
                                                local v32, v33, v34 = ipairs(fruits:GetChildren())
                                                for _, instance2 in v32, v33, v34 do
                                                    if not tbl19 then
                                                        break
                                                    end
                                                    local flag = false
                                                    local v35, v36, v37 = ipairs(v16)
                                                    for _, v in v35, v36, v37 do
                                                        local name = instance2.Name
                                                        if v == name or "Easter " .. v == instance2.Name then
                                                            flag = true
                                                            break
                                                        end
                                                    end
                                                    if flag then
                                                        if str10(instance2, getgenv7) then
                                                            if callback13(instance2, getgenv8) then
                                                                if str11(instance2, getgenv9, getgenv10) then
                                                                    if not num(instance2) then
                                                                        fn("Shovel [Destroy Plants]")
                                                                        task.wait()
                                                                        local v = v22(instance2)
                                                                        if v then
                                                                            game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Remove_Item", 5):FireServer(v)
                                                                            task.wait(getgenv2)
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                local flag = false
                                                local v32, v33, v34 = ipairs(v16)
                                                for _, name2 in v32, v33, v34 do
                                                    if name2 == fruit.Name or "Easter " .. name2 == fruit.Name then
                                                        flag = true
                                                        break
                                                    end
                                                end
                                                if flag then
                                                    if str10(instance, getgenv7) then
                                                        if callback13(instance, getgenv8) then
                                                            if str11(instance, getgenv9, getgenv10) then
                                                                if not num(instance) then
                                                                    fn("Shovel [Destroy Plants]")
                                                                    task.wait()
                                                                    local v = v22(instance)
                                                                    if v then
                                                                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Remove_Item", 5):FireServer(v)
                                                                        task.wait(getgenv2)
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
                            end
                        end
                        task.wait(math.max(getgenv2, 0.05))
                    end
                    str7 = nil
                end)
                str7 = v27
            else
                tbl19 = false
                v16 = nil
                str7 = v16
            end
        end
        createToggle3(tab, tbl20)
        createToggle3 = tab.CreateDivider
        createToggle3(tab)
        createToggle3 = tab.CreateSection
        createToggle3(tab, "Fruit ESP")
        createToggle3 = {}
        tbl20 = tab
        local createDropdown9 = tab.CreateDropdown
        local tbl56 = {Name = "Select Fruit", Options = arg9}
        tbl21 = {}
        tbl56.CurrentOption = tbl21
        tbl56.MultipleOptions = true
        tbl56.Flag = "selectedFruit_ESP"
        function tbl21(arg11)
            createToggle3 = arg11
        end
        tbl56.Callback = tbl21
        local v46 = createDropdown9(tbl20, tbl56)
        tbl20 = nil
        tbl21 = tab
        local createInput2 = tab.CreateInput
        tbl22 = {}
        tbl22.Name = "Search Fruit"
        tbl22.PlaceholderText = "plant"
        tbl22.RemoveTextAfterFocusLost = false
        function tbl23(arg11)
            if tbl20 then
                task.cancel(tbl20)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v46:Refresh(list2)
                v46:Set(createToggle3)
            end)
            tbl20 = v16
        end
        tbl22.Callback = tbl23
        createInput2(tbl21, tbl22)
        tbl21 = tab
        local createButton = tab.CreateButton
        tbl22 = {}
        tbl22.Name = "Select All"
        function tbl23()
            if #arg9 == 0 then
                return
            end
            v46:Set(arg9)
            createToggle3 = arg9
        end
        tbl22.Callback = tbl23
        createButton(tbl21, tbl22)
        tbl21 = tab
        local createButton2 = tab.CreateButton
        tbl22 = {}
        tbl22.Name = "Clear"
        function tbl23()
            v46:Set({})
            createToggle3 = {}
        end
        tbl22.Callback = tbl23
        createButton2(tbl21, tbl22)
        tbl21 = function()
            local module = require(game:GetService("ReplicatedStorage").Modules.GardenGuideModules.DataModules.GGData)
            local tbl57 = {}
            local list2 = {}
            if module.Mutation then
                if module.Mutation.Data then
                    local v16, v17, v18 = pairs(module.Mutation.Data)
                    for k, v in v16, v17, v18 do
                        table.insert(list2, k)
                        local color = v.Color
                        if color then
                            local num = math.floor(color.R * 255)
                            local num2 = math.floor(color.G * 255)
                            local num3 = math.floor(color.B * 255)
                            tbl57[k] = {
                                R = num,
                                G = num2,
                                B = num3,
                                Hex = string.format("#%02X%02X%02X", num, num2, num3),
                                Original = color,
                            }
                        else
                            tbl57[k] = {R = 0, G = 0, B = 0, Hex = "#000000", Original = nil}
                        end
                    end
                end
            end
            table.sort(list2)
            return tbl57, list2
        end
        tbl21, tbl22 = tbl21()
        tbl23 = {}
        tab5 = tab
        local createDropdown10 = tab.CreateDropdown
        callback7 = {}
        callback7.Name = "Select Mutations"
        callback7.Options = tbl22
        tbl25 = {}
        callback7.CurrentOption = tbl25
        callback7.MultipleOptions = true
        callback7.Flag = "dropdownSelectedMutationsForFruitESP"
        function tbl25(arg11)
            tbl23 = arg11
        end
        callback7.Callback = tbl25
        local v47 = createDropdown10(tab5, callback7)
        tab5 = nil
        tbl25 = tab
        callback7 = tab.CreateInput
        list = {}
        list.Name = "Search Mutation"
        list.PlaceholderText = "mutation"
        list.RemoveTextAfterFocusLost = false
        list.Callback = function(arg11)
            if tab5 then
                task.cancel(tab5)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = tbl22
                else
                    local v17, v18, v19 = ipairs(tbl22)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v47:Refresh(list2)
                v47:Set(tbl23)
            end)
            tab5 = v16
        end
        callback7(tbl25, list)
        tbl25 = tab
        callback7 = tab.CreateButton
        list = {}
        list.Name = "Clear"
        list.Callback = function()
            v47:Set({})
            tbl23 = {}
        end
        callback7(tbl25, list)
        callback7 = false
        tbl25 = nil
        list = tab.CreateToggle
        tbl26 = {}
        tbl26.Name = "Fruit ESP"
        tbl26.CurrentValue = false
        tbl26.Flag = "fruitESP"
        function tbl27(arg11)
            callback7 = arg11
            if callback7 then
                if tbl25 then
                    return
                end
                callback("Fruit ESP enabled", "", 3)
                local v16 = task.spawn(function()
                    while true do
                        if not callback7 then
                            break
                        end
                        if instance3 then
                            if 0 < #createToggle3 then
                                local important = instance3:FindFirstChild("Important")
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v17, v18, v19 = ipairs(plantsPhysical:GetChildren())
                                        for _, instance in v17, v18, v19 do
                                            local v20 = instance:IsA("Model")
                                            if v20 or instance:IsA("Folder") then
                                                local fruits = instance:FindFirstChild("Fruits")
                                                local list2 = {}
                                                if fruits then
                                                    local v21, v27, v29 = ipairs(fruits:GetChildren())
                                                    for _, v in v21, v27, v29 do
                                                        table.insert(list2, v)
                                                    end
                                                else
                                                    table.insert(list2, instance)
                                                end
                                                local v22, v28, v30 = ipairs(list2)
                                                for _, character in v22, v28, v30 do
                                                    local fruitESPBillboard = character:FindFirstChild("FruitESP_Billboard")
                                                    local flag = true
                                                    if 0 < #tbl23 then
                                                        flag = false
                                                        local v21, v27, v29 = pairs(character:GetAttributes())
                                                        for k, v in v21, v27, v29 do
                                                            if v == true then
                                                                if table.find(tbl23, k) then
                                                                    flag = true
                                                                    break
                                                                end
                                                            end
                                                        end
                                                        if not flag then
                                                            local variant = character:FindFirstChild("Variant")
                                                            if variant then
                                                                if variant:IsA("StringValue") then
                                                                    if table.find(tbl23, variant.Value) then
                                                                        flag = true
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                    local fruitESPBillboard2 = character:FindFirstChild("FruitESP_Billboard")
                                                    if table.find(createToggle3, instance.Name) and flag then
                                                        local weight = character:FindFirstChild("Weight")
                                                        if weight then
                                                            if weight:IsA("NumberValue") then
                                                                if not fruitESPBillboard2 then
                                                                    local billboardGui = Instance.new("BillboardGui")
                                                                    billboardGui.Name = "FruitESP_Billboard"
                                                                    billboardGui.Size = UDim2.new(0, 120, 0, 40)
                                                                    billboardGui.AlwaysOnTop = true
                                                                    billboardGui.StudsOffset = Vector3.new(0, 5, 0)
                                                                    billboardGui.Parent = character
                                                                    local textLabel = Instance.new("TextLabel")
                                                                    textLabel.Size = UDim2.new(1, 0, 1, 0)
                                                                    textLabel.BackgroundTransparency = 1
                                                                    textLabel.TextColor3 = Color3.fromRGB(255, 165, 0)
                                                                    textLabel.TextStrokeTransparency = 0
                                                                    textLabel.TextScaled = false
                                                                    textLabel.TextSize = 14
                                                                    textLabel.Font = Enum.Font.SourceSansBold
                                                                    textLabel.RichText = true
                                                                    textLabel.Parent = billboardGui
                                                                end
                                                                local fruitESPBillboard3 = character:FindFirstChild("FruitESP_Billboard")
                                                                if fruitESPBillboard3 then
                                                                    local textLabel = fruitESPBillboard3:FindFirstChildOfClass("TextLabel")
                                                                    if textLabel then
                                                                        local text = tostring(math.floor(weight.Value * 100) / 100) .. "kg"
                                                                        local str10 = ""
                                                                        local num = 0
                                                                        local variant = character:FindFirstChild("Variant")
                                                                        if variant then
                                                                            if variant:IsA("StringValue") then
                                                                                if variant.Value ~= "Normal" then
                                                                                    str10 = '<font color="rgb(255,255,255)">[' .. variant.Value .. "]</font> "
                                                                                    num = num + 1
                                                                                end
                                                                            end
                                                                        end
                                                                        local v21, v27, v29 = pairs(character:GetAttributes())
                                                                        for k, v in v21, v27, v29 do
                                                                            if v == true then
                                                                                if tbl21[k] then
                                                                                    local v31 = tbl21[k]
                                                                                    num = num + 1
                                                                                    str10 = str10 .. '<font color="rgb(' .. v31.R .. "," .. v31.G .. "," .. v31.B .. ')">[' .. k .. "]</font> "
                                                                                    if num % 10 == 0 then
                                                                                        str10 = str10 .. "\n"
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                        if str10 ~= "" then
                                                                            textLabel.Text = instance.Name .. "\n" .. text .. "\n" .. str10 .. ' <font color="rgb(255,0,0)">= ' .. num .. "</font>"
                                                                        else
                                                                            textLabel.Text = instance.Name .. "\n" .. text
                                                                        end
                                                                    end
                                                                    local primaryPart = character.PrimaryPart
                                                                    if not primaryPart then
                                                                        primaryPart = character:FindFirstChildWhichIsA("BasePart")
                                                                    end
                                                                    if primaryPart then
                                                                        fruitESPBillboard3.Adornee = primaryPart
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    elseif fruitESPBillboard2 then
                                                        fruitESPBillboard2:Destroy()
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(1)
                    end
                    tbl25 = nil
                end)
                tbl25 = v16
            else
                callback7 = false
                if instance3 then
                    local important = instance3:FindFirstChild("Important")
                    if important then
                        local plantsPhysical = important:FindFirstChild("Plants_Physical")
                        if plantsPhysical then
                            local v16, v17, v18 = ipairs(plantsPhysical:GetChildren())
                            for _, instance in v16, v17, v18 do
                                local fruits = instance:FindFirstChild("Fruits")
                                local list2 = {}
                                if fruits then
                                    local v19, v21, v27 = ipairs(fruits:GetChildren())
                                    for _, v in v19, v21, v27 do
                                        table.insert(list2, v)
                                    end
                                else
                                    table.insert(list2, instance)
                                end
                                local v20, v22, v28 = ipairs(list2)
                                for _, instance2 in v20, v22, v28 do
                                    local fruitESPBillboard = instance2:FindFirstChild("FruitESP_Billboard")
                                    if fruitESPBillboard then
                                        fruitESPBillboard:Destroy()
                                    end
                                end
                            end
                        end
                    end
                end
                if tbl25 then
                    tbl25 = nil
                end
            end
        end
        tbl26.Callback = tbl27
        list(tab, tbl26)
        list = tab.CreateDivider
        list(tab)
        list = tab.CreateSection
        list(tab, "Plant/Tree ESP")
        list = {}
        tbl26 = tab
        local createDropdown11 = tab.CreateDropdown
        tbl27 = {}
        tbl27.Name = "Select Plant"
        tbl27.Options = arg9
        tbl28 = {}
        tbl27.CurrentOption = tbl28
        tbl27.MultipleOptions = true
        tbl27.Flag = "selectedPlant_ESP"
        function tbl28(arg11)
            list = arg11
        end
        tbl27.Callback = tbl28
        local v48 = createDropdown11(tbl26, tbl27)
        tbl26 = nil
        tbl28 = tab
        tbl27 = tab.CreateInput
        callback8 = {}
        callback8.Name = "Search Plant"
        callback8.PlaceholderText = "plant"
        callback8.RemoveTextAfterFocusLost = false
        callback8.Callback = function(arg11)
            if tbl26 then
                task.cancel(tbl26)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v48:Refresh(list2)
                v48:Set(list)
            end)
            tbl26 = v16
        end
        tbl27(tbl28, callback8)
        tbl28 = tab
        tbl27 = tab.CreateButton
        callback8 = {}
        callback8.Name = "Select All"
        callback8.Callback = function()
            if #arg9 == 0 then
                return
            end
            v48:Set(arg9)
            list = arg9
        end
        tbl27(tbl28, callback8)
        tbl28 = tab
        tbl27 = tab.CreateButton
        callback8 = {}
        callback8.Name = "Clear"
        callback8.Callback = function()
            v48:Set({})
            list = {}
        end
        tbl27(tbl28, callback8)
        tbl27 = false
        tbl28 = nil
        callback8 = tab.CreateToggle
        tbl30 = {}
        tbl30.Name = "Tree ESP"
        tbl30.CurrentValue = false
        tbl30.Flag = "treeESP"
        function tbl31(arg11)
            tbl27 = arg11
            if tbl27 then
                if tbl28 then
                    return
                end
                callback("Tree ESP enabled", "", 3)
                local v = task.spawn(function()
                    while true do
                        if not tbl27 then
                            break
                        end
                        if instance3 then
                            if 0 < #list then
                                local important = instance3:FindFirstChild("Important")
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v16, v17, v18 = ipairs(plantsPhysical:GetChildren())
                                        for _, character in v16, v17, v18 do
                                            local v19 = character:IsA("Model")
                                            if v19 or character:IsA("Folder") then
                                                local treeESPBillboard = character:FindFirstChild("TreeESP_Billboard")
                                                if table.find(list, character.Name) then
                                                    local weight = character:FindFirstChild("Weight")
                                                    if weight then
                                                        if weight:IsA("NumberValue") then
                                                            if not treeESPBillboard then
                                                                local billboardGui = Instance.new("BillboardGui")
                                                                billboardGui.Name = "TreeESP_Billboard"
                                                                billboardGui.Size = UDim2.new(0, 120, 0, 40)
                                                                billboardGui.AlwaysOnTop = true
                                                                billboardGui.StudsOffset = Vector3.new(0, 5, 0)
                                                                billboardGui.Parent = character
                                                                local textLabel = Instance.new("TextLabel")
                                                                textLabel.Size = UDim2.new(1, 0, 1, 0)
                                                                textLabel.BackgroundTransparency = 1
                                                                textLabel.TextColor3 = Color3.fromRGB(22, 201, 247)
                                                                textLabel.TextStrokeTransparency = 0
                                                                textLabel.TextScaled = false
                                                                textLabel.TextSize = 14
                                                                textLabel.Font = Enum.Font.SourceSansBold
                                                                textLabel.Parent = billboardGui
                                                            end
                                                            local treeESPBillboard2 = character:FindFirstChild("TreeESP_Billboard")
                                                            if treeESPBillboard2 then
                                                                local textLabel = treeESPBillboard2:FindFirstChildOfClass("TextLabel")
                                                                if textLabel then
                                                                    textLabel.Text = character.Name .. " Plant\n" .. tostring(math.floor(weight.Value * 100) / 100) .. "kg"
                                                                end
                                                                local primaryPart = character.PrimaryPart
                                                                if not primaryPart then
                                                                    primaryPart = character:FindFirstChildWhichIsA("BasePart")
                                                                end
                                                                if primaryPart then
                                                                    treeESPBillboard2.Adornee = primaryPart
                                                                end
                                                            end
                                                        end
                                                    end
                                                elseif treeESPBillboard then
                                                    treeESPBillboard:Destroy()
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(1)
                    end
                    tbl28 = nil
                end)
                tbl28 = v
            else
                tbl27 = false
                if instance3 then
                    local important = instance3:FindFirstChild("Important")
                    if important then
                        local plantsPhysical = important:FindFirstChild("Plants_Physical")
                        if plantsPhysical then
                            local v, v16, v17 = ipairs(plantsPhysical:GetChildren())
                            for _, instance in v, v16, v17 do
                                local treeESPBillboard = instance:FindFirstChild("TreeESP_Billboard")
                                if treeESPBillboard then
                                    treeESPBillboard:Destroy()
                                end
                            end
                        end
                    end
                end
                if tbl28 then
                    tbl28 = nil
                end
            end
        end
        tbl30.Callback = tbl31
        callback8(tab, tbl30)
        callback8 = tab.CreateDivider
        callback8(tab)
        callback8 = tab.CreateSection
        callback8(tab, "Auto Shovel Plant")
        callback8 = {}
        tbl30 = tab
        local createDropdown12 = tab.CreateDropdown
        tbl31 = {}
        tbl31.Name = "Select Plant"
        tbl31.Options = arg9
        tbl32 = {}
        tbl31.CurrentOption = tbl32
        tbl31.MultipleOptions = true
        tbl31.Flag = "selectedPlant_autoShovel"
        function tbl32(arg11)
            callback8 = arg11
        end
        tbl31.Callback = tbl32
        local v49 = createDropdown12(tbl30, tbl31)
        tbl30 = nil
        tbl32 = tab
        tbl31 = tab.CreateInput
        callback9 = {}
        callback9.Name = "Search plant"
        callback9.PlaceholderText = "plant"
        callback9.RemoveTextAfterFocusLost = false
        callback9.Callback = function(arg11)
            if tbl30 then
                task.cancel(tbl30)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v49:Refresh(list2)
                v49:Set(callback8)
            end)
            tbl30 = v16
        end
        tbl31(tbl32, callback9)
        tbl32 = tab
        tbl31 = tab.CreateButton
        callback9 = {}
        callback9.Name = "Clear plant"
        callback9.Callback = function()
            v49:Set({})
        end
        tbl31(tbl32, callback9)
        tbl31 = false
        tbl32 = nil
        callback9 = tab.CreateToggle
        tbl34 = {}
        tbl34.Name = "Auto Shovel Plant"
        tbl34.CurrentValue = false
        tbl34.Flag = "autoShovelPlant"
        function tbl35(arg11)
            tbl31 = arg11
            local v16 = tbl31
            if v16 then
                function v16(instance)
                    if not instance then
                        return false
                    end
                    if instance:GetAttribute("Favorited") == true then
                        return true
                    end
                    local v18, v19, v20 = ipairs(instance:GetChildren())
                    for _, v in v18, v19, v20 do
                        if v16(v) then
                            return true
                        end
                    end
                    return false
                end
                if tbl32 then
                    return
                end
                local v17 = task.spawn(function()
                    while true do
                        if not tbl31 then
                            break
                        end
                        if instance3 then
                            if 0 < #callback8 then
                                local important = instance3:WaitForChild("Important", 3)
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local children = plantsPhysical:GetChildren()
                                        local v18, v19, v20 = ipairs(children)
                                        for _, instance in v18, v19, v20 do
                                            local v21 = instance:IsA("Model")
                                            if v21 or instance:IsA("Folder") then
                                                if not v16(instance) then
                                                    local name = instance.Name
                                                    local flag2 = false
                                                    local v22, v27, v28 = ipairs(callback8)
                                                    for _, v in v22, v27, v28 do
                                                        if v == name or "Easter " .. v == name then
                                                            flag2 = true
                                                            break
                                                        end
                                                    end
                                                    if flag2 then
                                                        if tbl31 then
                                                            fn("Shovel [Destroy Plants]")
                                                            task.wait(0.005)
                                                            game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Remove_Item", 5):FireServer(instance)
                                                            task.wait()
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        task.wait(2)
                                    end
                                else
                                    task.wait(2)
                                end
                            end
                        end
                        task.wait(0.2)
                    end
                    tbl32 = nil
                end)
                tbl32 = v17
            else
                tbl31 = false
                v16 = tbl32
                if v16 then
                    v16 = nil
                    tbl32 = v16
                end
            end
        end
        tbl34.Callback = tbl35
        callback9(tab, tbl34)
        local tab14 = tab
        callback9 = tab.CreateDivider
        callback9(tab14)
        local tab15 = tab
        callback9 = tab.CreateSection
        callback9(tab15, "Auto Plant Seed")
        callback9 = {}
        tbl34 = tab
        local createDropdown13 = tab.CreateDropdown
        tbl35 = {}
        tbl35.Name = "Select Seed"
        tbl35.Options = arg9
        tbl36 = {}
        tbl35.CurrentOption = tbl36
        tbl35.MultipleOptions = false
        tbl35.Flag = "selectedPlant_autoPlant"
        function tbl36(arg11)
            callback9 = arg11
        end
        tbl35.Callback = tbl36
        local v50 = createDropdown13(tbl34, tbl35)
        tbl34 = nil
        tbl36 = tab
        tbl35 = tab.CreateInput
        tbl37 = {}
        tbl37.Name = "Search seed"
        tbl37.PlaceholderText = "seed"
        tbl37.RemoveTextAfterFocusLost = false
        function tbl38(arg11)
            if tbl34 then
                task.cancel(tbl34)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v50:Refresh(list2)
                v50:Set(callback9)
            end)
            tbl34 = v16
        end
        tbl37.Callback = tbl38
        tbl35(tbl36, tbl37)
        tbl36 = tab
        tbl35 = tab.CreateButton
        tbl37 = {}
        tbl37.Name = "Clear seed"
        function tbl38()
            v50:Set({"None"})
        end
        tbl37.Callback = tbl38
        tbl35(tbl36, tbl37)
        tbl36 = tab
        tbl35 = tab.CreateDropdown
        tbl37 = {}
        tbl37.Name = "Location"
        tbl38 = {}
        tbl38[1] = "Middle"
        tbl37.Options = tbl38
        tbl38 = {}
        tbl38[1] = "Middle"
        tbl37.CurrentOption = tbl38
        tbl37.MultipleOptions = false
        tbl37.Flag = "autoPlantLocation"
        function tbl38(arg11)
        end
        tbl37.Callback = tbl38
        tbl35(tbl36, tbl37)
        tbl35 = nil
        tbl37 = tab
        tbl36 = tab.CreateInput
        tbl38 = {}
        tbl38.Name = "Number of seeds to plant (Fixed amount)"
        tbl38.CurrentValue = ""
        tbl38.PlaceholderText = "number"
        tbl38.RemoveTextAfterFocusLost = false
        tbl38.Flag = "numberOfSeedsToAutoPlant"
        tbl38.Callback = function(arg11)
            local num = tonumber(arg11)
            if num then
                tbl35 = num
            else
                tbl35 = 0
            end
        end
        tbl36(tbl37, tbl38)
        tbl36 = false
        tbl37 = nil
        local tab16 = tab
        tbl38 = tab.CreateToggle
        tbl39 = {}
        tbl39.Name = "Auto Plant"
        tbl39.CurrentValue = false
        tbl39.Flag = "autoPlant"
        function tbl40(arg11)
            tbl36 = arg11
            if tbl36 then
                if tbl37 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("Auto plant fruits failed to load, please rejoin", "", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(1)
                callback("Auto Plant running", "", 3)
                local v16 = task.spawn(function()
                    local v
                    while true do
                        if not tbl36 then
                            break
                        end
                        if instance3 then
                            if 0 < #callback9 then
                                local v17 = callback9[1]
                                if tbl35 then
                                    if 0 < tbl35 then
                                        function v(arg12)
                                            local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
                                            local function fn7(arg13)
                                                local match = string.match(arg13, "^(.-)%s*%[X%d+%]$")
                                                if not match then
                                                    match = arg13
                                                end
                                                return match
                                            end
                                            local v19, v21, v27 = ipairs(backpack:GetChildren())
                                            for _, tool in v19, v21, v27 do
                                                if tool:IsA("Tool") then
                                                    if fn7(tool.Name) == arg12 then
                                                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                                                        return true
                                                    end
                                                end
                                            end
                                            local v20, v22, v28 = ipairs(backpack:GetChildren())
                                            for _, tool in v20, v22, v28 do
                                                if tool:IsA("Tool") then
                                                    if fn7(tool.Name) == "Easter " .. arg12 then
                                                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                                                        return "Easter"
                                                    end
                                                end
                                            end
                                            return false
                                        end
                                        local function fn5(arg12, arg13)
                                            local v19 = callback3()
                                            local vector3 = Vector3.new(8, 0, -50)
                                            local v20 = v19:PointToWorldSpace(vector3)
                                            local v21 = v(arg12 .. " Seed")
                                            task.wait(1)
                                            for i = 1, arg13 do
                                                if tbl36 and v21 == true then
                                                    local tbl57 = {v20, arg12}
                                                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Plant_RE", 9000000000):FireServer(unpack(tbl57))
                                                    task.wait(0.1)
                                                elseif tbl36 and v21 == "Easter" then
                                                    local tbl57 = {v20, "Easter " .. arg12}
                                                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Plant_RE", 9000000000):FireServer(unpack(tbl57))
                                                    task.wait(0.1)
                                                end
                                            end
                                        end
                                        local fn6 = function(name)
                                            if not instance3 then
                                                warn("[getPlantCountByName] myFarm is nil")
                                                return 0
                                            end
                                            local important = instance3:FindFirstChild("Important")
                                            if not important then
                                                warn("[getPlantCountByName] Important folder not found")
                                                return 0
                                            end
                                            local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                            if not plantsPhysical then
                                                warn("[getPlantCountByName] Plants_Physical folder not found")
                                                return 0
                                            end
                                            local num2 = 0
                                            local v19, v20, v21 = ipairs(plantsPhysical:GetChildren())
                                            for _, instance in v19, v20, v21 do
                                                local v22 = instance:IsA("Model")
                                                if v22 or instance:IsA("Folder") then
                                                    if instance.Name == name then
                                                        num2 = num2 + 1
                                                    end
                                                end
                                            end
                                            return num2
                                        end
                                        local v18 = tbl35 - fn6(v17)
                                        if 0 <= v18 then
                                            fn5(v17, v18)
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(2)
                    end
                    tbl37 = nil
                end)
                tbl37 = v16
            else
                tbl36 = false
                if tbl37 then
                    tbl37 = nil
                end
            end
        end
        tbl39.Callback = tbl40
        tbl38(tab16, tbl39)
        local tab17 = tab
        tbl38 = tab.CreateDivider
        tbl38(tab17)
        local tab18 = tab
        tbl38 = tab.CreateSection
        tbl38(tab18, "Auto Water Plant")
        tbl38 = {}
        tbl39 = tab
        local createDropdown14 = tab.CreateDropdown
        tbl40 = {}
        tbl40.Name = "Select Plant"
        tbl40.Options = arg9
        tbl41 = {}
        tbl40.CurrentOption = tbl41
        tbl40.MultipleOptions = true
        tbl40.Flag = "selectedPlant_autoWater"
        function tbl41(arg11)
            tbl38 = arg11
        end
        tbl40.Callback = tbl41
        local v51 = createDropdown14(tbl39, tbl40)
        tbl39 = nil
        tbl41 = tab
        tbl40 = tab.CreateInput
        tbl42 = {}
        tbl42.Name = "Search plant"
        tbl42.PlaceholderText = "plant"
        tbl42.RemoveTextAfterFocusLost = false
        function tbl43(arg11)
            if tbl39 then
                task.cancel(tbl39)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v51:Refresh(list2)
                v51:Set(tbl38)
            end)
            tbl39 = v16
        end
        tbl42.Callback = tbl43
        tbl40(tbl41, tbl42)
        tbl41 = tab
        tbl40 = tab.CreateButton
        tbl42 = {}
        tbl42.Name = "Clear plant"
        function tbl43()
            v51:Set({})
        end
        tbl42.Callback = tbl43
        tbl40(tbl41, tbl42)
        tbl40 = nil
        tbl42 = tab
        tbl41 = tab.CreateInput
        tbl43 = {}
        tbl43.Name = "Delay to Water"
        tbl43.CurrentValue = ""
        tbl43.PlaceholderText = "seconds"
        tbl43.RemoveTextAfterFocusLost = false
        tbl43.Flag = "Input1"
        tbl43.Callback = function(arg11)
            local num = tonumber(arg11)
            if num then
                tbl40 = num
            else
                tbl40 = 2.5
            end
        end
        tbl41(tbl42, tbl43)
        tbl41 = false
        tbl42 = nil
        local tab19 = tab
        tbl43 = tab.CreateToggle
        tbl44 = {}
        tbl44.Name = "Auto Water Plant"
        tbl44.CurrentValue = false
        tbl44.Flag = "autoWaterPlant"
        function tbl45(arg11)
            tbl41 = arg11
            if tbl41 then
                if tbl42 then
                    return
                end
                local v16 = task.spawn(function()
                    local function fn5(arg12)
                        local v, v17, v18 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                        for _, tool in v, v17, v18 do
                            if tool:IsA("Tool") then
                                local match = string.match(tool.Name, "^(%S+%s+%S+)")
                                if not match then
                                    match = tool.Name
                                end
                                if match == arg12 then
                                    game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                                    return true
                                end
                            end
                        end
                        return false
                    end
                    while true do
                        if not tbl41 then
                            break
                        end
                        if instance3 then
                            if 0 < #tbl38 then
                                local important = instance3:WaitForChild("Important", 3)
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v17, v18, v19 = ipairs(plantsPhysical:GetChildren())
                                        for _, character in v17, v18, v19 do
                                            local v20 = character:IsA("Model")
                                            if v20 or character:IsA("Folder") then
                                                local flag = false
                                                local position = nil
                                                local v21, v22, v27 = ipairs(tbl38)
                                                for _, v in v21, v22, v27 do
                                                    local name = character.Name
                                                    if name == v or character.Name == "Easter " .. v then
                                                        flag = true
                                                        break
                                                    end
                                                end
                                                if flag then
                                                    if tbl41 then
                                                        if character:IsA("Model") then
                                                            if character.PrimaryPart then
                                                                position = character.PrimaryPart.Position
                                                            else
                                                                local basePart = character:FindFirstChildWhichIsA("BasePart", true)
                                                                if basePart then
                                                                    position = basePart.Position
                                                                end
                                                            end
                                                        end
                                                        fn5("Watering Can")
                                                        task.wait(0.05)
                                                        local tbl57 = {position}
                                                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Water_RE", 9000000000):FireServer(unpack(tbl57))
                                                        task.wait(tbl40)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(0.2)
                    end
                    tbl42 = nil
                end)
                tbl42 = v16
            else
                tbl41 = false
                tbl42 = nil
            end
        end
        tbl44.Callback = tbl45
        tbl43(tab19, tbl44)
        local tab20 = tab
        tbl43 = tab.CreateDivider
        tbl43(tab20)
        local tab21 = tab
        tbl43 = tab.CreateSection
        tbl43(tab21, "Auto Reclaim Plant")
        tbl43 = {}
        tbl44 = tab
        local createDropdown15 = tab.CreateDropdown
        tbl45 = {}
        tbl45.Name = "Select Plant"
        tbl45.Options = arg9
        tbl46 = {}
        tbl45.CurrentOption = tbl46
        tbl45.MultipleOptions = true
        tbl45.Flag = "selectedPlant_autoReclaim"
        function tbl46(arg11)
            tbl43 = arg11
        end
        tbl45.Callback = tbl46
        local v52 = createDropdown15(tbl44, tbl45)
        tbl44 = nil
        tbl46 = tab
        tbl45 = tab.CreateInput
        tbl47 = {}
        tbl47.Name = "Search plant"
        tbl47.PlaceholderText = "plant"
        tbl47.RemoveTextAfterFocusLost = false
        function tbl48(arg11)
            if tbl44 then
                task.cancel(tbl44)
            end
            local v16 = task.delay(0.5, function()
                local list2 = {}
                local text = string.lower(arg11)
                if text == "" then
                    list2 = arg9
                else
                    local v17, v18, v19 = ipairs(arg9)
                    for _, v in v17, v18, v19 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v52:Refresh(list2)
                v52:Set(tbl43)
            end)
            tbl44 = v16
        end
        tbl47.Callback = tbl48
        tbl45(tbl46, tbl47)
        tbl46 = tab
        tbl45 = tab.CreateButton
        tbl47 = {}
        tbl47.Name = "Clear plant"
        function tbl48()
            v52:Set({})
            tbl43 = {}
        end
        tbl47.Callback = tbl48
        tbl45(tbl46, tbl47)
        tbl45 = nil
        tbl47 = tab
        tbl46 = tab.CreateInput
        tbl48 = {}
        tbl48.Name = "Below KG (0 or empty means reclaim all)"
        tbl48.CurrentValue = ""
        tbl48.PlaceholderText = "number"
        tbl48.RemoveTextAfterFocusLost = false
        tbl48.Flag = "autoReclaimBelowKG"
        function tab6(arg11)
            local num = tonumber(arg11)
            if num then
                tbl45 = num
            else
                tbl45 = 0
            end
        end
        tbl48.Callback = tab6
        tbl46(tbl47, tbl48)
        tbl46 = false
        tbl47 = nil
        tab6 = tab
        tbl48 = tab.CreateToggle
        local tbl68 = {
            Name = "Auto Reclaim Plant",
            CurrentValue = false,
            Flag = "autoReclaimPlant",
        }
        function tab7(arg11)
            local v16, v17, v18
            tbl46 = arg11
            v16 = tbl46
            if v16 then
                function v16(instance)
                    if not instance then
                        return false
                    end
                    if instance:GetAttribute("Favorited") == true then
                        return true
                    end
                    local v20, v21, v22 = ipairs(instance:GetChildren())
                    for _, v in v20, v21, v22 do
                        if v16(v) then
                            return true
                        end
                    end
                    return false
                end
                function v17(instance)
                    if not instance then
                        return false
                    end
                    local v = tbl45
                    if not v or tbl45 <= 0 then
                        return true
                    end
                    local weight = instance:FindFirstChild("Weight")
                    if not weight or not weight:IsA("NumberValue") then
                        return false
                    end
                    if weight.Value < tbl45 then
                        return true
                    end
                    return false
                end
                function v18(instance)
                    if not instance then
                        return false
                    end
                    local maxAge = instance:GetAttribute("MaxAge")
                    if not maxAge then
                        return false
                    end
                    local grow = instance:FindFirstChild("Grow")
                    if not grow then
                        return false
                    end
                    local age = grow:FindFirstChild("Age")
                    if not age or not age:IsA("NumberValue") then
                        return false
                    end
                    if maxAge <= age.Value then
                        return true
                    end
                    return false
                end
                if tbl47 then
                    return
                end
                local v19 = task.spawn(function()
                    while true do
                        if not tbl46 then
                            break
                        end
                        if instance3 then
                            if 0 < #tbl43 then
                                local important = instance3:WaitForChild("Important", 3)
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v20, v21, v22 = ipairs(plantsPhysical:GetChildren())
                                        for _, instance in v20, v21, v22 do
                                            local v27 = instance:IsA("Model")
                                            if v27 or instance:IsA("Folder") then
                                                local flag = false
                                                local v28, v29, v30 = ipairs(tbl43)
                                                for _, v in v28, v29, v30 do
                                                    local name = instance.Name
                                                    if name == v or instance.Name == "Easter " .. v then
                                                        flag = true
                                                        break
                                                    end
                                                end
                                                if tbl46 and flag then
                                                    if v18(instance) then
                                                        if not v16(instance) then
                                                            if v17(instance) then
                                                                callback2("Reclaimer")
                                                                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("ReclaimerService_RE", 5):FireServer("TryReclaim", instance)
                                                                task.wait()
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        task.wait(2)
                                    end
                                else
                                    task.wait(2)
                                end
                            end
                        end
                        task.wait(0.2)
                    end
                    tbl47 = nil
                end)
                tbl47 = v19
            else
                tbl46 = false
                v16 = tbl47
                if v16 then
                    v16 = nil
                    tbl47 = v16
                end
            end
        end
        tbl68.Callback = tab7
        tbl48(tab6, tbl68)
        tab6 = tab
        tbl48 = tab.CreateDivider
        tbl48(tab6)
        tab6 = tab
        tbl48 = tab.CreateSection
        tbl48(tab6, "Auto Fav/Unfav Fruits (in Backpack)")
        tbl48 = nil
        tab6 = nil
        tab7 = tab
        local createDropdown16 = tab.CreateDropdown
        callback10 = {}
        callback10.Name = "Select Fruit"
        callback10.Options = arg9
        tbl51 = {}
        callback10.CurrentOption = tbl51
        callback10.MultipleOptions = false
        callback10.Flag = "selectedFruit_autoFavUnfav"
        function tbl51(arg11)
        end
        callback10.Callback = tbl51
        local v53 = createDropdown16(tab7, callback10)
        tab7 = nil
        tbl51 = tab
        callback10 = tab.CreateInput
        callback10(tbl51, {
            Name = "Search fruit",
            PlaceholderText = "fruit",
            RemoveTextAfterFocusLost = false,
            Callback = function(value)
                if tab7 then
                    task.cancel(tab7)
                end
                local v16 = task.delay(0.5, function()
                    local list2 = {}
                    local text = string.lower(value)
                    if text == "" then
                        list2 = arg9
                    else
                        local v17, v18, v19 = ipairs(arg9)
                        for _, v in v17, v18, v19 do
                            if string.find(string.lower(v), text, 1, true) then
                                table.insert(list2, v)
                            end
                        end
                    end
                    v53:Refresh(list2)
                    v53:Set(v53.Options[1])
                end)
                tab7 = v16
            end,
        })
        tbl51 = tab
        callback10 = tab.CreateButton
        callback10(tbl51, {
            Name = "Clear fruit",
            Callback = function()
                v53:Set({"None"})
            end,
        })
        tbl51 = tab
        callback10 = tab.CreateToggle
        callback10(tbl51, {
            Name = "Auto Favorite Fruit",
            CurrentValue = false,
            Flag = "autoFavFruits",
            Callback = function(value)
                tbl48 = value
                if tbl48 then
                    if tab6 then
                        return
                    end
                    local v16 = task.spawn(function()
                        local localPlayer = game:GetService("Players").LocalPlayer
                        local favoriteItem = game:GetService("ReplicatedStorage").GameEvents.Favorite_Item
                        local backpack = localPlayer:WaitForChild("Backpack")
                        while true do
                            if not tbl48 then
                                break
                            end
                            if backpack then
                                local v17, v18, v19 = ipairs(backpack:GetChildren())
                                for _, v in v17, v18, v19 do
                                    local b = v:GetAttribute("b")
                                    local d = v:GetAttribute("d")
                                    local f = v:GetAttribute("f")
                                    if v53.CurrentOption[1] then
                                        if v53.CurrentOption[1] ~= "None" then
                                            if f == v53.CurrentOption[1] and b == "j" and d == false then
                                                favoriteItem:FireServer(v)
                                            end
                                        end
                                    elseif b == "j" and d == false then
                                        favoriteItem:FireServer(v)
                                    end
                                end
                            end
                            task.wait(0.2)
                        end
                        tab6 = nil
                    end)
                    tab6 = v16
                else
                    tbl48 = false
                    tab6 = nil
                end
            end,
        })
        callback10 = nil
        tbl51 = nil
        tab:CreateToggle({
            Name = "Auto Unfavorite Fruits",
            CurrentValue = false,
            Flag = "autoUnfavFruits",
            Callback = function(value)
                callback10 = value
                if callback10 then
                    if tbl51 then
                        return
                    end
                    local v16 = task.spawn(function()
                        local localPlayer = game:GetService("Players").LocalPlayer
                        local favoriteItem = game:GetService("ReplicatedStorage").GameEvents.Favorite_Item
                        local backpack = localPlayer:WaitForChild("Backpack")
                        while true do
                            if not callback10 then
                                break
                            end
                            if backpack then
                                local v17, v18, v19 = ipairs(backpack:GetChildren())
                                for _, v in v17, v18, v19 do
                                    local b = v:GetAttribute("b")
                                    local d = v:GetAttribute("d")
                                    local f = v:GetAttribute("f")
                                    if v53.CurrentOption[1] then
                                        if v53.CurrentOption[1] ~= "None" then
                                            if f == v53.CurrentOption[1] and b == "j" and d == true then
                                                favoriteItem:FireServer(v)
                                            end
                                        end
                                    elseif b == "j" and d == true then
                                        favoriteItem:FireServer(v)
                                    end
                                end
                            end
                            task.wait(0.2)
                        end
                        tbl51 = nil
                    end)
                    tbl51 = v16
                else
                    callback10 = false
                    tbl51 = nil
                end
            end,
        })
        tab:CreateDivider()
    end,
}
