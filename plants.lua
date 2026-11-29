--[[ ZeroVector Premium Report
  Services: ReplicatedStorage, Players
  Remotes: ReplicatedStorage.GameEvents.Sell_Inventory:FireServer, ReplicatedStorage.GameEvents.Crops.Collect:FireServer, ReplicatedStorage.GameEvents.Remove_Item:FireServer, ReplicatedStorage.GameEvents.Plant_RE:FireServer, ReplicatedStorage.GameEvents.Water_RE:FireServer, ReplicatedStorage.GameEvents.ReclaimerService_RE:FireServer, ReplicatedStorage.GameEvents.TrowelRemote:InvokeServer, favoriteItem:FireServer
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
return {
    init = function(arg, callback, window, arg2, arg3, callback2, callback3, callback5, callback4, arg5, arg6, arg7, arg8, arg9, arg10)
        local flag5, flag, callback6, tab2, tab3, tbl3, tbl6, flag2, v5, tab4, callback7, tbl8, tbl9, tbl10, createToggle2, tbl11, tbl13, tbl15, tbl19, str6, createToggle4, tbl20, tbl21, tbl22, tbl23, tab5, callback8, tbl25, callback9, tbl27, tbl28, tbl29, callback10, tbl31, tbl32, tbl33, callback11, tbl35, tbl36, tbl37, callback12, tbl39, tbl40, tab6, callback13, str10, tbl41, tbl42, tbl43, tbl44, tbl45, tbl46, tbl47, tbl48, tbl49, tbl50, tbl51, callback14, tab7, tab8, callback15, tbl55
        local createTab = window.CreateTab
        local tab = createTab(window, "Plants")
        local instance3 = callback5()
        flag5 = false
        flag = false
        local onClientEvent = game:GetService("ReplicatedStorage").GameEvents.Notification.OnClientEvent
        local connect = onClientEvent.Connect
        connect(onClientEvent, function(arg11)
            if typeof(arg11) == "string" then
                if arg11:lower():find("max backpack space! go sell!") then
                    flag5 = true
                    flag = true
                end
            end
        end)
        local function fn(name)
            local v, v17, v18 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
            for _, tool in v, v17, v18 do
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
        local v40 = fn3()
        local fn2 = function(arg11)
            if typeof(arg11) ~= "table" then
                return {}
            end
            local list = {}
            local v, v17, v18 = pairs(arg11)
            for k in v, v17, v18 do
                table.insert(list, tostring(k))
            end
            table.sort(list)
            return list
        end
        callback6 = v40
        local v3 = fn2(callback6)
        callback6 = tab.CreateSection
        callback6(tab, "Auto Collect Fruit")
        callback6 = {}
        tab2 = tab
        local createDropdown = tab.CreateDropdown
        local v7 = createDropdown(tab2, {
            Name = "Select Fruit",
            Options = arg8,
            CurrentOption = {},
            MultipleOptions = true,
            Flag = "selectedFruit_autoCollect",
            Callback = function(value)
                callback6 = value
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
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v7:Refresh(list)
                v7:Set(callback6)
            end)
            tab2 = v17
        end
        tbl.Callback = tab3
        tab:CreateInput(tbl)
        local tbl2 = {Name = "Select all fruits"}
        function tab3()
            if arg8 then
                local list = {}
                local v17, v18, v19 = ipairs(arg8)
                for _, v in v17, v18, v19 do
                    table.insert(list, v)
                end
                v7:Set(list)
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
            local list = {}
            local v17, v18, v19 = pairs(variantNames)
            for _, v in v17, v18, v19 do
                if typeof(v) == "string" then
                    table.insert(list, v)
                end
            end
            return list
        end
        local v41 = fn4()
        tab3 = tab
        local createDropdown2 = tab.CreateDropdown
        local tbl5 = {Name = "Select Variant"}
        tbl5.Options = v41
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
        local tbl12 = {Name = "Select Mutation"}
        tbl12.Options = v3
        local tbl14 = {}
        tbl12.CurrentOption = tbl14
        tbl12.MultipleOptions = true
        tbl12.Flag = "selectedFruitMutation_autoCollect"
        tbl12.Callback = function(arg11)
            tab3 = arg11
        end
        local v10 = createDropdown3(tbl3, tbl12)
        tbl3 = nil
        local createInput3 = tab.CreateInput
        tbl6 = {}
        tbl6.Name = "Search mutation"
        tbl6.PlaceholderText = "mutation"
        tbl6.RemoveTextAfterFocusLost = false
        tbl6.Callback = function(arg11)
            if tbl3 then
                task.cancel(tbl3)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = v3
                else
                    local v18, v19, v20 = ipairs(v3)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v10:Refresh(list)
                v10:Set(tab3)
            end)
            tbl3 = v17
        end
        createInput3(tab, tbl6)
        local createButton3 = tab.CreateButton
        tbl6 = {}
        tbl6.Name = "Select all mutations"
        tbl6.Callback = function()
            if v3 then
                local list = {}
                local v17, v18, v19 = ipairs(v3)
                for _, v in v17, v18, v19 do
                    table.insert(list, v)
                end
                v10:Set(list)
            end
        end
        createButton3(tab, tbl6)
        local createButton4 = tab.CreateButton
        tbl6 = {}
        tbl6.Name = "Clear mutation"
        tbl6.Callback = function()
            v10:Set({})
        end
        createButton4(tab, tbl6)
        local createDropdown4 = tab.CreateDropdown
        tbl6 = {}
        tbl6.Name = "Below kg or Above kg"
        tbl6.Options = {"Below", "Above"}
        tbl6.CurrentOption = {"Above"}
        tbl6.MultipleOptions = false
        tbl6.Flag = "selectedFruitBelowOrAbove_autoCollect"
        tbl6.Callback = function(arg11) end
        local v11 = createDropdown4(tab, tbl6)
        tbl6 = tab
        local createInput4 = tab.CreateInput
        local tbl56 = {
            Name = "KG",
            CurrentValue = "0",
            PlaceholderText = "number",
            RemoveTextAfterFocusLost = false,
            Flag = "autoCollect_kg",
        }
        tbl56.Callback = function(arg11) end
        local v12 = createInput4(tbl6, tbl56)
        tbl6 = 0.1
        local createInput = tab.CreateInput
        local tbl16 = {
            Name = "Delay to Collect",
            CurrentValue = "0",
            PlaceholderText = "number",
            RemoveTextAfterFocusLost = false,
            Flag = "delayToCollectFruits",
        }
        function flag2(arg11)
            local num = tonumber(arg11)
            if num then
                tbl6 = num
            else
                tbl6 = 0.1
            end
        end
        tbl16.Callback = flag2
        local v42 = createInput(tab, tbl16)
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
                local tbl58 = {}
                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Sell_Inventory", 9000000000):FireServer(unpack(tbl58))
            end)
            if v then
                task.wait(0.5)
                humanoidRootPart.CFrame = cframe
            end
        end
        flag2 = false
        v5 = nil
        tab4 = tab
        local createToggle = tab.CreateToggle
        callback7 = {}
        callback7.Name = "Auto Sell All fruits When Full"
        callback7.CurrentValue = false
        callback7.Flag = "autoSellWhenFull"
        function tbl8(arg11)
            flag2 = arg11
            if flag2 then
                if v5 then
                    return
                end
                local v = task.spawn(function()
                    while true do
                        if not flag2 then
                            break
                        end
                        if flag then
                            flag = false
                            fn9()
                        end
                        task.wait(2)
                    end
                    v5 = nil
                end)
                v5 = v
            else
                flag2 = false
                if v5 then
                    v5 = nil
                end
            end
        end
        callback7.Callback = tbl8
        createToggle(tab4, callback7)
        tab4 = tab
        local createToggle3 = tab.CreateToggle
        callback7 = {}
        callback7.Name = "Stop collect when full"
        callback7.CurrentValue = false
        callback7.Flag = "stopCollectWhenFull"
        function tbl8(arg11)
        end
        callback7.Callback = tbl8
        local v13 = createToggle3(tab4, callback7)
        callback7 = tab
        tab4 = tab.CreateParagraph
        tbl8 = {}
        tbl8.Title = "Rest Collect:"
        tbl8.Content = "Set duration for collection and set delay for next collection. Set 0 or blank if you don't want to use delays. Example: 30sec duration and 30sec delay. It will collect fruits for 30seconds, then stop collect for 30seconds, and then go back to collection again"
        tab4(callback7, tbl8)
        tab4 = nil
        tbl8 = tab
        callback7 = tab.CreateInput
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
        callback7(tbl8, tbl9)
        callback7 = nil
        tbl9 = tab
        tbl8 = tab.CreateInput
        tbl10 = {}
        tbl10.Name = "Next Collect Delay"
        tbl10.CurrentValue = ""
        tbl10.PlaceholderText = "seconds"
        tbl10.RemoveTextAfterFocusLost = false
        tbl10.Flag = "collectDelay"
        function createToggle2(arg11)
            local num = tonumber(arg11)
            if num then
                callback7 = num
            else
                callback7 = 0
            end
        end
        tbl10.Callback = createToggle2
        tbl8(tbl9, tbl10)
        tbl8 = false
        tbl9 = nil
        tbl10 = 0
        createToggle2 = tab.CreateToggle
        tbl11 = {}
        tbl11.Name = "Auto Collect Fruit V2.2"
        tbl11.CurrentValue = false
        tbl11.Flag = "autoCollectFruitV2"
        tbl11.Callback = function(arg11)
            local flag3, getgenv2, callback16, str12, num, v17, getgenv3, v19, callback17
            if not arg11 then
                tbl8 = false
                flag3 = tbl10
                flag3 = flag3 + 1
                tbl10 = flag3
                flag3 = nil
                tbl9 = flag3
                return
            end
            flag3 = tbl9
            if flag3 then
                return
            end
            tbl8 = true
            flag3 = tbl10
            flag3 = flag3 + 1
            tbl10 = flag3
            flag3 = tbl10
            tbl9 = true
            flag5 = false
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
                    getgenv2 = callback
                    callback16 = "Auto collect fruits failed to load, please rejoin"
                    str12 = ""
                    num = 5
                    getgenv2(callback16, str12, num)
                    getgenv2 = tbl10
                    if flag3 == getgenv2 then
                        tbl8 = false
                        getgenv2 = nil
                        tbl9 = getgenv2
                    end
                    return
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                callback16 = 0.5
                getgenv2(callback16)
            end
            getgenv2 = task
            getgenv2 = getgenv2.wait
            getgenv2(1)
            getgenv2 = tbl8
            do
                local skipped = false
                if getgenv2 then
                    getgenv2 = tbl10
                    if flag3 == getgenv2 then
                        skipped = true
                    end
                end
                if not skipped then
                    return
                end
            end
            getgenv2 = v7
            if getgenv2 then
                getgenv2 = v7
                getgenv2 = getgenv2.CurrentOption
            end
            callback16 = typeof
            str12 = getgenv2
            callback16 = callback16(str12)
            if callback16 ~= "table" or not getgenv2 then
                callback16 = {}
                getgenv2 = callback16
            end
            callback16 = v8
            do
                local skipped = false
                if callback16 then
                    callback16 = v8
                    callback16 = callback16.CurrentOption
                    if callback16 then
                        skipped = true
                    end
                end
                if not skipped then
                    callback16 = {}
                end
            end
            str12 = v10
            do
                local skipped = false
                if str12 then
                    str12 = v10
                    str12 = str12.CurrentOption
                    if str12 then
                        skipped = true
                    end
                end
                if not skipped then
                    str12 = {}
                end
            end
            num = v11
            if num then
                num = v11
                num = num.CurrentOption
            end
            local v29 = v12
            if v29 then
                v17 = v12
                v17 = v17.CurrentValue
                v29 = tonumber(v17)
            end
            local num5 = tonumber(v29)
            v17 = callback16
            if typeof(v17) ~= "table" then
                callback16 = {}
            end
            v17 = str12
            if typeof(v17) ~= "table" then
                str12 = {}
            end
            v17 = num
            if typeof(v17) ~= "table" then
                num = {}
            end
            if #callback16 == 0 then
                v17 = nil
                callback16 = {v17}
            end
            if #str12 == 0 then
                v17 = nil
                str12 = {v17}
            end
            local tbl58 = {}
            v17 = ipairs
            getgenv3 = getgenv2
            v17, getgenv3, v19 = v17(getgenv3)
            for _, v in v17, getgenv3, v19 do
                tbl58[v] = true
                tbl58["Easter " .. v] = true
                tbl58["Halloween " .. v] = true
            end
            function v17(arg12, arg13)
                if not arg13 or #arg13 == 0 or arg13[1] == nil then
                    return true
                end
                local v22, v23, v24 = ipairs(arg13)
                for _, v in v22, v23, v24 do
                    if arg12:GetAttribute(v) then
                        return true
                    end
                end
                return false
            end
            function getgenv3(instance, arg12)
                if not arg12 or #arg12 == 0 or arg12[1] == nil then
                    return true
                end
                local variant = instance:FindFirstChild("Variant")
                if not variant then
                    return false
                end
                local v22, v23, v24 = ipairs(arg12)
                for _, v in v22, v23, v24 do
                    if variant.Value == v then
                        return true
                    end
                end
                return false
            end
            function v19(instance, arg12, arg13)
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
                local num2 = tonumber(weight.Value)
                if not num2 then
                    return false
                end
                local v = arg12[1]
                if v == "Above" then
                    return arg13 < num2
                elseif v == "Below" then
                    return arg13 > num2
                end
                return false
            end
            local function fn10(arg12)
                local isMatch = #getgenv2 == 0
                local isMatch2 = isMatch or v
                if isMatch then
                    isMatch2 = getgenv3(arg12, callback16)
                    if isMatch2 then
                        isMatch2 = v17(arg12, str12)
                        if isMatch2 then
                            isMatch2 = v19(arg12, num, num5)
                        end
                    end
                end
                return isMatch2
            end
            callback17 = os
            callback17 = callback17.clock
            callback17 = callback17()
            local v30 = task.spawn(function()
                local num2, num3, num4, instance
                local list = {}
                local list2 = {}
                local list3 = {}
                local list4 = {}
                local list5 = {}
                local list6 = {}
                local list7 = {}
                local list8 = {}
                local list9 = {}
                local list10 = {}
                local list11 = {}
                num2 = 1
                num3 = 1
                num4 = 0
                instance = nil
                local function fn5(arg12)
                    table.insert(list, arg12)
                    return arg12
                end
                local function fn11(arg12, arg13, arg14)
                    if not arg12 or list5[arg12] then
                        return
                    end
                    list5[arg12] = {Plant = arg13, FruitsFolder = arg14}
                    local v35 = list6[arg13]
                    if not v35 then
                        v35 = {}
                    end
                    list6[arg13] = v35
                    list6[arg13][arg12] = true
                    table.insert(list7, arg12)
                    list8[arg12] = #list7
                end
                local function fn12(arg12)
                    local v = list5[arg12]
                    if v then
                        local v35 = list6[v.Plant]
                        if v35 then
                            v35[arg12] = nil
                            if not next(v35) then
                                list6[v.Plant] = nil
                            end
                        end
                    end
                    local v36 = list8[arg12]
                    if v36 then
                        local v35 = list7[#list7]
                        list7[v36] = v35
                        list8[v35] = v36
                        list7[#list7] = nil
                        list8[arg12] = nil
                        if num2 > #list7 then
                            num2 = 1
                        end
                    end
                    list5[arg12] = nil
                    list10[arg12] = nil
                    list11[arg12] = nil
                end
                local function fn13(arg12)
                    local v = list6[arg12]
                    if v then
                        while true do
                            local v35 = next(v)
                            if not v35 then
                                break
                            end
                            fn12(v35)
                        end
                    end
                end
                local function fn6(arg12, arg13)
                    if not arg12 or list10[arg12] or list11[arg12] then
                        return
                    end
                    list10[arg12] = true
                    num4 = num4 + 1
                    list9[num4] = {Instance = arg12, Data = arg13}
                end
                local function fn14(arg12, instance2)
                    if list3[arg12] then
                        local v, v36, v38 = ipairs(list3[arg12])
                        for _, connection in v, v36, v38 do
                            connection:Disconnect()
                        end
                        list3[arg12] = nil
                    end
                    fn13(arg12)
                    if not instance2 then
                        fn11(arg12, arg12, nil)
                        return
                    end
                    local v35, v37, v43 = ipairs(instance2:GetChildren())
                    for _, v in v35, v37, v43 do
                        fn11(v, arg12, instance2)
                    end
                    local connection2 = instance2.ChildAdded:Connect(function(child)
                        fn11(child, arg12, instance2)
                    end)
                    local connection3 = instance2.ChildRemoved:Connect(function(child)
                        fn12(child)
                    end)
                    list3[arg12] = {connection2, connection3}
                end
                local function fn15(instance2)
                    if list4[instance2] then
                        return
                    end
                    if not instance2:IsA("Model") then
                        if not instance2:IsA("Folder") then
                            return
                        end
                    end
                    list4[instance2] = true
                    list2[instance2] = {}
                    fn14(instance2, instance2:FindFirstChild("Fruits"))
                    local connection = instance2.ChildAdded:Connect(function(child)
                        if child.Name == "Fruits" then
                            fn14(instance2, child)
                        end
                    end)
                    local connection2 = instance2.ChildRemoved:Connect(function(child)
                        if child.Name == "Fruits" then
                            fn14(instance2, nil)
                        end
                    end)
                    table.insert(list2[instance2], connection)
                    table.insert(list2[instance2], connection2)
                end
                local function fn16(arg12)
                    list4[arg12] = nil
                    if list2[arg12] then
                        local v, v35, v36 = ipairs(list2[arg12])
                        for _, connection in v, v35, v36 do
                            connection:Disconnect()
                        end
                        list2[arg12] = nil
                    end
                    if list3[arg12] then
                        local v, v35, v36 = ipairs(list3[arg12])
                        for _, connection in v, v35, v36 do
                            connection:Disconnect()
                        end
                        list3[arg12] = nil
                    end
                    fn13(arg12)
                end
                local function fn17(arg12, arg13)
                    local plant = arg13.Plant
                    if arg13.FruitsFolder then
                        return plant.Parent == instance
                    end
                    return plant.Parent == instance
                end
                local function fn7()
                    local v35, v38, v45 = ipairs(list)
                    for _, connection in v35, v38, v45 do
                        connection:Disconnect()
                    end
                    local v36, v43, v46 = pairs(list2)
                    for _, v in v36, v43, v46 do
                        local v48, v49, v50 = ipairs(v)
                        for _, connection in v48, v49, v50 do
                            connection:Disconnect()
                        end
                    end
                    local v37, v44, v47 = pairs(list3)
                    for _, v in v37, v44, v47 do
                        local v48, v49, v50 = ipairs(v)
                        for _, connection in v48, v49, v50 do
                            connection:Disconnect()
                        end
                    end
                    table.clear(list)
                    table.clear(list2)
                    table.clear(list3)
                    table.clear(list4)
                    table.clear(list5)
                    table.clear(list6)
                    table.clear(list7)
                    table.clear(list8)
                    table.clear(list9)
                    table.clear(list10)
                    table.clear(list11)
                end
                local instance4 = instance3
                if instance4 then
                    instance4 = instance3:WaitForChild("Important", 3)
                end
                instance = instance4 or instance
                if instance4 then
                    instance = instance4:WaitForChild("Plants_Physical", 3)
                end
                if not instance then
                    fn7()
                    if flag3 == tbl10 then
                        tbl9 = nil
                    end
                    return
                end
                fn5(instance.ChildAdded:Connect(function(child)
                    fn15(child)
                end))
                fn5(instance.ChildRemoved:Connect(function(child)
                    fn16(child)
                end))
                local children = instance:GetChildren()
                local v31, v33, v34 = ipairs(children)
                for k, v in v31, v33, v34 do
                    if not tbl8 then
                        break
                    end
                    if flag3 ~= tbl10 then
                        break
                    end
                    fn15(v)
                    if k % 30 == 0 then
                        task.wait()
                    end
                end
                local v32 = task.spawn(function()
                    local model
                    while true do
                        if not tbl8 then
                            break
                        end
                        local flag6 = flag3
                        model = tbl10
                        if flag6 ~= model then
                            break
                        end
                        local v35 = nil
                        model = num3
                        if model <= num4 then
                            model = list9
                            v35 = model[num3]
                            model = list9
                            model[num3] = nil
                            model = num3
                            model = model + 1
                            num3 = model
                            model = num3
                            if model > num4 then
                                model = table
                                model = model.clear
                                model(list9)
                                num3 = 1
                                model = 0
                                num4 = model
                            end
                        end
                        if v35 then
                            model = v35.Instance
                            local data = v35.Data
                            list10[model] = nil
                            if list5[model] == data then
                                if not list11[model] then
                                    if fn17(model, data) then
                                        if model:IsA("Model") then
                                            if model:GetAttribute("Favorited") ~= true then
                                                if fn10(model) then
                                                    if flag5 then
                                                        if v13.CurrentValue == true then
                                                            task.wait(data.FruitsFolder and 10 or 60)
                                                            flag5 = false
                                                        end
                                                    end
                                                    if tab4 then
                                                        if callback7 then
                                                            if 0 < tab4 then
                                                                if 0 < callback7 then
                                                                    if os.clock() - callback17 >= tab4 then
                                                                        callback("Resting collect: " .. tostring(callback7), "", callback7)
                                                                        task.wait(callback7)
                                                                        callback17 = os.clock()
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                    if tbl8 then
                                                        if flag3 == tbl10 then
                                                            if list5[model] == data then
                                                                if fn17(model, data) then
                                                                    if model:GetAttribute("Favorited") ~= true then
                                                                        list11[model] = true
                                                                        task.spawn(function()
                                                                            pcall(function()
                                                                                local tbl59 = {{model}}
                                                                                game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Crops", 5):WaitForChild("Collect", 5):FireServer(unpack(tbl59))
                                                                            end)
                                                                            task.wait(2)
                                                                            list11[model] = nil
                                                                        end)
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                    task.wait(tbl6)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            model = task
                            model = model.wait
                            model(0.05)
                        end
                    end
                end)
                while true do
                    if not tbl8 then
                        break
                    end
                    if flag3 ~= tbl10 then
                        break
                    end
                    local num6 = 0
                    while num6 < 50 do
                        if not (0 < #list7) then
                            break
                        end
                        if not tbl8 then
                            break
                        end
                        if flag3 ~= tbl10 then
                            break
                        end
                        if num2 > #list7 then
                            num2 = 1
                        end
                        local model = list7[num2]
                        num2 = num2 + 1
                        num6 = num6 + 1
                        local v = list5[model]
                        if v then
                            if not fn17(model, v) then
                                fn12(model)
                            elseif model:IsA("Model") then
                                if model:GetAttribute("Favorited") ~= true then
                                    if fn10(model) then
                                        fn6(model, v)
                                    end
                                end
                            end
                        end
                    end
                    if 0 < num6 then
                        task.wait(0.02)
                    else
                        task.wait(0.1)
                    end
                end
                fn7()
                if flag3 == tbl10 then
                    tbl9 = nil
                end
            end)
            tbl9 = v30
        end
        createToggle2(tab, tbl11)
        createToggle2 = tab.CreateDivider
        createToggle2(tab)
        createToggle2 = tab.CreateSection
        createToggle2(tab, "Auto Shovel Fruit")
        createToggle2 = {}
        tbl11 = tab
        local createDropdown5 = tab.CreateDropdown
        local tbl17 = {Name = "Select Fruit"}
        tbl17.Options = arg8
        tbl13 = {}
        tbl17.CurrentOption = tbl13
        tbl17.MultipleOptions = true
        tbl17.Flag = "selectedFruit_autoShovel"
        function tbl13(arg11)
            createToggle2 = arg11
        end
        tbl17.Callback = tbl13
        local v14 = createDropdown5(tbl11, tbl17)
        tbl11 = nil
        tbl13 = tab
        local createInput5 = tab.CreateInput
        local tbl18 = {
            Name = "Search fruit",
            PlaceholderText = "fruit",
            RemoveTextAfterFocusLost = false,
        }
        function tbl15(arg11)
            if tbl11 then
                task.cancel(tbl11)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v14:Refresh(list)
                v14:Set(createToggle2)
            end)
            tbl11 = v17
        end
        tbl18.Callback = tbl15
        createInput5(tbl13, tbl18)
        tbl13 = tab
        local createButton5 = tab.CreateButton
        local tbl53 = {Name = "Select all fruits"}
        function tbl15()
            if arg8 then
                local list = {}
                local v17, v18, v19 = ipairs(arg8)
                for _, v in v17, v18, v19 do
                    table.insert(list, v)
                end
                v14:Set(list)
            end
        end
        tbl53.Callback = tbl15
        createButton5(tbl13, tbl53)
        tbl13 = tab
        local createButton6 = tab.CreateButton
        local tbl60 = {Name = "Clear fruit"}
        function tbl15()
            v14:Set({})
        end
        tbl60.Callback = tbl15
        createButton6(tbl13, tbl60)
        tbl13 = tab
        local createDropdown6 = tab.CreateDropdown
        local tbl61 = {Name = "Select Variant"}
        tbl61.Options = v41
        tbl15 = {}
        tbl61.CurrentOption = tbl15
        tbl61.MultipleOptions = true
        tbl61.Flag = "selectedFruitVariant_autoShovel"
        function tbl15()
        end
        tbl61.Callback = tbl15
        local v39 = createDropdown6(tbl13, tbl61)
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
        local v51 = createDropdown7(tbl15, tbl62)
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
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = v3
                else
                    local v18, v19, v20 = ipairs(v3)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v51:Refresh(list)
                v51:Set(tbl13)
            end)
            tbl15 = v17
        end
        tbl64.Callback = tbl19
        createInput6(tab, tbl64)
        local createButton7 = tab.CreateButton
        local tbl65 = {Name = "Select all mutations"}
        function tbl19()
            if v3 then
                local list = {}
                local v17, v18, v19 = ipairs(v3)
                for _, v in v17, v18, v19 do
                    table.insert(list, v)
                end
                v51:Set(list)
            end
        end
        tbl65.Callback = tbl19
        createButton7(tab, tbl65)
        local createButton8 = tab.CreateButton
        local tbl66 = {Name = "Clear Mutation"}
        function tbl19()
            v51:Set({})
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
        local v52 = createDropdown8(tab, tbl67)
        local createInput7 = tab.CreateInput
        tbl19 = {}
        tbl19.Name = "KG"
        tbl19.CurrentValue = ""
        tbl19.PlaceholderText = "number"
        tbl19.RemoveTextAfterFocusLost = false
        tbl19.Flag = "selectedFruitKG_autoShovel"
        function str6()
        end
        tbl19.Callback = str6
        local v53 = createInput7(tab, tbl19)
        tbl19 = tab
        local createInput8 = tab.CreateInput
        str6 = {}
        str6.Name = "Shovel Delay (sec)"
        str6.CurrentValue = "0"
        str6.PlaceholderText = "number"
        str6.RemoveTextAfterFocusLost = false
        str6.Flag = "autoShovelDelay"
        function createToggle4()
        end
        str6.Callback = createToggle4
        local v54 = createInput8(tbl19, str6)
        tbl19 = false
        str6 = nil
        createToggle4 = tab.CreateToggle
        tbl20 = {}
        tbl20.Name = "Auto Shovel Fruit"
        tbl20.CurrentValue = false
        tbl20.Flag = "autoShovelFruit"
        tbl20.Callback = function(arg11)
            local v17, getgenv4, getgenv5, getgenv6, getgenv7, getgenv2, callback18, str11, str12, num, v23
            tbl19 = arg11
            v17 = tbl19
            if v17 then
                v17 = str6
                if v17 then
                    return
                end
                v17 = nil
                getgenv4 = nil
                getgenv5 = nil
                getgenv6 = nil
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
                        callback18 = callback
                        str11 = "Plants tab UI failed to load, please rejoin"
                        str12 = ""
                        num = 5
                        callback18(str11, str12, num)
                        break
                    end
                    callback18 = task
                    callback18 = callback18.wait
                    str11 = 0.5
                    callback18(str11)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                callback18 = 3
                getgenv2(callback18)
                getgenv2 = v14
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v14
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                v17 = getgenv2 or v17
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        v17 = getgenv2
                    end
                end
                getgenv2 = v39
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v39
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
                getgenv2 = v51
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v51
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv5 = getgenv2 or getgenv5
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        getgenv5 = getgenv2
                    end
                end
                getgenv2 = v52
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = v52
                        getgenv2 = getgenv2.CurrentOption
                        if getgenv2 then
                            skipped = true
                            if not skipped then
                                getgenv6 = getgenv2 or getgenv6
                            end
                        end
                    end
                    if not skipped then
                        getgenv2 = {}
                        callback18 = "Below"
                        getgenv2[1] = callback18
                        getgenv6 = getgenv2
                    end
                end
                getgenv2 = tonumber
                callback18 = v53
                if callback18 then
                    callback18 = v53
                    callback18 = callback18.CurrentValue
                end
                getgenv2 = getgenv2(callback18)
                getgenv7 = getgenv2
                getgenv2 = typeof
                callback18 = v17
                getgenv2 = getgenv2(callback18)
                do
                    local skipped = false
                    if getgenv2 == "table" then
                        getgenv2 = #v17
                        if getgenv2 ~= 0 then
                            skipped = true
                        end
                    end
                    if not skipped then
                        getgenv2 = callback
                        callback18 = "Please select at least one fruit"
                        str11 = ""
                        str12 = 5
                        getgenv2(callback18, str11, str12)
                        getgenv2 = false
                        tbl19 = getgenv2
                        return
                    end
                end
                if not getgenv7 then
                    getgenv2 = callback
                    callback18 = "Please enter a valid KG value"
                    str11 = ""
                    str12 = 5
                    getgenv2(callback18, str11, str12)
                    getgenv2 = false
                    tbl19 = getgenv2
                    return
                end
                getgenv2 = tonumber
                callback18 = v54
                if callback18 then
                    callback18 = v54
                    callback18 = callback18.CurrentValue
                end
                getgenv2 = getgenv2(callback18)
                if not getgenv2 then
                    getgenv2 = 0
                end
                function callback18(arg12, arg13)
                    if not arg13 or #arg13 == 0 or arg13[1] == nil then
                        return true
                    end
                    local flag4 = false
                    local v24, v25, v26 = ipairs(arg13)
                    for _, v in v24, v25, v26 do
                        local attribute = arg12:GetAttribute(v)
                        if attribute ~= nil then
                            flag4 = true
                            if attribute then
                                return true
                            end
                        end
                    end
                    if not flag4 then
                        return true
                    end
                    return false
                end
                function str11(instance, arg12)
                    if not arg12 or #arg12 == 0 or arg12[1] == nil then
                        return true
                    end
                    local variant = instance:FindFirstChild("Variant")
                    if not variant then
                        return false
                    end
                    local v24, v25, v26 = ipairs(arg12)
                    for _, v in v24, v25, v26 do
                        if variant.Value == v then
                            return true
                        end
                    end
                    return false
                end
                function str12(instance, arg12, arg13)
                    if not (instance and arg12) or not arg13 then
                        return false
                    end
                    local weight = instance:FindFirstChild("Weight")
                    if not weight then
                        return false
                    end
                    local num2 = tonumber(weight.Value)
                    if not num2 then
                        return false
                    end
                    if arg12[1] == "Above" then
                        return arg13 < num2
                    end
                    return arg13 > num2
                end
                function num(arg12)
                    return arg12:GetAttribute("Favorited") == true
                end
                function v23(instance2)
                    local v, v24, v25 = ipairs(instance2:GetChildren())
                    for _, instance in v, v24, v25 do
                        if tonumber(instance.Name) then
                            return instance
                        end
                    end
                    return nil
                end
                local v43 = task.spawn(function()
                    local instance4, instance5, str13, str14, v24, v25, v26, instance6, instance7, callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38
                    while true do
                        instance4 = tbl19
                        if not instance4 then
                            break
                        end
                        instance4 = instance3
                        if instance4 then
                            instance4 = instance3
                            instance5 = instance4
                            instance4 = instance4.FindFirstChild
                            str13 = "Important"
                            instance4 = instance4(instance5, str13)
                            if instance4 then
                                str13 = instance4
                                instance5 = instance4.FindFirstChild
                                str14 = "Plants_Physical"
                                instance5 = instance5(str13, str14)
                                if instance5 then
                                    str14, v24, v25, v26, instance6, instance7, callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38 = instance5:GetChildren()
                                    str13, str14, v24 = ipairs(str14, v24, v25, v26, instance6, instance7, callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38)
                                    for _, instance in str13, str14, v24 do
                                        instance6 = tbl19
                                        if not instance6 then
                                            break
                                        end
                                        instance7 = instance
                                        instance6 = instance.IsA
                                        callback19 = "Model"
                                        instance6 = instance6(instance7, callback19)
                                        if not instance6 then
                                            instance7 = instance
                                            instance6 = instance.IsA
                                            callback19 = "Folder"
                                            instance6 = instance6(instance7, callback19)
                                            if not instance6 then
                                                goto lbl_212
                                            end
                                        end
                                        instance7 = instance
                                        instance6 = instance.FindFirstChild
                                        callback19 = "Fruits"
                                        instance6 = instance6(instance7, callback19)
                                        if instance6 then
                                            callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38 = instance6:GetChildren()
                                            instance7, callback19, remote = ipairs(callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38)
                                            for _, instance2 in instance7, callback19, remote do
                                                v30 = tbl19
                                                if not v30 then
                                                    goto lbl_212
                                                end
                                                v30 = false
                                                callback20, remote2, v32 = ipairs(v17)
                                                for _, v in callback20, remote2, v32 do
                                                    name = instance2.Name
                                                    local skipped = false
                                                    if v ~= name then
                                                        v34 = v
                                                        name = "Easter " .. v34
                                                        v34 = instance2.Name
                                                        if name ~= v34 then
                                                            v34 = v
                                                            name = "Halloween " .. v34
                                                            v34 = instance2.Name
                                                            if name ~= v34 then
                                                                skipped = true
                                                            end
                                                        end
                                                    end
                                                    if not skipped then
                                                        v30 = true
                                                        break
                                                    end
                                                end
                                                if v30 then
                                                    callback20 = str11
                                                    remote2 = instance2
                                                    v32 = getgenv4
                                                    callback20 = callback20(remote2, v32)
                                                    if callback20 then
                                                        callback20 = callback18
                                                        remote2 = instance2
                                                        v32 = getgenv5
                                                        callback20 = callback20(remote2, v32)
                                                        if callback20 then
                                                            callback20 = str12
                                                            remote2 = instance2
                                                            v32 = getgenv6
                                                            v33 = getgenv7
                                                            callback20 = callback20(remote2, v32, v33)
                                                            if callback20 then
                                                                callback20 = num
                                                                remote2 = instance2
                                                                callback20 = callback20(remote2)
                                                                if not callback20 then
                                                                    callback20 = fn
                                                                    callback20("Shovel [Destroy Plants]")
                                                                    task.wait()
                                                                    callback20 = v23
                                                                    remote2 = instance2
                                                                    callback20 = callback20(remote2)
                                                                    if callback20 then
                                                                        remote2 = game
                                                                        v32 = remote2
                                                                        remote2 = remote2.GetService
                                                                        remote2 = remote2(v32, "ReplicatedStorage")
                                                                        v32 = remote2
                                                                        remote2 = remote2.WaitForChild
                                                                        remote2 = remote2(v32, "GameEvents", 5)
                                                                        v32 = remote2
                                                                        remote2 = remote2.WaitForChild
                                                                        num2 = 5
                                                                        remote2 = remote2(v32, "Remove_Item", num2)
                                                                        v32 = remote2
                                                                        remote2 = remote2.FireServer
                                                                        v33 = callback20
                                                                        remote2(v32, v33)
                                                                        remote2 = task.wait
                                                                        v32 = getgenv2
                                                                        remote2(v32)
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            instance7 = false
                                            callback19, remote, v28 = ipairs(v17)
                                            for _, v in callback19, remote, v28 do
                                                callback20 = instance.Name
                                                local skipped = false
                                                if v ~= callback20 then
                                                    remote2 = v
                                                    callback20 = "Easter " .. remote2
                                                    remote2 = instance.Name
                                                    if callback20 ~= remote2 then
                                                        remote2 = v
                                                        callback20 = "Halloween " .. remote2
                                                        remote2 = instance.Name
                                                        if callback20 ~= remote2 then
                                                            skipped = true
                                                        end
                                                    end
                                                end
                                                if not skipped then
                                                    instance7 = true
                                                    break
                                                end
                                            end
                                            if instance7 then
                                                callback19 = str11
                                                remote = instance
                                                v28 = getgenv4
                                                callback19 = callback19(remote, v28)
                                                if callback19 then
                                                    callback19 = callback18
                                                    remote = instance
                                                    v28 = getgenv5
                                                    callback19 = callback19(remote, v28)
                                                    if callback19 then
                                                        callback19 = str12
                                                        remote = instance
                                                        v28 = getgenv6
                                                        v29 = getgenv7
                                                        callback19 = callback19(remote, v28, v29)
                                                        if callback19 then
                                                            callback19 = num
                                                            remote = instance
                                                            callback19 = callback19(remote)
                                                            if not callback19 then
                                                                callback19 = fn
                                                                callback19("Shovel [Destroy Plants]")
                                                                task.wait()
                                                                callback19 = v23
                                                                remote = instance
                                                                callback19 = callback19(remote)
                                                                if callback19 then
                                                                    remote = game
                                                                    v28 = remote
                                                                    remote = remote.GetService
                                                                    remote = remote(v28, "ReplicatedStorage")
                                                                    v28 = remote
                                                                    remote = remote.WaitForChild
                                                                    remote = remote(v28, "GameEvents", 5)
                                                                    v28 = remote
                                                                    remote = remote.WaitForChild
                                                                    v30 = 5
                                                                    remote = remote(v28, "Remove_Item", v30)
                                                                    v28 = remote
                                                                    remote = remote.FireServer
                                                                    v29 = callback19
                                                                    remote(v28, v29)
                                                                    remote = task.wait
                                                                    v28 = getgenv2
                                                                    remote(v28)
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        ::lbl_212::
                                    end
                                end
                            end
                        end
                        instance4 = task.wait
                        instance5, str13, str14, v24, v25, v26, instance6, instance7, callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38 = math.max(getgenv2, 0.05)
                        instance4(instance5, str13, str14, v24, v25, v26, instance6, instance7, callback19, remote, v28, v29, v30, callback20, remote2, v32, v33, num2, name, v34, v35, v36, v37, v38)
                    end
                    instance4 = nil
                    str6 = instance4
                end)
                str6 = v43
            else
                tbl19 = false
                v17 = nil
                str6 = v17
            end
        end
        createToggle4(tab, tbl20)
        createToggle4 = tab.CreateDivider
        createToggle4(tab)
        createToggle4 = tab.CreateSection
        createToggle4(tab, "Fruit ESP")
        createToggle4 = {}
        tbl20 = tab
        local createDropdown9 = tab.CreateDropdown
        local tbl57 = {Name = "Select Fruit", Options = arg8}
        tbl21 = {}
        tbl57.CurrentOption = tbl21
        tbl57.MultipleOptions = true
        tbl57.Flag = "selectedFruit_ESP"
        function tbl21(arg11)
            createToggle4 = arg11
        end
        tbl57.Callback = tbl21
        local v55 = createDropdown9(tbl20, tbl57)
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
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v55:Refresh(list)
                v55:Set(createToggle4)
            end)
            tbl20 = v17
        end
        tbl22.Callback = tbl23
        createInput2(tbl21, tbl22)
        tbl21 = tab
        local createButton = tab.CreateButton
        tbl22 = {}
        tbl22.Name = "Select All"
        function tbl23()
            if #arg8 == 0 then
                return
            end
            v55:Set(arg8)
            createToggle4 = arg8
        end
        tbl22.Callback = tbl23
        createButton(tbl21, tbl22)
        tbl21 = tab
        local createButton2 = tab.CreateButton
        tbl22 = {}
        tbl22.Name = "Clear"
        function tbl23()
            v55:Set({})
            createToggle4 = {}
        end
        tbl22.Callback = tbl23
        createButton2(tbl21, tbl22)
        tbl21 = function()
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            local module = require(ReplicatedStorage.Modules.GardenGuideModules.DataModules.GGData)
            local module2 = require(ReplicatedStorage.Modules.MutationHandler)
            local tbl58 = {}
            local list = {}
            if module2.MutationNames then
                local v17, v18, v19 = pairs(module2.MutationNames)
                for k, v in v17, v18, v19 do
                    table.insert(list, k)
                end
            end
            table.sort(list)
            if module.Mutation then
                if module.Mutation.Data then
                    local v17, v18, v19 = pairs(module.Mutation.Data)
                    for k, v in v17, v18, v19 do
                        local color = v.Color
                        if color then
                            local num = math.floor(color.R * 255)
                            local num2 = math.floor(color.G * 255)
                            local num3 = math.floor(color.B * 255)
                            tbl58[k] = {
                                R = num,
                                G = num2,
                                B = num3,
                                Hex = string.format("#%02X%02X%02X", num, num2, num3),
                                Original = color,
                            }
                        else
                            tbl58[k] = {R = 0, G = 0, B = 0, Hex = "#000000", Original = nil}
                        end
                    end
                end
            end
            return tbl58, list
        end
        tbl21, tbl22 = tbl21()
        tbl23 = {}
        tab5 = tab
        local createDropdown10 = tab.CreateDropdown
        callback8 = {}
        callback8.Name = "Select Mutations"
        callback8.Options = tbl22
        tbl25 = {}
        callback8.CurrentOption = tbl25
        callback8.MultipleOptions = true
        callback8.Flag = "dropdownSelectedMutationsForFruitESP"
        function tbl25(arg11)
            tbl23 = arg11
        end
        callback8.Callback = tbl25
        local v56 = createDropdown10(tab5, callback8)
        tab5 = nil
        tbl25 = tab
        callback8 = tab.CreateInput
        callback9 = {}
        callback9.Name = "Search Mutation"
        callback9.PlaceholderText = "mutation"
        callback9.RemoveTextAfterFocusLost = false
        callback9.Callback = function(arg11)
            if tab5 then
                task.cancel(tab5)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = tbl22
                else
                    local v18, v19, v20 = ipairs(tbl22)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v56:Refresh(list)
                v56:Set(tbl23)
            end)
            tab5 = v17
        end
        callback8(tbl25, callback9)
        tbl25 = tab
        callback8 = tab.CreateButton
        callback9 = {}
        callback9.Name = "Clear"
        callback9.Callback = function()
            v56:Set({})
            tbl23 = {}
        end
        callback8(tbl25, callback9)
        callback8 = false
        tbl25 = nil
        callback9 = tab.CreateToggle
        tbl27 = {}
        tbl27.Name = "Fruit ESP"
        tbl27.CurrentValue = false
        tbl27.Flag = "fruitESP"
        function tbl28(arg11)
            callback8 = arg11
            if callback8 then
                if tbl25 then
                    return
                end
                callback("Fruit ESP enabled", "", 3)
                local v17 = task.spawn(function()
                    while true do
                        if not callback8 then
                            break
                        end
                        if instance3 then
                            if 0 < #createToggle4 then
                                local important = instance3:FindFirstChild("Important")
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v18, v19, v20 = ipairs(plantsPhysical:GetChildren())
                                        for _, instance in v18, v19, v20 do
                                            local v21 = instance:IsA("Model")
                                            if v21 or instance:IsA("Folder") then
                                                local fruits = instance:FindFirstChild("Fruits")
                                                local list = {}
                                                if fruits then
                                                    local v22, v24, v26 = ipairs(fruits:GetChildren())
                                                    for _, v in v22, v24, v26 do
                                                        table.insert(list, v)
                                                    end
                                                else
                                                    table.insert(list, instance)
                                                end
                                                local v23, v25, v27 = ipairs(list)
                                                for _, character in v23, v25, v27 do
                                                    local fruitESPBillboard = character:FindFirstChild("FruitESP_Billboard")
                                                    local flag3 = true
                                                    if 0 < #tbl23 then
                                                        flag3 = false
                                                        local v22, v24, v28 = pairs(character:GetAttributes())
                                                        for k, v in v22, v24, v28 do
                                                            if v == true then
                                                                if table.find(tbl23, k) then
                                                                    flag3 = true
                                                                    break
                                                                end
                                                            end
                                                        end
                                                        if not flag3 then
                                                            local variant = character:FindFirstChild("Variant")
                                                            if variant then
                                                                if variant:IsA("StringValue") then
                                                                    if table.find(tbl23, variant.Value) then
                                                                        flag3 = true
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                    local v26 = instance.Name:lower():gsub("^easter%s+", "")
                                                    local flag4 = false
                                                    local v29, v30, v31 = ipairs(createToggle4)
                                                    for _, v in v29, v30, v31 do
                                                        if v26:find(tostring(v):lower(), 1, true) then
                                                            flag4 = true
                                                            break
                                                        end
                                                    end
                                                    if flag4 and flag3 then
                                                        local weight = character:FindFirstChild("Weight")
                                                        if weight then
                                                            if weight:IsA("NumberValue") then
                                                                if not fruitESPBillboard then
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
                                                                    textLabel.TextSize = 11
                                                                    textLabel.Font = Enum.Font.SourceSansBold
                                                                    textLabel.RichText = true
                                                                    textLabel.Parent = billboardGui
                                                                end
                                                                local fruitESPBillboard2 = character:FindFirstChild("FruitESP_Billboard")
                                                                if fruitESPBillboard2 then
                                                                    local textLabel = fruitESPBillboard2:FindFirstChildOfClass("TextLabel")
                                                                    if textLabel then
                                                                        local text = tostring(math.floor(weight.Value * 100) / 100) .. "kg"
                                                                        local str11 = ""
                                                                        local num = 0
                                                                        local variant = character:FindFirstChild("Variant")
                                                                        if variant then
                                                                            if variant:IsA("StringValue") then
                                                                                if variant.Value ~= "Normal" then
                                                                                    str11 = '<font color="rgb(255,255,255)">[' .. variant.Value .. "]</font> "
                                                                                    num = num + 1
                                                                                end
                                                                            end
                                                                        end
                                                                        local tbl58 = {}
                                                                        local v22, v28, v33 = ipairs(tbl22)
                                                                        for _, v in v22, v28, v33 do
                                                                            tbl58[v] = true
                                                                        end
                                                                        local v24, v32, v34 = pairs(character:GetAttributes())
                                                                        for k, v in v24, v32, v34 do
                                                                            if v == true then
                                                                                if tbl58[k] then
                                                                                    local v35 = tbl21[k]
                                                                                    if not v35 then
                                                                                        v35 = {R = 255, G = 255, B = 255}
                                                                                    end
                                                                                    num = num + 1
                                                                                    str11 = str11 .. '<font color="rgb(' .. v35.R .. "," .. v35.G .. "," .. v35.B .. ')">[' .. k .. "]</font> "
                                                                                    if num % 10 == 0 then
                                                                                        str11 = str11 .. "\n"
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                        if str11 ~= "" then
                                                                            textLabel.Text = instance.Name .. "\n" .. text .. "\n" .. str11 .. ' <font color="rgb(255,0,0)">= ' .. num .. "</font>"
                                                                        else
                                                                            textLabel.Text = instance.Name .. "\n" .. text
                                                                        end
                                                                    end
                                                                    local primaryPart = character.PrimaryPart
                                                                    if not primaryPart then
                                                                        primaryPart = character:FindFirstChildWhichIsA("BasePart")
                                                                    end
                                                                    if primaryPart then
                                                                        fruitESPBillboard2.Adornee = primaryPart
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    elseif fruitESPBillboard then
                                                        fruitESPBillboard:Destroy()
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
                tbl25 = v17
            else
                callback8 = false
                if instance3 then
                    local important = instance3:FindFirstChild("Important")
                    if important then
                        local plantsPhysical = important:FindFirstChild("Plants_Physical")
                        if plantsPhysical then
                            local v17, v18, v19 = ipairs(plantsPhysical:GetChildren())
                            for _, instance in v17, v18, v19 do
                                local fruits = instance:FindFirstChild("Fruits")
                                local list = {}
                                if fruits then
                                    local v20, v22, v24 = ipairs(fruits:GetChildren())
                                    for _, v in v20, v22, v24 do
                                        table.insert(list, v)
                                    end
                                else
                                    table.insert(list, instance)
                                end
                                local v21, v23, v25 = ipairs(list)
                                for _, instance2 in v21, v23, v25 do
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
        tbl27.Callback = tbl28
        callback9(tab, tbl27)
        callback9 = tab.CreateDivider
        callback9(tab)
        callback9 = tab.CreateSection
        callback9(tab, "Plant/Tree ESP")
        callback9 = {}
        tbl27 = tab
        local createDropdown11 = tab.CreateDropdown
        tbl28 = {}
        tbl28.Name = "Select Plant"
        tbl28.Options = arg8
        tbl29 = {}
        tbl28.CurrentOption = tbl29
        tbl28.MultipleOptions = true
        tbl28.Flag = "selectedPlant_ESP"
        function tbl29(arg11)
            callback9 = arg11
        end
        tbl28.Callback = tbl29
        local v57 = createDropdown11(tbl27, tbl28)
        tbl27 = nil
        tbl29 = tab
        tbl28 = tab.CreateInput
        callback10 = {}
        callback10.Name = "Search Plant"
        callback10.PlaceholderText = "plant"
        callback10.RemoveTextAfterFocusLost = false
        callback10.Callback = function(arg11)
            if tbl27 then
                task.cancel(tbl27)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v57:Refresh(list)
                v57:Set(callback9)
            end)
            tbl27 = v17
        end
        tbl28(tbl29, callback10)
        tbl29 = tab
        tbl28 = tab.CreateButton
        callback10 = {}
        callback10.Name = "Select All"
        callback10.Callback = function()
            if #arg8 == 0 then
                return
            end
            v57:Set(arg8)
            callback9 = arg8
        end
        tbl28(tbl29, callback10)
        tbl29 = tab
        tbl28 = tab.CreateButton
        callback10 = {}
        callback10.Name = "Clear"
        callback10.Callback = function()
            v57:Set({})
            callback9 = {}
        end
        tbl28(tbl29, callback10)
        tbl28 = false
        tbl29 = nil
        callback10 = tab.CreateToggle
        tbl31 = {}
        tbl31.Name = "Tree ESP"
        tbl31.CurrentValue = false
        tbl31.Flag = "treeESP"
        function tbl32(arg11)
            tbl28 = arg11
            if tbl28 then
                if tbl29 then
                    return
                end
                callback("Tree ESP enabled", "", 3)
                local v17 = task.spawn(function()
                    while true do
                        if not tbl28 then
                            break
                        end
                        if instance3 then
                            if 0 < #callback9 then
                                local important = instance3:FindFirstChild("Important")
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v18, v19, v20 = ipairs(plantsPhysical:GetChildren())
                                        for _, character in v18, v19, v20 do
                                            local v21 = character:IsA("Model")
                                            if v21 or character:IsA("Folder") then
                                                local treeESPBillboard = character:FindFirstChild("TreeESP_Billboard")
                                                local v22 = character.Name:lower():gsub("^easter%s+", "")
                                                local flag3 = false
                                                local v23, v24, v25 = ipairs(callback9)
                                                for _, v in v23, v24, v25 do
                                                    if v22:find(tostring(v):lower(), 1, true) then
                                                        flag3 = true
                                                        break
                                                    end
                                                end
                                                if flag3 then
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
                    tbl29 = nil
                end)
                tbl29 = v17
            else
                tbl28 = false
                if instance3 then
                    local important = instance3:FindFirstChild("Important")
                    if important then
                        local plantsPhysical = important:FindFirstChild("Plants_Physical")
                        if plantsPhysical then
                            local v, v17, v18 = ipairs(plantsPhysical:GetChildren())
                            for _, instance in v, v17, v18 do
                                local treeESPBillboard = instance:FindFirstChild("TreeESP_Billboard")
                                if treeESPBillboard then
                                    treeESPBillboard:Destroy()
                                end
                            end
                        end
                    end
                end
                if tbl29 then
                    tbl29 = nil
                end
            end
        end
        tbl31.Callback = tbl32
        callback10(tab, tbl31)
        callback10 = tab.CreateDivider
        callback10(tab)
        callback10 = tab.CreateSection
        callback10(tab, "Auto Shovel Plant")
        callback10 = {}
        tbl31 = tab
        local createDropdown12 = tab.CreateDropdown
        tbl32 = {}
        tbl32.Name = "Select Plant"
        tbl32.Options = arg8
        tbl33 = {}
        tbl32.CurrentOption = tbl33
        tbl32.MultipleOptions = true
        tbl32.Flag = "selectedPlant_autoShovel"
        function tbl33(arg11)
            callback10 = arg11
        end
        tbl32.Callback = tbl33
        local v58 = createDropdown12(tbl31, tbl32)
        tbl31 = nil
        tbl33 = tab
        tbl32 = tab.CreateInput
        callback11 = {}
        callback11.Name = "Search plant"
        callback11.PlaceholderText = "plant"
        callback11.RemoveTextAfterFocusLost = false
        callback11.Callback = function(arg11)
            if tbl31 then
                task.cancel(tbl31)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v58:Refresh(list)
                v58:Set(callback10)
            end)
            tbl31 = v17
        end
        tbl32(tbl33, callback11)
        tbl33 = tab
        tbl32 = tab.CreateButton
        callback11 = {}
        callback11.Name = "Clear plant"
        callback11.Callback = function()
            v58:Set({})
        end
        tbl32(tbl33, callback11)
        tbl32 = false
        tbl33 = nil
        callback11 = tab.CreateToggle
        tbl35 = {}
        tbl35.Name = "Auto Shovel Plant"
        tbl35.CurrentValue = false
        tbl35.Flag = "autoShovelPlant"
        function tbl36(arg11)
            tbl32 = arg11
            local v17 = tbl32
            if v17 then
                function v17(instance)
                    if not instance then
                        return false
                    end
                    if instance:GetAttribute("Favorited") == true then
                        return true
                    end
                    local v19, v20, v21 = ipairs(instance:GetChildren())
                    for _, v in v19, v20, v21 do
                        if v17(v) then
                            return true
                        end
                    end
                    return false
                end
                if tbl33 then
                    return
                end
                local v18 = task.spawn(function()
                    while true do
                        if not tbl32 then
                            break
                        end
                        if instance3 then
                            if 0 < #callback10 then
                                local important = instance3:WaitForChild("Important", 3)
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local children = plantsPhysical:GetChildren()
                                        local v19, v20, v21 = ipairs(children)
                                        for _, instance in v19, v20, v21 do
                                            local v22 = instance:IsA("Model")
                                            if v22 or instance:IsA("Folder") then
                                                if not v17(instance) then
                                                    local name = instance.Name
                                                    local flag4 = false
                                                    local v23, v24, v25 = ipairs(callback10)
                                                    for _, v in v23, v24, v25 do
                                                        if v == name or "Easter " .. v == name or "Halloween " .. v == name then
                                                            flag4 = true
                                                            break
                                                        end
                                                    end
                                                    if flag4 then
                                                        if tbl32 then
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
                    tbl33 = nil
                end)
                tbl33 = v18
            else
                tbl32 = false
                v17 = tbl33
                if v17 then
                    v17 = nil
                    tbl33 = v17
                end
            end
        end
        tbl35.Callback = tbl36
        callback11(tab, tbl35)
        local tab14 = tab
        callback11 = tab.CreateDivider
        callback11(tab14)
        local tab15 = tab
        callback11 = tab.CreateSection
        callback11(tab15, "Auto Plant Seed")
        callback11 = {}
        tbl35 = tab
        local createDropdown13 = tab.CreateDropdown
        tbl36 = {}
        tbl36.Name = "Select Seed/s"
        tbl36.Options = arg8
        tbl37 = {}
        tbl36.CurrentOption = tbl37
        tbl36.MultipleOptions = true
        tbl36.Flag = "selectedPlant_autoPlant"
        function tbl37(arg11)
            callback11 = arg11
        end
        tbl36.Callback = tbl37
        local v59 = createDropdown13(tbl35, tbl36)
        tbl35 = nil
        tbl37 = tab
        tbl36 = tab.CreateInput
        callback12 = {}
        callback12.Name = "Search seed"
        callback12.PlaceholderText = "seed"
        callback12.RemoveTextAfterFocusLost = false
        function tbl39(arg11)
            if tbl35 then
                task.cancel(tbl35)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v59:Refresh(list)
                v59:Set(callback11)
            end)
            tbl35 = v17
        end
        callback12.Callback = tbl39
        tbl36(tbl37, callback12)
        tbl37 = tab
        tbl36 = tab.CreateButton
        callback12 = {}
        callback12.Name = "Clear seed"
        function tbl39()
            v59:Set({})
        end
        callback12.Callback = tbl39
        tbl36(tbl37, callback12)
        tbl36 = nil
        callback12 = tab
        tbl37 = tab.CreateDropdown
        tbl39 = {}
        tbl39.Name = "Location"
        tbl40 = {}
        tbl40[1] = "Middle"
        tbl40[2] = "Random"
        tbl39.Options = tbl40
        tbl40 = {}
        tbl40[1] = "Random"
        tbl39.CurrentOption = tbl40
        tbl39.MultipleOptions = false
        tbl39.Flag = "autoPlantLocation"
        function tbl40(arg11)
            tbl36 = arg11[1]
        end
        tbl39.Callback = tbl40
        tbl37(callback12, tbl39)
        tbl37 = nil
        tbl39 = tab
        callback12 = tab.CreateInput
        tbl40 = {}
        tbl40.Name = "Number of seeds to plant (Fixed amount)"
        tbl40.CurrentValue = ""
        tbl40.PlaceholderText = "number"
        tbl40.RemoveTextAfterFocusLost = false
        tbl40.Flag = "numberOfSeedsToAutoPlant"
        function tab6(arg11)
            local num = tonumber(arg11)
            if num then
                tbl37 = num
            else
                tbl37 = 0
            end
        end
        tbl40.Callback = tab6
        callback12(tbl39, tbl40)
        callback12 = false
        tbl39 = nil
        tab6 = tab
        tbl40 = tab.CreateToggle
        callback13 = {}
        callback13.Name = "Auto Plant"
        callback13.CurrentValue = false
        callback13.Flag = "autoPlant"
        function str10(arg11)
            local getgenv2, callback21, str11, str12, num, v18
            callback12 = arg11
            if callback12 then
                if tbl39 then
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
                        callback21 = callback
                        str11 = "Auto plant fruits failed to load, please rejoin"
                        str12 = ""
                        num = 5
                        callback21(str11, str12, num)
                        break
                    end
                    callback21 = task
                    callback21 = callback21.wait
                    str11 = 0.5
                    callback21(str11)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Plant running", "", 3)
                function getgenv2()
                    local v
                    local instance = game.Players.LocalPlayer.Character or v
                    local character2
                    if game.Players.LocalPlayer.Character then
                        character2 = game.Players.LocalPlayer.Character
                        instance = game.Players.LocalPlayer.Character.FindFirstChildOfClass(character2, "Tool")
                    end
                    local instance8 = instance or character2
                    if instance then
                        instance8 = instance.Name
                    end
                    if instance8 then
                        local v22 = instance8:gsub("%s*%[[^%]]*%]%s*$", ""):match("^%s*(.-)%s*$")
                        return v22
                    end
                    return false
                end
                function callback21(name)
                    if not instance3 then
                        return 0
                    end
                    local important = instance3:FindFirstChild("Important")
                    if not important then
                        return 0
                    end
                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                    if not plantsPhysical then
                        return 0
                    end
                    local num2 = 0
                    local v, v19, v21 = ipairs(plantsPhysical:GetChildren())
                    for _, instance in v, v19, v21 do
                        local v22 = instance:IsA("Model")
                        if v22 or instance:IsA("Folder") then
                            if instance.Name == name then
                                num2 = num2 + 1
                            end
                        end
                    end
                    return num2
                end
                function str11(arg12)
                    local v, v19, v21 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                    for _, tool in v, v19, v21 do
                        if tool:IsA("Tool") then
                            local seed = tool:GetAttribute("Seed")
                            if seed == arg12 then
                                game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                                return true
                            end
                            if seed == "Easter " .. arg12 then
                                game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                                return "Easter"
                            end
                            if seed == "Halloween " .. arg12 then
                                game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                                return "Halloween"
                            end
                        end
                    end
                    return false
                end
                function str12(arg12, arg13)
                    local list = {}
                    local vector3 = Vector3.new(0, 0, 0)
                    list[1] = vector3
                    local num3 = 2
                    if arg13 and arg13 <= 1 then
                        return list
                    end
                    local num2 = 1
                    local function fn5(arg14, arg15)
                        table.insert(list, Vector3.new(arg14 * num3, 0, arg15 * num3))
                        num2 = num2 + 1
                    end
                    for i = 1, arg12 do
                        for i2 = 1, i do
                            fn5(i2, -i)
                            if arg13 and arg13 <= num2 then
                                return list
                            end
                        end
                        for i2 = -i + 1, i - 1 do
                            fn5(i, i2)
                            if arg13 and arg13 <= num2 then
                                return list
                            end
                        end
                        for i2 = 1, i do
                            fn5(i2, i)
                            if arg13 and arg13 <= num2 then
                                return list
                            end
                        end
                    end
                    return list
                end
                num = nil
                function v18(arg12, arg13, arg14)
                    local v19 = callback4()
                    if not v19 then
                        return
                    end
                    local vector3 = Vector3.new(8, 0, -50)
                    local v21 = v19:PointToWorldSpace(vector3)
                    local v22 = str11(arg12)
                    if v22 ~= false then
                        num = v22
                    end
                    task.wait(0.2)
                    if arg14 == "Middle" then
                        local v24 = str12(800, 800)
                        local v23, v25, v26 = ipairs(v24)
                        for _, v in v23, v25, v26 do
                            if not callback12 or arg13 <= 0 then
                                break
                            end
                            local v27 = v21 + v
                            local text
                            if num == "Easter" then
                                text = "Easter " .. arg12
                            elseif num == "Halloween" then
                                text = "Halloween " .. arg12
                            else
                                text = arg12
                            end
                            game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Plant_RE", 9000000000):FireServer(v27, text)
                            task.wait(0.2)
                            arg13 = tbl37 - callback21(text)
                            if getgenv2() ~= text .. " Seed" then
                                return
                            end
                        end
                    elseif arg14 == "Random" then
                        local plantLocations = instance3:WaitForChild("Important"):WaitForChild("Plant_Locations")
                        local list = {}
                        local v, v24, v25 = ipairs(plantLocations:GetChildren())
                        for _, basePart in v, v24, v25 do
                            if basePart.Name == "Can_Plant" then
                                if basePart:IsA("BasePart") then
                                    table.insert(list, basePart)
                                end
                            end
                        end
                        while true do
                            if not (callback12 and 0 < arg13) then
                                break
                            end
                            if #list == 0 then
                                break
                            end
                            local v23 = list[math.random(1, #list)]
                            local num2 = 1
                            local v26 = v23.CFrame:PointToWorldSpace(Vector3.new((math.random() - 0.5) * (v23.Size.X - num2 * 2), v23.Size.Y / 2, (math.random() - 0.5) * (v23.Size.Z - num2 * 2)))
                            local text
                            if num == "Easter" then
                                text = "Easter " .. arg12
                            elseif num == "Halloween" then
                                text = "Halloween " .. arg12
                            else
                                text = arg12
                            end
                            game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Plant_RE", 9000000000):FireServer(v26, text)
                            task.wait(0.2)
                            arg13 = tbl37 - callback21(text)
                            if getgenv2() ~= text .. " Seed" then
                                return
                            end
                        end
                    end
                end
                local v20 = task.spawn(function()
                    while true do
                        if not callback12 then
                            break
                        end
                        if instance3 then
                            if 0 < #callback11 then
                                if tbl37 then
                                    if 0 < tbl37 then
                                        local v19, v21, v22 = ipairs(callback11)
                                        for _, v in v19, v21, v22 do
                                            if not callback12 then
                                                break
                                            end
                                            local v23 = tbl37 - callback21(v)
                                            if 0 < v23 then
                                                local callback22 = v18
                                                local v25 = tbl36
                                                if not v25 then
                                                    v25 = "Random"
                                                end
                                                callback22(v, v23, v25)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(2)
                    end
                    tbl39 = nil
                end)
                tbl39 = v20
            else
                callback12 = false
                if tbl39 then
                    tbl39 = nil
                end
            end
        end
        callback13.Callback = str10
        tbl40(tab6, callback13)
        tab6 = tab
        tbl40 = tab.CreateDivider
        tbl40(tab6)
        tab6 = tab
        tbl40 = tab.CreateSection
        tbl40(tab6, "Auto Water Plant")
        tbl40 = {}
        callback13 = tab
        tab6 = tab.CreateDropdown
        str10 = {}
        str10.Name = "Select Plant"
        str10.Options = arg8
        tbl41 = {}
        str10.CurrentOption = tbl41
        str10.MultipleOptions = true
        str10.Flag = "selectedPlant_autoWater"
        function tbl41(arg11)
            tbl40 = arg11
        end
        str10.Callback = tbl41
        tab6 = tab6(callback13, str10)
        callback13 = nil
        tbl41 = tab
        str10 = tab.CreateInput
        tbl42 = {}
        tbl42.Name = "Search plant"
        tbl42.PlaceholderText = "plant"
        tbl42.RemoveTextAfterFocusLost = false
        function tbl43(arg11)
            if callback13 then
                task.cancel(callback13)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                tab6:Refresh(list)
                tab6:Set(tbl40)
            end)
            callback13 = v17
        end
        tbl42.Callback = tbl43
        str10(tbl41, tbl42)
        tbl41 = tab
        str10 = tab.CreateButton
        tbl42 = {}
        tbl42.Name = "Clear plant"
        function tbl43()
            tab6:Set({})
        end
        tbl42.Callback = tbl43
        str10(tbl41, tbl42)
        str10 = nil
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
                str10 = num
            else
                str10 = 2.5
            end
        end
        tbl41(tbl42, tbl43)
        tbl41 = false
        tbl42 = nil
        local tab16 = tab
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
                local v17 = task.spawn(function()
                    local function fn5(arg12)
                        local v, v18, v19 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
                        for _, tool in v, v18, v19 do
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
                            if 0 < #tbl40 then
                                local important = instance3:WaitForChild("Important", 3)
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local v18, v19, v20 = ipairs(plantsPhysical:GetChildren())
                                        for _, character in v18, v19, v20 do
                                            local v21 = character:IsA("Model")
                                            if v21 or character:IsA("Folder") then
                                                local flag3 = false
                                                local position = nil
                                                local v22, v23, v24 = ipairs(tbl40)
                                                for _, v in v22, v23, v24 do
                                                    local name = character.Name
                                                    if name == v or character.Name == "Easter " .. v or character.Name == "Halloween " .. v then
                                                        flag3 = true
                                                        break
                                                    end
                                                end
                                                if flag3 then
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
                                                        local tbl58 = {position}
                                                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Water_RE", 9000000000):FireServer(unpack(tbl58))
                                                        task.wait(str10)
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
                tbl42 = v17
            else
                tbl41 = false
                tbl42 = nil
            end
        end
        tbl44.Callback = tbl45
        tbl43(tab16, tbl44)
        local tab17 = tab
        tbl43 = tab.CreateDivider
        tbl43(tab17)
        local tab18 = tab
        tbl43 = tab.CreateSection
        tbl43(tab18, "Auto Reclaim Plant")
        tbl43 = {}
        tbl44 = tab
        local createDropdown14 = tab.CreateDropdown
        tbl45 = {}
        tbl45.Name = "Select Plant"
        tbl45.Options = arg8
        tbl46 = {}
        tbl45.CurrentOption = tbl46
        tbl45.MultipleOptions = true
        tbl45.Flag = "selectedPlant_autoReclaim"
        function tbl46(arg11)
            tbl43 = arg11
        end
        tbl45.Callback = tbl46
        local v60 = createDropdown14(tbl44, tbl45)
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
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v60:Refresh(list)
                v60:Set(tbl43)
            end)
            tbl44 = v17
        end
        tbl47.Callback = tbl48
        tbl45(tbl46, tbl47)
        tbl46 = tab
        tbl45 = tab.CreateButton
        tbl47 = {}
        tbl47.Name = "Select All"
        function tbl48()
            if arg8 then
                local list = {}
                local v17, v18, v19 = ipairs(arg8)
                for _, v in v17, v18, v19 do
                    table.insert(list, v)
                end
                v60:Set(list)
            end
        end
        tbl47.Callback = tbl48
        tbl45(tbl46, tbl47)
        tbl46 = tab
        tbl45 = tab.CreateButton
        tbl47 = {}
        tbl47.Name = "Clear plant"
        function tbl48()
            v60:Set({})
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
        tbl48.Callback = function(arg11)
            local num = tonumber(arg11)
            if num then
                tbl45 = num
            else
                tbl45 = 0
            end
        end
        tbl46(tbl47, tbl48)
        tbl46 = false
        tbl47 = nil
        local tab19 = tab
        tbl48 = tab.CreateToggle
        tbl49 = {}
        tbl49.Name = "Auto Reclaim Plant"
        tbl49.CurrentValue = false
        tbl49.Flag = "autoReclaimPlant"
        function tbl50(arg11)
            local v17, v18, v19
            tbl46 = arg11
            v17 = tbl46
            if v17 then
                function v17(instance)
                    if not instance then
                        return false
                    end
                    if instance:GetAttribute("Favorited") == true then
                        return true
                    end
                    local v21, v22, v23 = ipairs(instance:GetChildren())
                    for _, v in v21, v22, v23 do
                        if v17(v) then
                            return true
                        end
                    end
                    return false
                end
                function v18(instance)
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
                function v19(instance)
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
                local v20 = task.spawn(function()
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
                                        local v21, v22, v23 = ipairs(plantsPhysical:GetChildren())
                                        for _, instance in v21, v22, v23 do
                                            local v24 = instance:IsA("Model")
                                            if v24 or instance:IsA("Folder") then
                                                local flag3 = false
                                                local v25, v26, v27 = ipairs(tbl43)
                                                for _, v in v25, v26, v27 do
                                                    local name = instance.Name
                                                    if name == v or instance.Name == "Easter " .. v or instance.Name == "Halloween " .. v then
                                                        flag3 = true
                                                        break
                                                    end
                                                end
                                                if tbl46 and flag3 then
                                                    if v19(instance) then
                                                        if not v17(instance) then
                                                            if v18(instance) then
                                                                callback3("Reclaimer")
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
                tbl47 = v20
            else
                tbl46 = false
                v17 = tbl47
                if v17 then
                    v17 = nil
                    tbl47 = v17
                end
            end
        end
        tbl49.Callback = tbl50
        tbl48(tab19, tbl49)
        local tab20 = tab
        tbl48 = tab.CreateDivider
        tbl48(tab20)
        local tab21 = tab
        tbl48 = tab.CreateSection
        tbl48(tab21, "Auto Trowel (1 time cycle, snapshot player location)")
        tbl48 = {}
        tbl49 = tab
        local createDropdown15 = tab.CreateDropdown
        tbl50 = {}
        tbl50.Name = "Select Plant"
        tbl50.Options = arg8
        tbl51 = {}
        tbl50.CurrentOption = tbl51
        tbl50.MultipleOptions = true
        tbl50.Flag = "selectedPlant_autoTrowel"
        function tbl51(arg11)
            tbl48 = arg11
        end
        tbl50.Callback = tbl51
        local v61 = createDropdown15(tbl49, tbl50)
        tbl49 = nil
        tbl51 = tab
        tbl50 = tab.CreateInput
        callback14 = {}
        callback14.Name = "Search plant"
        callback14.PlaceholderText = "plant"
        callback14.RemoveTextAfterFocusLost = false
        function tab7(arg11)
            if tbl49 then
                task.cancel(tbl49)
            end
            local v17 = task.delay(0.5, function()
                local list = {}
                local text = string.lower(arg11)
                if text == "" then
                    list = arg8
                else
                    local v18, v19, v20 = ipairs(arg8)
                    for _, v in v18, v19, v20 do
                        if string.find(string.lower(v), text, 1, true) then
                            table.insert(list, v)
                        end
                    end
                end
                v61:Refresh(list)
                v61:Set(tbl48)
            end)
            tbl49 = v17
        end
        callback14.Callback = tab7
        tbl50(tbl51, callback14)
        tbl51 = tab
        tbl50 = tab.CreateButton
        callback14 = {}
        callback14.Name = "Select All"
        function tab7()
            if arg8 then
                local list = {}
                local v17, v18, v19 = ipairs(arg8)
                for _, v in v17, v18, v19 do
                    table.insert(list, v)
                end
                v61:Set(list)
            end
        end
        callback14.Callback = tab7
        tbl50(tbl51, callback14)
        tbl51 = tab
        tbl50 = tab.CreateButton
        callback14 = {}
        callback14.Name = "Clear plant"
        function tab7()
            v61:Set({})
            tbl48 = {}
        end
        callback14.Callback = tab7
        tbl50(tbl51, callback14)
        tbl50 = false
        tbl51 = nil
        tab7 = tab
        callback14 = tab.CreateToggle
        local tbl68 = {
            Name = "Auto Trowel",
            CurrentValue = false,
            Flag = "autoTrowelPlant",
        }
        function tab8(arg11)
            local callback23
            tbl50 = arg11
            if tbl50 then
                if tbl51 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback23 = callback
                        callback23("UI failed to load, please rejoin", "", 5)
                        return
                    end
                    callback23 = task
                    callback23 = callback23.wait
                    callback23(0.5)
                end
                task.wait(1)
                function callback23()
                    local character = game:GetService("Players").LocalPlayer.Character
                    if not character then
                        return false
                    end
                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                    if not humanoidRootPart then
                        return false
                    end
                    local v = humanoidRootPart.Position + Vector3.new(0, 5, 0)
                    local vector3 = Vector3.new(0, -100, 0)
                    local v19 = RaycastParams.new()
                    v19.FilterType = Enum.RaycastFilterType.Exclude
                    v19.FilterDescendantsInstances = {character}
                    local raycastResult = workspace:Raycast(v, vector3, v19)
                    if not raycastResult then
                        return false
                    end
                    local position = raycastResult.Position
                    local lookVector = humanoidRootPart.CFrame.LookVector
                    local vector32 = Vector3.new(lookVector.X, 0, lookVector.Z)
                    if vector32.Magnitude <= 0 then
                        return CFrame.new(position)
                    end
                    local cFrame = CFrame.lookAt(position, position + vector32.Unit)
                    return cFrame
                end
                callback("Auto Trowel running", "", 3)
                local v18 = task.spawn(function()
                    local list = {}
                    local tool = nil
                    game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                    if callback2("Trowel") then
                        task.wait()
                        local character = game:GetService("Players").LocalPlayer.Character
                        if character then
                            tool = character:FindFirstChildOfClass("Tool")
                        end
                    end
                    if not tool then
                        tbl51 = nil
                        return
                    end
                    while true do
                        if not tbl50 then
                            break
                        end
                        if instance3 then
                            if 0 < #tbl48 then
                                local important = instance3:FindFirstChild("Important")
                                local v19 = callback23()
                                if important then
                                    local plantsPhysical = important:FindFirstChild("Plants_Physical")
                                    if plantsPhysical then
                                        local flag3 = false
                                        local v20, v21, v22 = ipairs(plantsPhysical:GetChildren())
                                        for _, instance in v20, v21, v22 do
                                            if not tbl50 then
                                                break
                                            end
                                            local v23 = instance:IsA("Model")
                                            if v23 or instance:IsA("Folder") then
                                                if not list[instance] then
                                                    local flag4 = false
                                                    local v24, v25, v26 = ipairs(tbl48)
                                                    for _, v in v24, v25, v26 do
                                                        local name = instance.Name
                                                        if name == v or instance.Name == "Easter " .. v or instance.Name == "Halloween " .. v then
                                                            flag4 = true
                                                            break
                                                        end
                                                    end
                                                    if flag4 then
                                                        flag3 = true
                                                        local trowelRemote = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("TrowelRemote")
                                                        if trowelRemote:InvokeServer("Pickup", tool, instance) ~= false and v19 then
                                                            if trowelRemote:InvokeServer("Place", tool, instance, v19) ~= false then
                                                                list[instance] = true
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        if not flag3 then
                                            table.clear(list)
                                            task.wait(0.5)
                                        end
                                    else
                                        task.wait(2)
                                    end
                                else
                                    task.wait(2)
                                end
                            end
                        end
                        return task.wait(0.2)
                    end
                    tbl51 = nil
                end)
                tbl51 = v18
            else
                tbl50 = false
                if tbl51 then
                    tbl51 = nil
                end
            end
        end
        tbl68.Callback = tab8
        callback14(tab7, tbl68)
        tab7 = tab
        callback14 = tab.CreateDivider
        callback14(tab7)
        tab7 = tab
        callback14 = tab.CreateSection
        callback14(tab7, "Auto Fav/Unfav Fruits (in Backpack)")
        callback14 = nil
        tab7 = nil
        tab8 = tab
        local createDropdown16 = tab.CreateDropdown
        callback15 = {}
        callback15.Name = "Select Fruit"
        callback15.Options = arg8
        tbl55 = {}
        callback15.CurrentOption = tbl55
        callback15.MultipleOptions = false
        callback15.Flag = "selectedFruit_autoFavUnfav"
        function tbl55(arg11)
        end
        callback15.Callback = tbl55
        local v62 = createDropdown16(tab8, callback15)
        tab8 = nil
        tbl55 = tab
        callback15 = tab.CreateInput
        callback15(tbl55, {
            Name = "Search fruit",
            PlaceholderText = "fruit",
            RemoveTextAfterFocusLost = false,
            Callback = function(value)
                if tab8 then
                    task.cancel(tab8)
                end
                local v17 = task.delay(0.5, function()
                    local list = {}
                    local text = string.lower(value)
                    if text == "" then
                        list = arg8
                    else
                        local v18, v19, v20 = ipairs(arg8)
                        for _, v in v18, v19, v20 do
                            if string.find(string.lower(v), text, 1, true) then
                                table.insert(list, v)
                            end
                        end
                    end
                    v62:Refresh(list)
                    v62:Set(v62.Options[1])
                end)
                tab8 = v17
            end,
        })
        tbl55 = tab
        callback15 = tab.CreateButton
        callback15(tbl55, {
            Name = "Clear fruit",
            Callback = function()
                v62:Set({"None"})
            end,
        })
        tbl55 = tab
        callback15 = tab.CreateToggle
        callback15(tbl55, {
            Name = "Auto Favorite Fruit",
            CurrentValue = false,
            Flag = "autoFavFruits",
            Callback = function(value)
                callback14 = value
                if callback14 then
                    if tab7 then
                        return
                    end
                    local v17 = task.spawn(function()
                        local localPlayer = game:GetService("Players").LocalPlayer
                        local favoriteItem = game:GetService("ReplicatedStorage").GameEvents.Favorite_Item
                        local backpack = localPlayer:WaitForChild("Backpack")
                        while true do
                            if not callback14 then
                                break
                            end
                            if backpack then
                                local v18, v19, v20 = ipairs(backpack:GetChildren())
                                for _, v in v18, v19, v20 do
                                    local b = v:GetAttribute("b")
                                    local d = v:GetAttribute("d")
                                    local f = v:GetAttribute("f")
                                    if v62.CurrentOption[1] then
                                        if v62.CurrentOption[1] ~= "None" then
                                            if f == v62.CurrentOption[1] and b == "j" and d == false then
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
                        tab7 = nil
                    end)
                    tab7 = v17
                else
                    callback14 = false
                    tab7 = nil
                end
            end,
        })
        callback15 = nil
        tbl55 = nil
        tab:CreateToggle({
            Name = "Auto Unfavorite Fruits",
            CurrentValue = false,
            Flag = "autoUnfavFruits",
            Callback = function(value)
                callback15 = value
                if callback15 then
                    if tbl55 then
                        return
                    end
                    local v17 = task.spawn(function()
                        local localPlayer = game:GetService("Players").LocalPlayer
                        local favoriteItem = game:GetService("ReplicatedStorage").GameEvents.Favorite_Item
                        local backpack = localPlayer:WaitForChild("Backpack")
                        while true do
                            if not callback15 then
                                break
                            end
                            if backpack then
                                local v18, v19, v20 = ipairs(backpack:GetChildren())
                                for _, v in v18, v19, v20 do
                                    local b = v:GetAttribute("b")
                                    local d = v:GetAttribute("d")
                                    local f = v:GetAttribute("f")
                                    if v62.CurrentOption[1] then
                                        if v62.CurrentOption[1] ~= "None" then
                                            if f == v62.CurrentOption[1] and b == "j" and d == true then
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
                        tbl55 = nil
                    end)
                    tbl55 = v17
                else
                    callback15 = false
                    tbl55 = nil
                end
            end,
        })
        tab:CreateDivider()
    end,
}
