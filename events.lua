--[[ ZeroVector Premium Report
  Services: ReplicatedStorage, Players
  Remotes: remote:FireServer, anubisEvent.AncientArc.Submit:FireServer, anubisEvent.AncientArc.Restart:InvokeServer, anubisEvent.AnubisCoinsSell.Sell:FireServer, anubisEvent.AncientTrials.TrialsSubmit:FireServer, forChild4.Sync:FireServer, anubisEvent.AnubisScale.Submit:InvokeServer, ReplicatedStorage.GameEvents.Crops.Collect:FireServer, anubisEvent.AnubisScale.Finish:InvokeServer, ReplicatedStorage.GameEvents.Events.ThanksgivingEvent.StartTurkeyHunt:InvokeServer ...
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
return {
    init = function(arg, callback, window, arg2, arg3, arg4, arg5, callback2, callback3, arg6, arg7, arg8, arg9, callback4, arg10)
        local createSection6, tab2, createToggle9, tab3, tbl, tbl2, tab4, callback5, tab5, tbl4, tbl5, tab6, callback6, tab7, callback7, tab8, tbl8, tbl9, flag, createToggle, tab9, tbl11, createDropdown, tab10, tbl12, tbl13, createToggle10, tab11, callback8, tab12, callback9, tab13, callback10, tbl16, tab14, callback11, tbl18, list, callback12, tbl20, tbl21, tab15, tbl22, createToggle2, tab16, callback13, tab17, callback14, tbl25, tbl26, createToggle3, tab18, tbl27, str9, v33, v34, createSection, tab19, callback15, tbl28, instance4, tbl29, str11, str12, tbl30, ipairs3, str14, str15, createSection2, tab20, callback16, v38
        local tab = window:CreateTab("Event")
        local function fn(name)
            local v, v2, v39 = ipairs(game.Players.LocalPlayer:WaitForChild("Backpack"):GetChildren())
            for _, tool in v, v2, v39 do
                if tool:IsA("Tool") then
                    if tool.Name == name then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(tool)
                        return true
                    end
                end
            end
            return false
        end
        local function fn2()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data = module:GetData()
            return data and data.SpecialCurrency or false
        end
        local instance3 = callback2()
        local function fn3(instance, arg11, arg12, arg13)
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
            local cframe = CFrame.new(pivot.Position + pivot.LookVector * 6 + Vector3.new(arg11, arg12, arg13)) * pivot.Rotation
            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
            humanoidRootPart.CFrame = cframe
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
            return humanoidRootPart
        end
        local function fn4()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            return module:GetData()
        end
        local function fn5()
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            local num = 0
            local v, v2, v39 = ipairs(workspace:GetDescendants())
            for _, instance in v, v2, v39 do
                local instance9 = instance
                if instance.IsA(instance9, "ProximityPrompt") then
                    if instance.Enabled then
                        local parent = instance.Parent
                        local cframe = parent or instance9
                        if parent then
                            local v41 = parent:IsA("BasePart")
                            cframe = parent or v41
                            if not cframe or not parent then
                                cframe = parent:FindFirstChildWhichIsA("BasePart", true)
                                if not cframe then
                                    cframe = instance:FindFirstAncestorWhichIsA("BasePart")
                                end
                            end
                        end
                        if cframe then
                            if (humanoidRootPart.Position - cframe.Position).Magnitude <= 10 then
                                num = num + 1
                                if 0 < instance.HoldDuration then
                                    local v41 = pcall(function()
                                        instance:InputHoldBegin()
                                        task.wait(instance.HoldDuration)
                                        instance:InputHoldEnd()
                                    end)
                                elseif typeof(fireproximityprompt) == "function" then
                                    pcall(function()
                                        fireproximityprompt(instance)
                                    end)
                                end
                            end
                        end
                    end
                end
            end
            return num
        end
        local function fn6(arg11, name)
            local localPlayer = game:GetService("Players").LocalPlayer
            local character = localPlayer.Character
            if not character then
                character = localPlayer.CharacterAdded:Wait()
            end
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
            local num = 0
            local v, v2, v39 = ipairs(workspace:GetDescendants())
            for _, instance in v, v2, v39 do
                local instance10 = instance
                local v40 = instance.IsA(instance10, "ProximityPrompt")
                if v40 then
                    if instance.Enabled then
                        local parent = instance.Parent
                        local cframe = parent or instance10
                        if parent then
                            local v64 = parent:IsA("BasePart")
                            cframe = parent or v64
                            if not cframe or not parent then
                                cframe = parent:FindFirstChildWhichIsA("BasePart", true)
                                if not cframe then
                                    cframe = instance:FindFirstAncestorWhichIsA("BasePart")
                                end
                            end
                        end
                        if cframe then
                            if cframe:FindFirstAncestor(name) or cframe.Name == name or parent.Name == name then
                                if arg11 >= (humanoidRootPart.Position - cframe.Position).Magnitude then
                                    num = num + 1
                                    if 0 < instance.HoldDuration then
                                        pcall(function()
                                            instance:InputHoldBegin()
                                            task.wait(instance.HoldDuration)
                                            instance:InputHoldEnd()
                                        end)
                                    elseif typeof(fireproximityprompt) == "function" then
                                        pcall(function()
                                            fireproximityprompt(instance)
                                        end)
                                    end
                                    task.wait(0.3)
                                end
                            end
                        end
                    end
                end
            end
            return num
        end
        local Players = game:GetService("Players")
        tab2 = tab
        createSection6 = tab.CreateSection
        createSection6(tab2, "Anubis Event - Part 1")
        createSection6 = false
        tab2 = nil
        tab3 = tab
        createToggle9 = tab.CreateToggle
        tbl = {}
        tbl.Name = "Auto Collect Required Fruit"
        tbl.CurrentValue = false
        tbl.Flag = "autoCollectRequiredFruit"
        function tbl2(arg11)
            local getgenv2, callback17, str16
            createSection6 = arg11
            if createSection6 then
                if tab2 then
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
                        callback17 = callback
                        str16 = "UI failed to load, please rejoin"
                        callback17(str16, "", 5)
                        return
                    end
                    callback17 = task
                    callback17 = callback17.wait
                    str16 = 0.5
                    callback17(str16)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Collect Required Fruit running", "", 3)
                function getgenv2(arg12, arg13, arg14)
                    local num2 = 0
                    if not instance3 then
                        return
                    end
                    local tbl35 = {}
                    local v40, v41, v64 = pairs(arg12)
                    for k, v in v40, v41, v64 do
                        tbl35[k] = true
                    end
                    local num3 = 3
                    local num = num3
                    local important = instance3:WaitForChild("Important", num)
                    if not important then
                        return
                    end
                    local child = important:WaitForChild("Plants_Physical", num3)
                    if not child then
                        return
                    end
                    local child2 = child
                    local children = child.GetChildren(child2)
                    local ReplicatedStorage = game:GetService("ReplicatedStorage")
                    local waitForChild = ReplicatedStorage.WaitForChild
                    local instance = waitForChild(ReplicatedStorage, "GameEvents", 5)
                    local waitForChild2 = instance.WaitForChild
                    local instance2 = waitForChild2(instance, "Crops", 5)
                    local waitForChild3 = instance2.WaitForChild
                    local remote = waitForChild3(instance2, "Collect", 5)
                    local v69, v70, v71 = ipairs(children)
                    for _, model in v69, v70, v71 do
                        if not createSection6 then
                            return num2
                        end
                        local fruits = model:FindFirstChild("Fruits")
                        if fruits then
                            local v, v73, v74 = ipairs(fruits:GetChildren())
                            for _, model2 in v, v73, v74 do
                                if not createSection6 then
                                    return num2
                                end
                                local v75 = tbl35[model2.Name]
                                if v75 then
                                    if not (arg14 and arg14 ~= "") or model2:GetAttribute(arg14) then
                                        if model2:IsA("Model") then
                                            remote:FireServer({model2})
                                            num2 = num2 + 1
                                            if arg13 <= num2 then
                                                return num2
                                            end
                                            task.wait(0.01)
                                        end
                                    end
                                end
                            end
                        end
                        if not createSection6 then
                            return num2
                        end
                        local v72 = tbl35[model.Name]
                        if v72 then
                            if not (arg14 and arg14 ~= "") or model:GetAttribute(arg14) then
                                if model:IsA("Model") then
                                    task.spawn(function()
                                        remote:FireServer({model})
                                    end)
                                    num2 = num2 + 1
                                    if arg13 <= num2 then
                                        return num2
                                    end
                                    task.wait(0.01)
                                end
                            end
                        end
                    end
                    return num2
                end
                function callback17()
                    local match = string.match(workspace.Interaction.AnubisEventModel.AncientArc.Important.ThoughtBubblePart.Target.Holder.Trait.Text, "<b>([^<]+)</b>")
                    if match then
                        return match
                    end
                    return false
                end
                function str16()
                    local module = require(game:GetService("ReplicatedStorage").Modules.PlantTraitsData)
                    local v = module[callback17()]
                    if v then
                        getgenv2(v, math.huge, nil)
                    end
                end
                local v39 = task.spawn(function()
                    while true do
                        if not createSection6 then
                            break
                        end
                        str16()
                        task.wait(2)
                    end
                    tab2 = nil
                end)
                tab2 = v39
            else
                createSection6 = false
                if tab2 then
                    tab2 = nil
                end
            end
        end
        tbl.Callback = tbl2
        createToggle9(tab3, tbl)
        createToggle9 = 5
        tbl = tab
        tab3 = tab.CreateInput
        tbl2 = {}
        tbl2.Name = "Submit delay (default 5)"
        tbl2.CurrentValue = ""
        tbl2.PlaceholderText = "5"
        tbl2.RemoveTextAfterFocusLost = false
        tbl2.Flag = "autoSubmitDelay_event"
        function tab4(arg11)
            local num = tonumber(arg11)
            if num and 0 < num then
                createToggle9 = num
            else
                createToggle9 = 5
            end
        end
        tbl2.Callback = tab4
        tab3(tbl, tbl2)
        tab3 = false
        tbl = nil
        tab4 = tab
        tbl2 = tab.CreateToggle
        callback5 = {}
        callback5.Name = "Auto Submit All"
        callback5.CurrentValue = false
        callback5.Flag = "autoSubmitAll"
        function tab5(arg11)
            tab3 = arg11
            if tab3 then
                if tbl then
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
                callback("Auto Submit All running", "", 3)
                local v = task.spawn(function()
                    local localPlayer = game:GetService("Players").LocalPlayer
                    local character = localPlayer.Character
                    if not character then
                        character = localPlayer.CharacterAdded:Wait()
                    end
                    local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                    while true do
                        if not tab3 then
                            break
                        end
                        local cframe = humanoidRootPart.CFrame
                        fn3(workspace.Interaction.AnubisEventModel.AncientArc.Important.NPC, 0, 0, 0)
                        task.wait(0.5)
                        local anubisEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Events", 9000000000):WaitForChild("AnubisEvent", 9000000000)
                        anubisEvent:WaitForChild("AncientArc", 9000000000):WaitForChild("Submit", 9000000000):FireServer({Token = 1, Mode = "All"})
                        task.wait(1)
                        humanoidRootPart.CFrame = cframe
                        task.wait(createToggle9)
                    end
                    tbl = nil
                end)
                tbl = v
            else
                tab3 = false
                if tbl then
                    tbl = nil
                end
            end
        end
        callback5.Callback = tab5
        tbl2(tab4, callback5)
        tbl2 = false
        tab4 = nil
        tab5 = tab
        callback5 = tab.CreateToggle
        tbl4 = {}
        tbl4.Name = "Auto Reset"
        tbl4.CurrentValue = false
        tbl4.Flag = "autoReset"
        function tbl5(arg11)
            local getgenv2
            tbl2 = arg11
            if tbl2 then
                if tab4 then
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
                getgenv2("Auto Reset running", "", 3)
                function getgenv2()
                    if workspace.Interaction.AnubisEventModel.AncientArc.Important.ThoughtBubblePart.Target.Holder.Trait.Text == "Talk to me to restart!" then
                        return true
                    end
                    return false
                end
                local v = task.spawn(function()
                    while true do
                        if not tbl2 then
                            break
                        end
                        if getgenv2() then
                            local tbl35 = {}
                            local anubisEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Events", 9000000000):WaitForChild("AnubisEvent", 9000000000)
                            anubisEvent:WaitForChild("AncientArc", 9000000000):WaitForChild("Restart", 9000000000):InvokeServer(unpack(tbl35))
                        end
                        task.wait(2)
                    end
                    tab4 = nil
                end)
                tab4 = v
            else
                tbl2 = false
            end
        end
        tbl4.Callback = tbl5
        callback5(tab5, tbl4)
        tab5 = tab
        callback5 = tab.CreateDivider
        callback5(tab5)
        callback5 = 5
        tbl4 = tab
        tab5 = tab.CreateInput
        tbl5 = {}
        tbl5.Name = "Sell delay (default 5)"
        tbl5.CurrentValue = ""
        tbl5.PlaceholderText = "5"
        tbl5.RemoveTextAfterFocusLost = false
        tbl5.Flag = "autoSellDelay_event"
        function tab6(arg11)
            local num = tonumber(arg11)
            if num and 0 < num then
                callback5 = num
            else
                callback5 = 5
            end
        end
        tbl5.Callback = tab6
        tab5(tbl4, tbl5)
        tab5 = false
        tbl4 = nil
        tab6 = tab
        tbl5 = tab.CreateToggle
        callback6 = {}
        callback6.Name = "Auto Sell All Hieroglyphic"
        callback6.CurrentValue = false
        callback6.Flag = "autoSellAll"
        function tab7(arg11)
            tab5 = arg11
            if tab5 then
                if tbl4 then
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
                callback("Auto Sell All running", "", 3)
                local v = task.spawn(function()
                    local localPlayer = game:GetService("Players").LocalPlayer
                    local character = localPlayer.Character
                    if not character then
                        character = localPlayer.CharacterAdded:Wait()
                    end
                    local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                    while true do
                        if not tab5 then
                            break
                        end
                        local cframe = humanoidRootPart.CFrame
                        fn3(workspace.Interaction.AnubisEventModel["Trader Tina"], 0, 0, 0)
                        task.wait(0.5)
                        local anubisEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Events", 9000000000):WaitForChild("AnubisEvent", 9000000000)
                        anubisEvent:WaitForChild("AnubisCoinsSell", 9000000000):WaitForChild("Sell", 9000000000):FireServer("SellAll")
                        task.wait(1)
                        humanoidRootPart.CFrame = cframe
                        task.wait(callback5)
                    end
                    tbl4 = nil
                end)
                tbl4 = v
            else
                tab5 = false
                if tbl4 then
                    tbl4 = nil
                end
            end
        end
        callback6.Callback = tab7
        tbl5(tab6, callback6)
        tab6 = tab
        tbl5 = tab.CreateDivider
        tbl5(tab6)
        tbl5 = false
        tab6 = nil
        tab7 = tab
        callback6 = tab.CreateToggle
        callback7 = {}
        callback7.Name = "Auto Charge Obelisks"
        callback7.CurrentValue = false
        callback7.Flag = "autoChargeObelisks"
        function tab8(arg11)
            tbl5 = arg11
            if tbl5 then
                if tab6 then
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
                callback("Auto Charge Obelisks running", "", 3)
                local v = task.spawn(function()
                    while true do
                        if not tbl5 then
                            break
                        end
                        local empoweredAnubisObelisks = workspace:FindFirstChild("EmpoweredAnubisObelisks")
                        if empoweredAnubisObelisks then
                            local v2, v39, v40 = ipairs(empoweredAnubisObelisks:GetChildren())
                            for _, instance in v2, v39, v40 do
                                if not tbl5 then
                                    break
                                end
                                local union = instance:FindFirstChild("Union")
                                if union then
                                    union = instance.Union:FindFirstChild("PowerGui")
                                    if union then
                                        union = instance.Union.PowerGui:FindFirstChild("Label")
                                    end
                                end
                                if not union or union.Text ~= "Charged!" then
                                    for i = 1, 10 do
                                        if not tbl5 then
                                            break
                                        end
                                        fn3(instance, 0, 0, 0)
                                        task.wait(0.05)
                                        fn5()
                                        task.wait(0.05)
                                    end
                                end
                            end
                        end
                        task.wait(1)
                    end
                    tab6 = nil
                end)
                tab6 = v
            else
                tbl5 = false
            end
        end
        callback7.Callback = tab8
        callback6(tab7, callback7)
        tab7 = tab
        callback6 = tab.CreateDivider
        callback6(tab7)
        tab7 = tab
        callback6 = tab.CreateSection
        callback6(tab7, "Anubis Event - Part 2")
        tab7 = tab
        callback6 = tab.CreateParagraph
        callback7 = {}
        callback7.Title = "Ancient Trial"
        callback7.Content = "(Obby)"
        callback6(tab7, callback7)
        callback6 = false
        tab7 = nil
        tab8 = tab
        callback7 = tab.CreateToggle
        tbl8 = {}
        tbl8.Name = "Auto Collect Trial Fruits"
        tbl8.CurrentValue = false
        tbl8.Flag = "autoCollectTrialFruits"
        function tbl9(arg11)
            local getgenv2, callback18, str16, str17, num
            callback6 = arg11
            if callback6 then
                if tab7 then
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
                        callback18 = callback
                        str16 = "UI failed to load, please rejoin"
                        str17 = ""
                        num = 5
                        callback18(str16, str17, num)
                        return
                    end
                    callback18 = task
                    callback18 = callback18.wait
                    str16 = 0.5
                    callback18(str16)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Collect Trial Fruits running", "", 3)
                function getgenv2()
                    local name3 = "Interaction"
                    local instance2 = workspace:FindFirstChild(name3)
                    local instance5 = instance2 or workspace
                    local str18
                    if instance2 then
                        name3 = instance2
                        local findFirstChild2 = instance2.FindFirstChild
                        str18 = "AncientTrialsModel"
                        instance5 = findFirstChild2(name3, str18)
                    end
                    local instance6 = instance5 or name3
                    local str19
                    if instance5 then
                        str18 = instance5
                        local findFirstChild2 = instance5.FindFirstChild
                        str19 = "Important"
                        instance6 = findFirstChild2(str18, str19)
                    end
                    local instance7 = instance6 or str18
                    local str20
                    if instance6 then
                        str19 = instance6
                        local findFirstChild2 = instance6.FindFirstChild
                        str20 = "TimerBoard"
                        instance7 = findFirstChild2(str19, str20)
                    end
                    local instance8 = instance7 or str19
                    if instance7 then
                        str20 = instance7
                        instance8 = instance7.FindFirstChild(str20, "CooldownTimerBillboard")
                    end
                    local label = instance8 or str20
                    if instance8 then
                        label = instance8:FindFirstChild("Timer")
                    end
                    if label then
                        local contentText = label.ContentText
                        if not contentText then
                            contentText = label.Text
                        end
                        return contentText
                    end
                    return nil
                end
                function callback18()
                    local name4 = "Interaction"
                    local instance2 = workspace:FindFirstChild(name4)
                    local instance5 = instance2 or workspace
                    local str18
                    if instance2 then
                        name4 = instance2
                        local findFirstChild2 = instance2.FindFirstChild
                        str18 = "AncientTrialsModel"
                        instance5 = findFirstChild2(name4, str18)
                    end
                    local instance6 = instance5 or name4
                    local str19
                    if instance5 then
                        str18 = instance5
                        local findFirstChild2 = instance5.FindFirstChild
                        str19 = "Important"
                        instance6 = findFirstChild2(str18, str19)
                    end
                    local instance7 = instance6 or str18
                    local str20
                    if instance6 then
                        str19 = instance6
                        local findFirstChild2 = instance6.FindFirstChild
                        str20 = "TimerBoard"
                        instance7 = findFirstChild2(str19, str20)
                    end
                    local instance8 = instance7 or str19
                    if instance7 then
                        str20 = instance7
                        instance8 = instance7.FindFirstChild(str20, "OpenTimerBillboard")
                    end
                    local label = instance8 or str20
                    if instance8 then
                        label = instance8:FindFirstChild("Timer")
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
                function str16(arg12, arg13, arg14)
                    local num3 = 0
                    if not instance3 then
                        return
                    end
                    local tbl35 = {}
                    local v40, v41, v64 = pairs(arg12)
                    for k, v in v40, v41, v64 do
                        tbl35[k] = true
                    end
                    local num4 = 3
                    local num2 = num4
                    local important = instance3:WaitForChild("Important", num2)
                    if not important then
                        return
                    end
                    local child = important:WaitForChild("Plants_Physical", num4)
                    if not child then
                        return
                    end
                    local child2 = child
                    local children = child.GetChildren(child2)
                    local ReplicatedStorage = game:GetService("ReplicatedStorage")
                    local waitForChild = ReplicatedStorage.WaitForChild
                    local instance = waitForChild(ReplicatedStorage, "GameEvents", 5)
                    local waitForChild2 = instance.WaitForChild
                    local instance2 = waitForChild2(instance, "Crops", 5)
                    local waitForChild3 = instance2.WaitForChild
                    local remote = waitForChild3(instance2, "Collect", 5)
                    local v69, v70, v71 = ipairs(children)
                    for _, model in v69, v70, v71 do
                        if not callback6 then
                            return num3
                        end
                        local fruits = model:FindFirstChild("Fruits")
                        if fruits then
                            local v, v73, v74 = ipairs(fruits:GetChildren())
                            for _, model2 in v, v73, v74 do
                                if not callback6 then
                                    return num3
                                end
                                local v75 = tbl35[model2.Name]
                                if v75 then
                                    if not (arg14 and arg14 ~= "") or model2:GetAttribute(arg14) then
                                        if model2:IsA("Model") then
                                            remote:FireServer({model2})
                                            num3 = num3 + 1
                                            if arg13 <= num3 then
                                                return num3
                                            end
                                            task.wait(0.01)
                                        end
                                    end
                                end
                            end
                        end
                        if not callback6 then
                            return num3
                        end
                        local v72 = tbl35[model.Name]
                        if v72 then
                            if not (arg14 and arg14 ~= "") or model:GetAttribute(arg14) then
                                if model:IsA("Model") then
                                    task.spawn(function()
                                        remote:FireServer({model})
                                    end)
                                    num3 = num3 + 1
                                    if arg13 <= num3 then
                                        return num3
                                    end
                                    task.wait(0.01)
                                end
                            end
                        end
                    end
                    return num3
                end
                function str17()
                    local match = string.match(workspace.Interaction.AncientTrialsModel.Important.TrialNPC.AncientTrailsBillboard.BubbleBillboard.BG.TextLabel.Text, '<font color="#%x+">([^<]+)</font>')
                    if match then
                        return match
                    end
                    return false
                end
                function num()
                    local module = require(game:GetService("ReplicatedStorage").Modules.PlantTraitsData)
                    local v = module[str17()]
                    if v then
                        str16(v, math.huge, nil)
                    end
                end
                local v39 = task.spawn(function()
                    while true do
                        if not callback6 then
                            break
                        end
                        if not callback18() then
                            if getgenv2() == "" then
                                num()
                                task.wait(2)
                            end
                        else
                            task.wait(2)
                        end
                    end
                    tab7 = nil
                end)
                tab7 = v39
            else
                callback6 = false
                if tab7 then
                    tab7 = nil
                end
            end
        end
        tbl8.Callback = tbl9
        callback7(tab8, tbl8)
        callback7 = 5
        tbl8 = tab
        tab8 = tab.CreateInput
        tbl9 = {}
        tbl9.Name = "Submit delay (default 5)"
        tbl9.CurrentValue = ""
        tbl9.PlaceholderText = "5"
        tbl9.RemoveTextAfterFocusLost = false
        tbl9.Flag = "autoSubmitDelayTrial_event"
        function flag(arg11)
            local num = tonumber(arg11)
            if num and 0 < num then
                callback7 = num
            else
                callback7 = 5
            end
        end
        tbl9.Callback = flag
        tab8(tbl8, tbl9)
        tab8 = false
        tbl8 = nil
        tbl9 = false
        flag = false
        tab9 = tab
        createToggle = tab.CreateToggle
        local tbl10 = {
            Name = "Auto Submit Trial Fruits",
            CurrentValue = false,
            Flag = "autoSubmitTrialFruits",
        }
        tbl10.Callback = function(arg11)
            local getgenv2, callback19
            tab8 = arg11
            if tab8 then
                if tbl8 then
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
                        callback19 = callback
                        callback19("UI failed to load, please rejoin", "", 5)
                        return
                    end
                    callback19 = task
                    callback19 = callback19.wait
                    callback19(0.5)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Submit Trial Fruits running", "", 3)
                function getgenv2()
                    local name5 = "Interaction"
                    local instance2 = workspace:FindFirstChild(name5)
                    local instance5 = instance2 or workspace
                    local str16
                    if instance2 then
                        name5 = instance2
                        local findFirstChild2 = instance2.FindFirstChild
                        str16 = "AncientTrialsModel"
                        instance5 = findFirstChild2(name5, str16)
                    end
                    local instance6 = instance5 or name5
                    local str17
                    if instance5 then
                        str16 = instance5
                        local findFirstChild2 = instance5.FindFirstChild
                        str17 = "Important"
                        instance6 = findFirstChild2(str16, str17)
                    end
                    local instance7 = instance6 or str16
                    local str18
                    if instance6 then
                        str17 = instance6
                        local findFirstChild2 = instance6.FindFirstChild
                        str18 = "TimerBoard"
                        instance7 = findFirstChild2(str17, str18)
                    end
                    local instance8 = instance7 or str17
                    if instance7 then
                        str18 = instance7
                        instance8 = instance7.FindFirstChild(str18, "CooldownTimerBillboard")
                    end
                    local label = instance8 or str18
                    if instance8 then
                        label = instance8:FindFirstChild("Timer")
                    end
                    if label then
                        local contentText = label.ContentText
                        if not contentText then
                            contentText = label.Text
                        end
                        return contentText
                    end
                    return nil
                end
                function callback19()
                    local name6 = "Interaction"
                    local instance2 = workspace:FindFirstChild(name6)
                    local instance5 = instance2 or workspace
                    local str16
                    if instance2 then
                        name6 = instance2
                        local findFirstChild2 = instance2.FindFirstChild
                        str16 = "AncientTrialsModel"
                        instance5 = findFirstChild2(name6, str16)
                    end
                    local instance6 = instance5 or name6
                    local str17
                    if instance5 then
                        str16 = instance5
                        local findFirstChild2 = instance5.FindFirstChild
                        str17 = "Important"
                        instance6 = findFirstChild2(str16, str17)
                    end
                    local instance7 = instance6 or str16
                    local str18
                    if instance6 then
                        str17 = instance6
                        local findFirstChild2 = instance6.FindFirstChild
                        str18 = "TimerBoard"
                        instance7 = findFirstChild2(str17, str18)
                    end
                    local instance8 = instance7 or str17
                    if instance7 then
                        str18 = instance7
                        instance8 = instance7.FindFirstChild(str18, "OpenTimerBillboard")
                    end
                    local label = instance8 or str18
                    if instance8 then
                        label = instance8:FindFirstChild("Timer")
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
                local v2 = task.spawn(function()
                    local localPlayer = game:GetService("Players").LocalPlayer
                    local character = localPlayer.Character
                    if not character then
                        character = localPlayer.CharacterAdded:Wait()
                    end
                    local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                    while true do
                        if not tab8 then
                            break
                        end
                        if not callback19() then
                            if getgenv2() == "" then
                                local cframe = humanoidRootPart.CFrame
                                fn3(workspace.Interaction.AncientTrialsModel.Important.TrialNPC, 0, 0, 0)
                                task.wait(0.5)
                                local anubisEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Events", 9000000000):WaitForChild("AnubisEvent", 9000000000)
                                anubisEvent:WaitForChild("AncientTrials", 9000000000):WaitForChild("TrialsSubmit", 9000000000):FireServer("All")
                                task.wait(1)
                                humanoidRootPart.CFrame = cframe
                                tbl9 = true
                                flag = true
                                task.wait(callback7)
                            end
                        else
                            task.wait(2)
                        end
                    end
                    tbl8 = nil
                end)
                tbl8 = v2
            else
                tab8 = false
                if tbl8 then
                    tbl8 = nil
                end
            end
        end
        createToggle(tab9, tbl10)
        createToggle = false
        tab9 = nil
        local createToggle6 = tab.CreateToggle
        tbl11 = {}
        tbl11.Name = "Auto Obby"
        tbl11.CurrentValue = false
        tbl11.Flag = "autoObby"
        function createDropdown(arg11)
            local getgenv2, callback20, str16
            createToggle = arg11
            if createToggle then
                if tab9 then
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
                        callback20 = callback
                        str16 = "UI failed to load, please rejoin"
                        callback20(str16, "", 5)
                        return
                    end
                    callback20 = task
                    callback20 = callback20.wait
                    str16 = 0.5
                    callback20(str16)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Obby running", "", 3)
                function getgenv2()
                    local name7 = "Interaction"
                    local instance2 = workspace:FindFirstChild(name7)
                    local instance5 = instance2 or workspace
                    local str17
                    if instance2 then
                        name7 = instance2
                        local findFirstChild2 = instance2.FindFirstChild
                        str17 = "AncientTrialsModel"
                        instance5 = findFirstChild2(name7, str17)
                    end
                    local instance6 = instance5 or name7
                    local str18
                    if instance5 then
                        str17 = instance5
                        local findFirstChild2 = instance5.FindFirstChild
                        str18 = "Important"
                        instance6 = findFirstChild2(str17, str18)
                    end
                    local instance7 = instance6 or str17
                    local str19
                    if instance6 then
                        str18 = instance6
                        local findFirstChild2 = instance6.FindFirstChild
                        str19 = "TimerBoard"
                        instance7 = findFirstChild2(str18, str19)
                    end
                    local instance8 = instance7 or str18
                    if instance7 then
                        str19 = instance7
                        instance8 = instance7.FindFirstChild(str19, "CooldownTimerBillboard")
                    end
                    local label = instance8 or str19
                    if instance8 then
                        label = instance8:FindFirstChild("Timer")
                    end
                    if label then
                        local contentText = label.ContentText
                        if not contentText then
                            contentText = label.Text
                        end
                        return contentText
                    end
                    return nil
                end
                function callback20()
                    local name8 = "Interaction"
                    local instance2 = workspace:FindFirstChild(name8)
                    local instance5 = instance2 or workspace
                    local str17
                    if instance2 then
                        name8 = instance2
                        local findFirstChild2 = instance2.FindFirstChild
                        str17 = "AncientTrialsModel"
                        instance5 = findFirstChild2(name8, str17)
                    end
                    local instance6 = instance5 or name8
                    local str18
                    if instance5 then
                        str17 = instance5
                        local findFirstChild2 = instance5.FindFirstChild
                        str18 = "Important"
                        instance6 = findFirstChild2(str17, str18)
                    end
                    local instance7 = instance6 or str17
                    local str19
                    if instance6 then
                        str18 = instance6
                        local findFirstChild2 = instance6.FindFirstChild
                        str19 = "TimerBoard"
                        instance7 = findFirstChild2(str18, str19)
                    end
                    local instance8 = instance7 or str18
                    if instance7 then
                        str19 = instance7
                        instance8 = instance7.FindFirstChild(str19, "OpenTimerBillboard")
                    end
                    local label = instance8 or str19
                    if instance8 then
                        label = instance8:FindFirstChild("Timer")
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
                function str16()
                    if tbl9 then
                        local localPlayer = game:GetService("Players").LocalPlayer
                        local character = localPlayer.Character
                        if not character then
                            character = localPlayer.CharacterAdded:Wait()
                        end
                        local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                        local cframe = humanoidRootPart.CFrame
                        task.wait()
                        fn3(workspace.Interaction.AncientTrialsModel.Saved.GoldenChest.EventChest, 0, 0, 0)
                        task.wait(1)
                        if fn5() then
                            tbl9 = false
                        end
                        task.wait(2)
                        humanoidRootPart.CFrame = cframe
                    end
                end
                flag = true
                tbl9 = true
                local v2 = task.spawn(function()
                    while true do
                        if not createToggle then
                            break
                        end
                        if getgenv2() == "" then
                            if callback20() then
                                if flag then
                                    local name9 = "Interaction"
                                    local instance6 = workspace:FindFirstChild(name9)
                                    local instance7 = instance6 or workspace
                                    if instance6 then
                                        name9 = instance6
                                        instance7 = instance6.FindFirstChild(name9, "AncientTrialsModel")
                                    end
                                    local instance8 = instance7 or name9
                                    if instance7 then
                                        instance8 = instance7:FindFirstChild("Obbies")
                                    end
                                    if instance8 then
                                        local v40, v41, v64 = ipairs(instance8:GetChildren())
                                        for _, instance in v40, v41, v64 do
                                            if not createToggle then
                                                break
                                            end
                                            local rewardPoints = instance:FindFirstChild("RewardPoints")
                                            if rewardPoints then
                                                local children = rewardPoints:GetChildren()
                                                local v65, v66, v67 = ipairs(children)
                                                for _, instance2 in v65, v66, v67 do
                                                    if not createToggle then
                                                        break
                                                    end
                                                    if instance2.Parent == rewardPoints then
                                                        fn3(instance2, 0, 0, 0)
                                                        task.wait(0.1)
                                                        fn5()
                                                    end
                                                end
                                            end
                                        end
                                        flag = false
                                    end
                                end
                            end
                        end
                        task.wait(2)
                        if getgenv2() == "" then
                            if callback20() then
                                if tbl9 then
                                    str16()
                                end
                            end
                        end
                        task.wait(5)
                    end
                    tab9 = nil
                end)
                tab9 = v2
            else
                createToggle = false
                if tab9 then
                    tab9 = nil
                end
            end
        end
        tbl11.Callback = createDropdown
        createToggle6(tab, tbl11)
        local createDivider = tab.CreateDivider
        createDivider(tab)
        local createParagraph2 = tab.CreateParagraph
        tbl11 = {}
        tbl11.Title = "Anubis Scale"
        tbl11.Content = "(Weight Matching Event)"
        createParagraph2(tab, tbl11)
        local createSection4 = tab.CreateSection
        createSection4(tab, "Anubis Event - Part 3")
        local tbl14 = {Godly = 1, Good = 0.99, Fair = 0.91, Poor = 0.8}
        local tbl19 = {Godly = 0.99, Good = 0.92, Fair = 0.8, Poor = 0.51}
        tbl11 = nil
        tab10 = tab
        createDropdown = tab.CreateDropdown
        tbl12 = {}
        tbl12.Name = "Target Reward"
        tbl13 = {}
        tbl13[1] = "Godly"
        tbl13[2] = "Good"
        tbl13[3] = "Fair"
        tbl13[4] = "Poor"
        tbl12.Options = tbl13
        tbl13 = {}
        tbl13[1] = "Godly"
        tbl12.CurrentOption = tbl13
        tbl12.MultipleOptions = false
        tbl12.Flag = "dropdownTargetScaleTierReward"
        function tbl13(arg11)
            tbl11 = arg11[1]
        end
        tbl12.Callback = tbl13
        createDropdown(tab10, tbl12)
        createDropdown = false
        tab10 = nil
        tbl12 = 0
        tbl13 = false
        local function fn7()
            local v = game
            local service = game.GetService(v, "ReplicatedStorage")
            v = service
            local forChild = service.WaitForChild(v, "GameEvents")
            v = forChild
            local forChild2 = forChild.WaitForChild(v, "Events")
            v = forChild2
            local forChild3 = forChild2.WaitForChild(v, "AnubisEvent")
            v = forChild3
            local forChild4 = forChild3.WaitForChild(v, "AnubisScale")
            v = nil
            local connection = forChild4:WaitForChild("State").OnClientEvent:Connect(function(arg11)
                if typeof(arg11) == "table" then
                    v = arg11
                end
            end)
            forChild4:WaitForChild("Sync"):FireServer()
            local v39 = os.clock()
            while not v do
                if not (os.clock() - v39 < 3) then
                    break
                end
                task.wait()
            end
            connection:Disconnect()
            if not v then
                return true
            end
            local num = tonumber(v.CooldownUntil)
            if not num then
                num = 0
            end
            return 0 < math.max(num - workspace:GetServerTimeNow(), 0)
        end
        tab11 = tab
        createToggle10 = tab.CreateToggle
        callback8 = {}
        callback8.Name = "Auto Collect/Submit Balance Fruits"
        callback8.CurrentValue = false
        callback8.Flag = "autoSubmitBalanceFruits"
        function tab12(arg11)
            local createDropdown3, getgenv2, str16, str17, num, v2, v39, v40
            createDropdown = arg11
            createDropdown3 = createDropdown
            if createDropdown3 then
                createDropdown3 = tab10
                if createDropdown3 then
                    return
                end
                createDropdown3 = tbl12
                createDropdown3 = createDropdown3 + 1
                tbl12 = createDropdown3
                createDropdown3 = tbl12
                local now = tick()
                while true do
                    getgenv2 = getgenv
                    getgenv2 = getgenv2()
                    getgenv2 = getgenv2.ConfigLoaded
                    if getgenv2 then
                        break
                    end
                    getgenv2 = createDropdown
                    do
                        local skipped = false
                        if getgenv2 then
                            getgenv2 = tbl12
                            if createDropdown3 == getgenv2 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            return
                        end
                    end
                    getgenv2 = tick
                    getgenv2 = getgenv2()
                    getgenv2 = getgenv2 - now
                    if 10 <= getgenv2 then
                        getgenv2 = callback
                        str16 = "UI failed to load, please rejoin"
                        str17 = ""
                        num = 5
                        getgenv2(str16, str17, num)
                        getgenv2 = false
                        createDropdown = getgenv2
                        return
                    end
                    getgenv2 = task
                    getgenv2 = getgenv2.wait
                    str16 = 0.5
                    getgenv2(str16)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = createDropdown
                do
                    local skipped = false
                    if getgenv2 then
                        getgenv2 = tbl12
                        if createDropdown3 == getgenv2 then
                            skipped = true
                        end
                    end
                    if not skipped then
                        return
                    end
                end
                getgenv2 = callback
                getgenv2("Auto Submit Balance Fruits running", "", 3)
                getgenv2 = game
                str16 = getgenv2
                getgenv2 = getgenv2.GetService
                getgenv2 = getgenv2(str16, "Players")
                getgenv2 = getgenv2.LocalPlayer
                function str16(arg12)
                    return math.floor(arg12 * 100 + 0.5) / 100
                end
                function str17()
                    local interaction = workspace:FindFirstChild("Interaction")
                    if not interaction then
                        return nil
                    end
                    local anubisScaleModel = interaction:FindFirstChild("AnubisScaleModel")
                    if not anubisScaleModel then
                        return nil
                    end
                    local findFirstChild = anubisScaleModel.FindFirstChild
                    local str18 = "Important"
                    local instance = findFirstChild(anubisScaleModel, str18)
                    local instance2 = instance or anubisScaleModel
                    if instance then
                        str18 = instance
                        instance2 = instance.FindFirstChild(str18, "Scale", true)
                    end
                    local model = instance2 or str18
                    if instance2 then
                        model = instance2:FindFirstChild("Left")
                    end
                    if not model then
                        return nil
                    end
                    local platform = model:FindFirstChild("Platform")
                    do
                        local skipped = false
                        if platform then
                            if not platform:IsA("BasePart") then
                                if platform:IsA("Model") then
                                    local primaryPart = platform.PrimaryPart
                                    if primaryPart then
                                        skipped = true
                                        if not skipped then
                                            platform = primaryPart or platform
                                        end
                                    end
                                end
                                if not skipped then
                                    platform = platform:FindFirstChildWhichIsA("BasePart", true)
                                end
                            end
                        end
                    end
                    if not platform then
                        local v65 = model:IsA("Model")
                        platform = v65 or platform
                        if v65 then
                            local primaryPart = model.PrimaryPart
                            platform = primaryPart or platform
                            if not primaryPart then
                                platform = model:FindFirstChildWhichIsA("BasePart", true)
                            end
                        end
                    end
                    if not platform then
                        return nil
                    end
                    return platform.Position + Vector3.new(0, platform.Size.Y / 2, 0)
                end
                function num(arg12, arg13)
                    local backpack = getgenv2:FindFirstChild("Backpack")
                    if not backpack then
                        return false
                    end
                    local instance11 = nil
                    local c = nil
                    local v65, v67, v68 = ipairs(backpack:GetChildren())
                    for _, instance in v65, v67, v68 do
                        if instance:GetAttribute("b") == "j" then
                            if instance:GetAttribute("d") ~= true then
                                if instance:GetAttribute("f") == arg12 then
                                    local name = instance.Name
                                    if typeof(name) == "string" then
                                        local v69 = name:match("%[([%d%.]+)kg%]")
                                        local num2 = tonumber(v69)
                                        if num2 then
                                            num2 = str16(num2)
                                        end
                                        if num2 then
                                            if math.abs(num2 - arg13) < 0.001 then
                                                instance11 = instance
                                                c = instance:GetAttribute("c")
                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    if not instance11 then
                        return false
                    end
                    if not c then
                        return false
                    end
                    task.wait(1)
                    callback4(c)
                    local v66 = str17()
                    task.wait()
                    if not fn7() then
                        local localPlayer = game:GetService("Players").LocalPlayer
                        local character = localPlayer.Character
                        if not character then
                            character = localPlayer.CharacterAdded:Wait()
                        end
                        local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                        local cframe = humanoidRootPart.CFrame
                        fn3(workspace.Interaction.AnubisScaleModel.Important.NPC, 0, 0, 0)
                        task.wait(1)
                        local tbl35 = {{UUID = c, Pan = v66}}
                        local anubisEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Events", 9000000000):WaitForChild("AnubisEvent", 9000000000)
                        anubisEvent:WaitForChild("AnubisScale", 9000000000):WaitForChild("Submit", 9000000000):InvokeServer(unpack(tbl35))
                        task.wait(1.5)
                        humanoidRootPart.CFrame = cframe
                    end
                    return true
                end
                function v2()
                    return tonumber(workspace.Interaction.AnubisScaleModel.Important.TargetWeight.Billboard.Weight.Text:match("[%d%.]+")) * tbl14[tbl11]
                end
                function v39()
                    return tonumber(workspace.Interaction.AnubisScaleModel.Important.CurrentWeight.Billboard.Weight.Text:match("[%d%.]+"))
                end
                function v40()
                    local num2, ipairs2
                    local v65 = v2()
                    local v67 = v39()
                    if not v65 or not v67 then
                        return
                    end
                    local v69 = v65 - v67
                    if v69 <= 0 then
                        return
                    end
                    local instance2 = instance3
                    local instance12
                    if instance2 then
                        instance12 = instance3
                        instance2 = instance3.FindFirstChild(instance12, "Important")
                    end
                    local instance5 = instance2 or instance12
                    if instance2 then
                        instance5 = instance2:FindFirstChild("Plants_Physical")
                    end
                    if not instance5 then
                        return
                    end
                    local collect = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("Crops"):WaitForChild("Collect")
                    while 0 < v69 do
                        if not createDropdown then
                            break
                        end
                        local instance6 = nil
                        num2 = 0
                        local num5 = 0
                        ipairs2 = ipairs
                        local v70, v71
                        ipairs2, v70, v71 = ipairs2(instance5:GetChildren())
                        for _, instance in ipairs2, v70, v71 do
                            if not createDropdown then
                                break
                            end
                            local fruits = instance:FindFirstChild("Fruits")
                            if fruits then
                                local v72, v73, v74 = ipairs(fruits:GetChildren())
                                for _, model in v72, v73, v74 do
                                    if not createDropdown then
                                        break
                                    end
                                    if model:IsA("Model") then
                                        local model3 = model
                                        local firstChild = model.FindFirstChild(model3, "Weight")
                                        local firstChild2 = firstChild or model3
                                        if firstChild then
                                            firstChild2 = tonumber(firstChild.Value)
                                        end
                                        if firstChild2 then
                                            firstChild2 = str16(firstChild2)
                                        end
                                        if firstChild2 and v69 > firstChild2 and num2 < firstChild2 then
                                            instance6 = model
                                            num2 = firstChild2
                                        end
                                        num5 = num5 + 1
                                        if num5 % 100 == 0 then
                                            task.wait()
                                        end
                                    end
                                end
                            end
                        end
                        ipairs2 = createDropdown
                        if not ipairs2 then
                            break
                        end
                        if not instance6 then
                            break
                        end
                        ipairs2 = fn7
                        ipairs2 = ipairs2()
                        if not ipairs2 then
                            ipairs2 = instance6.Name
                            callback("Collecting fruit:" .. ipairs2, tostring(num2), 3)
                            callback("Make sure it is fully grown", "", 3)
                            local tbl35 = {{instance6}}
                            game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("Crops", 5):WaitForChild("Collect", 5):FireServer(unpack(tbl35))
                            task.wait(2)
                            local success, result = pcall(function()
                                return num(ipairs2, num2)
                            end)
                            if not success then
                                break
                            end
                            if result == false then
                                break
                            end
                        end
                        ipairs2 = createDropdown
                        if not ipairs2 then
                            break
                        end
                        ipairs2 = v2
                        ipairs2 = ipairs2()
                        local ipairs4 = ipairs2
                        ipairs2 = v39
                        ipairs2 = ipairs2()
                        local ipairs5 = ipairs2
                        if not ipairs4 or not ipairs5 then
                            break
                        end
                        v69 = ipairs4 - ipairs5
                    end
                end
                local v64 = task.spawn(function()
                    local num2 = 0
                    while true do
                        if not createDropdown then
                            break
                        end
                        if createDropdown3 ~= tbl12 then
                            break
                        end
                        if not fn7() then
                            v40()
                            task.wait(1)
                            num2 = num2 + 1
                            if 60 <= num2 then
                                tbl13 = true
                                num2 = 0
                            end
                        else
                            num2 = 0
                            tbl13 = false
                        end
                        task.wait(3)
                    end
                    if createDropdown3 == tbl12 then
                        tab10 = nil
                    end
                end)
                tab10 = v64
            else
                createDropdown3 = tbl12
                createDropdown3 = createDropdown3 + 1
                tbl12 = createDropdown3
                createDropdown = false
                createDropdown3 = nil
                tab10 = createDropdown3
            end
        end
        callback8.Callback = tab12
        createToggle10(tab11, callback8)
        createToggle10 = false
        tab11 = nil
        tab12 = tab
        callback8 = tab.CreateToggle
        local tbl36 = {
            Name = "Auto Claim Rewards",
            CurrentValue = false,
            Flag = "autoClaimRewardsGodly",
        }
        tbl36.Callback = function(arg11)
            createToggle10 = arg11
            if createToggle10 then
                if tab11 then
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
                callback("Auto Claim Rewards running", "", 3)
                local v = task.spawn(function()
                    while true do
                        if not createToggle10 then
                            break
                        end
                        if not fn7() then
                            local num2 = tonumber(workspace.Interaction.AnubisScaleModel.Important.TargetWeight.Billboard.Weight.Text:match("[%d%.]+"))
                            local fn25 = function()
                                return tonumber(workspace.Interaction.AnubisScaleModel.Important.CurrentWeight.Billboard.Weight.Text:match("[%d%.]+"))
                            end
                            local v2 = fn25()
                            local flag2 = false
                            if num2 and v2 and 0 < num2 then
                                if tbl11 then
                                    local v39 = tbl19[tbl11]
                                    if v39 then
                                        flag2 = v2 >= num2 * v39
                                    end
                                end
                            end
                            if flag2 then
                                local localPlayer = game:GetService("Players").LocalPlayer
                                local character = localPlayer.Character
                                if not character then
                                    character = localPlayer.CharacterAdded:Wait()
                                end
                                local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                                local cframe = humanoidRootPart.CFrame
                                task.wait(0.1)
                                fn3(workspace.Interaction.AnubisScaleModel.Important.NPC, 0, 0, 0)
                                task.wait(2)
                                local tbl35 = {}
                                local anubisEvent = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Events", 9000000000):WaitForChild("AnubisEvent", 9000000000)
                                anubisEvent:WaitForChild("AnubisScale", 9000000000):WaitForChild("Finish", 9000000000):InvokeServer(unpack(tbl35))
                                task.wait(2.5)
                                humanoidRootPart.CFrame = cframe
                                if tbl13 then
                                    tbl13 = false
                                end
                            end
                        end
                        task.wait(2)
                    end
                    tab11 = nil
                end)
                tab11 = v
            else
                createToggle10 = false
                if tab11 then
                    tab11 = nil
                end
            end
        end
        callback8(tab12, tbl36)
        tab12 = tab
        callback8 = tab.CreateDivider
        callback8(tab12)
        tab12 = tab
        callback8 = tab.CreateParagraph
        local tbl37 = {Title = "Turkey Hunt", Content = "(Mini Update)"}
        callback8(tab12, tbl37)
        callback8 = false
        tab12 = nil
        local createToggle7 = tab.CreateToggle
        local tbl31 = {
            Name = "Auto Hunt Turkeys",
            CurrentValue = false,
            Flag = "autoHuntTurkeys",
        }
        tbl31.Callback = function(arg11)
            local getgenv2, callback21, str16, str17
            callback8 = arg11
            if callback8 then
                if tab12 then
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
                        str16 = "UI failed to load, please rejoin"
                        str17 = ""
                        callback21(str16, str17, 5)
                        return
                    end
                    callback21 = task
                    callback21 = callback21.wait
                    str16 = 0.5
                    callback21(str16)
                end
                getgenv2 = task
                getgenv2 = getgenv2.wait
                getgenv2(1)
                getgenv2 = callback
                getgenv2("Auto Hunt Turkeys running", "", 3)
                function getgenv2()
                    return workspace.ThanksgivingHuntPlatform.Holder.GUI.Timer.Text == "READY!"
                end
                function callback21()
                    return string.find(workspace.ThanksgivingHuntPlatform.Holder.GUI.Timer.Text, "Hunting", 1, true) ~= nil
                end
                function str16()
                    return game:GetService("ReplicatedStorage").GameEvents.Events.ThanksgivingEvent.StartTurkeyHunt:InvokeServer()
                end
                function str17(arg12)
                    local instance2, cframe2
                    local service = game:GetService("ReplicatedStorage")
                    local foods = service.Assets.EventAssets.ThanksgivingEvent.Foods
                    local gameEvents = service.GameEvents
                    local events = gameEvents.Events
                    local thanksgivingEvent = events.ThanksgivingEvent
                    local collectHuntItem = thanksgivingEvent.CollectHuntItem
                    local v39, v40, v41 = ipairs(arg12)
                    for _, cframe in v39, v40, v41 do
                        instance2 = foods
                        local firstChild = foods.FindFirstChild(instance2, cframe.Food)
                        if firstChild then
                            instance2 = firstChild.Clone
                            instance2 = instance2(firstChild)
                            instance2.Name = "TurkeyHuntDish"
                            local v65, v67, v69, v72, v76, v79, v82, v84, v86, v88, v91, v94, v97, v99, v101, v103, v105, v107, v109, v111
                            v65, v67, v69, v72, v76, cframe2, v79, v82, v84, v86, v88, v91, v94, v97, v99, v101, v103, v105, v107, v109, v111 = instance2:GetDescendants()
                            local v64, v66, v68 = ipairs(v65, v67, v69, v72, v76, cframe2, v79, v82, v84, v86, v88, v91, v94, v97, v99, v101, v103, v105, v107, v109, v111)
                            for _, instance in v64, v66, v68 do
                                cframe2 = instance
                                if instance.IsA(cframe2, "BasePart") then
                                    instance.Anchored = true
                                    instance.CanCollide = false
                                    instance.CanTouch = false
                                    instance.CanQuery = false
                                else
                                    cframe2 = instance
                                    if instance.IsA(cframe2, "ProximityPrompt") then
                                        cframe2 = instance
                                        instance.Destroy(cframe2)
                                    end
                                end
                            end
                            local pivot = instance2:GetPivot()
                            local vector3 = Vector3.new(math.huge, math.huge, math.huge)
                            local vector32 = Vector3.new(-math.huge, -math.huge, -math.huge)
                            local v73, v77, v80, v83, v85, v87, v89, v92, v95, v98, v100, v102, v104, v106, v108, v110, v112
                            v73, v77, cframe2, v80, v83, v85, v87, v89, v92, v95, v98, v100, v102, v104, v106, v108, v110, v112 = firstChild:GetDescendants()
                            local v70, v74, v78 = ipairs(v73, v77, cframe2, v80, v83, v85, v87, v89, v92, v95, v98, v100, v102, v104, v106, v108, v110, v112)
                            for _, basePart in v70, v74, v78 do
                                if basePart:IsA("BasePart") then
                                    local cframe3 = basePart.CFrame
                                    local pos = basePart.Size / 2
                                    local v90 = math.abs(cframe3.XVector.X) * pos.X + math.abs(cframe3.YVector.X) * pos.Y + math.abs(cframe3.ZVector.X) * pos.Z
                                    local v93 = math.abs(cframe3.XVector.Y) * pos.X + math.abs(cframe3.YVector.Y) * pos.Y + math.abs(cframe3.ZVector.Y) * pos.Z
                                    local v96 = math.abs(cframe3.XVector.Z) * pos.X + math.abs(cframe3.YVector.Z) * pos.Y + math.abs(cframe3.ZVector.Z) * pos.Z
                                    local vector33 = Vector3.new(v90, v93, v96)
                                    vector3 = vector3:Min(cframe3.Position - vector33)
                                    vector32 = vector32:Max(cframe3.Position + vector33)
                                end
                            end
                            local v71 = CFrame.new((vector3 + vector32) / 2):ToObjectSpace(pivot)
                            local v75 = (vector32.Y - vector3.Y) / 2
                            local parent = Instance.new("Part")
                            parent.Name = "HuntRoot"
                            cframe2 = Vector3
                            cframe2 = cframe2.new
                            cframe2 = cframe2(1, 1, 1)
                            parent.Size = cframe2
                            parent.Transparency = 1
                            parent.Anchored = true
                            parent.CanCollide = false
                            parent.CanTouch = false
                            parent.CanQuery = false
                            local instance13 = instance2
                            cframe2 = instance2.GetPivot
                            cframe2 = cframe2(instance13)
                            cframe2 = cframe2 * v71:Inverse()
                            parent.CFrame = cframe2
                            parent.Parent = instance2
                            cframe2 = Instance
                            cframe2 = cframe2.new
                            cframe2 = cframe2("ProximityPrompt")
                            cframe2.Style = Enum.ProximityPromptStyle.Custom
                            cframe2.ActionText = "Collect"
                            cframe2.ObjectText = firstChild.Name
                            cframe2.RequiresLineOfSight = false
                            cframe2:SetAttribute("Theme", "ShadowedPrompt")
                            cframe2.MaxActivationDistance = 10
                            cframe2.Triggered:Connect(function()
                                cframe2.Enabled = false
                                if not collectHuntItem:InvokeServer(cframe.Id) then
                                    if instance2.Parent then
                                        cframe2.Enabled = true
                                    end
                                    return
                                end
                                instance2:Destroy()
                            end)
                            cframe2.Parent = parent
                            local cFrame = CFrame.Angles(0, Random.new():NextNumber(0, math.pi * 2), 0)
                            instance2:PivotTo(CFrame.new(cframe.Position + Vector3.new(0, v75, 0)) * cFrame * v71)
                            instance2.Parent = workspace
                        end
                    end
                end
                local v2 = task.spawn(function()
                    while true do
                        if not callback8 then
                            break
                        end
                        local flag2 = true
                        local v39 = getgenv2()
                        if v39 or callback21() then
                            local localPlayer = game:GetService("Players").LocalPlayer
                            local character = localPlayer.Character
                            if not character then
                                character = localPlayer.CharacterAdded:Wait()
                            end
                            local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                            local cframe = humanoidRootPart.CFrame
                            task.wait(0.1)
                            if not callback21() then
                                fn3(workspace.ThanksgivingHuntPlatform.Turkey, 0, 0, 0)
                                task.wait(0.2)
                                local v40, v41, v64, v65 = str16()
                                do
                                    local skipped = false
                                    if not v40 or typeof(v64) ~= "table" then
                                        flag2 = false
                                        skipped = true
                                    end
                                    if not skipped then
                                        str17(v64)
                                    end
                                end
                                task.wait(0.5)
                            end
                            if flag2 then
                                local v40, v41, v64 = ipairs(workspace:GetChildren())
                                for _, instance in v40, v41, v64 do
                                    if instance.Name == "TurkeyHuntDish" then
                                        fn3(instance, 0, 0, 0)
                                        task.wait(0.5)
                                        fn6(10, "TurkeyHuntDish")
                                        task.wait(2)
                                    end
                                end
                            end
                            humanoidRootPart.CFrame = cframe
                        end
                        task.wait(3)
                    end
                    tab12 = nil
                end)
                tab12 = v2
            else
                callback8 = false
                if tab12 then
                    tab12 = nil
                end
            end
        end
        createToggle7(tab, tbl31)
        local createDivider2 = tab.CreateDivider
        createDivider2(tab)
        local createSection5 = tab.CreateSection
        createSection5(tab, "Event Shop")
        local createParagraph3 = tab.CreateParagraph
        local v3 = createParagraph3(tab, {Title = "Special Currencies:", Content = "Loading..."})
        local function fn8()
            local v2 = fn2()
            if not v2 then
                v3:Set({
                    Title = "Special Currencies:",
                    Content = "Unable to retrieve currency data",
                })
                return
            end
            local str16 = ""
            local v39, v40, v41 = pairs(v2)
            for k, v in v39, v40, v41 do
                str16 = str16 .. k .. ": " .. tostring(v) .. "\n"
            end
            v3:Set({Title = "Special Currencies:", Content = str16})
        end
        task.spawn(function()
            while true do
                fn8()
                task.wait(60)
            end
        end)
        local fn9 = function()
            local module = require(game:GetService("ReplicatedStorage").Data.EventShopData)
            local list2 = {}
            local v39, v40, v41 = pairs(module)
            for k, v in v39, v40, v41 do
                local v64, v65, v66 = pairs(v)
                for k2, v2 in v64, v65, v66 do
                    local itemType = v2.ItemType
                    if not itemType then
                        itemType = ""
                    end
                    table.insert(list2, k .. " | " .. k2 .. " | " .. tostring(itemType))
                end
            end
            return list2
        end
        local v4 = fn9()
        callback9 = task
        callback9 = callback9.wait
        callback9()
        callback9 = #v4
        if 0 < callback9 then
        end
        callback9 = {}
        tab13 = tab
        local createDropdown2 = tab.CreateDropdown
        callback10 = {}
        callback10.Name = "Select Items"
        callback10.Options = v4
        tbl16 = {}
        callback10.CurrentOption = tbl16
        callback10.MultipleOptions = true
        callback10.Flag = "autoBuyEventShopItems"
        function tbl16(arg11)
            callback9 = {}
            local v2, v39, v40 = ipairs(arg11)
            for _, v in v2, v39, v40 do
                local v41 = string.split(v, " | ")
                local v64 = v41[1]
                local v65 = v41[2]
                if v64 and v65 then
                    local v66 = callback9
                    local v67 = callback9[v64]
                    if not v67 then
                        v67 = {}
                    end
                    v66[v64] = v67
                    callback9[v64][v65] = true
                end
            end
        end
        callback10.Callback = tbl16
        local v5 = createDropdown2(tab13, callback10)
        tab13 = nil
        tbl16 = tab
        callback10 = tab.CreateInput
        local tbl32 = {
            Name = "Search",
            PlaceholderText = "Search Item...",
            RemoveTextAfterFocusLost = false,
        }
        function tab14(arg11)
            if tab13 then
                task.cancel(tab13)
            end
            local v39 = task.delay(0.5, function()
                local list2 = {}
                local text2 = string.lower(arg11)
                if text2 == "" then
                    list2 = v4
                else
                    local v2, v40, v64 = ipairs(v4)
                    for _, v in v2, v40, v64 do
                        if string.find(string.lower(v), text2, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                v5:Refresh(list2)
                local list4 = {}
                local v41, v65, v66 = pairs(callback9)
                for k, v in v41, v65, v66 do
                    local v40, v64, v67 = pairs(v)
                    for k2 in v40, v64, v67 do
                        local v68, v69, v70 = ipairs(v4)
                        for _, v2 in v68, v69, v70 do
                            local v71 = string.split(v2, " | ")
                            if v71[1] == k then
                                if v71[2] == k2 then
                                    table.insert(list4, v2)
                                    break
                                end
                            end
                        end
                    end
                end
                v5:Set(list4)
            end)
            tab13 = v39
        end
        tbl32.Callback = tab14
        callback10(tbl16, tbl32)
        tbl16 = tab
        callback10 = tab.CreateButton
        local tbl33 = {Name = "Clear"}
        function tab14()
            v5:Set({})
        end
        tbl33.Callback = tab14
        callback10(tbl16, tbl33)
        callback10 = false
        tbl16 = nil
        tab14 = tab
        local createToggle4 = tab.CreateToggle
        callback11 = {}
        callback11.Name = "Auto Buy Event Shop"
        callback11.CurrentValue = false
        callback11.Flag = "autoBuyEventShopNew"
        function tbl18(arg11)
            callback10 = arg11
            if callback10 then
                if tbl16 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("Auto buy event shop failed, please rejoin", "", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(1)
                local v41 = task.spawn(function()
                    local function fn10()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        return module:GetData()
                    end
                    while true do
                        if not callback10 then
                            break
                        end
                        local success, result = pcall(function()
                            local v64 = v5
                            do
                                local skipped = false
                                if v64 then
                                    v64 = v5.CurrentOption
                                    if v64 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    v64 = {}
                                end
                            end
                            local flag2 = true
                            local v40
                            if #v64 == 0 then
                                local num2 = 0
                                while num2 < 10 do
                                    task.wait(0.5)
                                    num2 = num2 + 0.5
                                    do
                                        local skipped = false
                                        if v5 then
                                            local currentOption = v5.CurrentOption
                                            if currentOption then
                                                skipped = true
                                                if not skipped then
                                                    v64 = currentOption or v64
                                                end
                                            end
                                        end
                                        if not skipped then
                                            v64 = {}
                                        end
                                    end
                                    if 0 < #v64 then
                                        break
                                    end
                                end
                                v40 = #v64
                                if v40 == 0 then
                                    flag2 = false
                                end
                            end
                            if flag2 then
                                local v65 = fn10()
                                local v66 = v65 or v40
                                if v65 then
                                    v66 = v65.EventShopStock
                                end
                                if v66 then
                                    local v67, v68, v69 = pairs(v66)
                                    for k, v in v67, v68, v69 do
                                        if callback9[k] then
                                            local stocks = v.Stocks
                                            if stocks then
                                                local v70, v71, v72 = pairs(stocks)
                                                for k2, v2 in v70, v71, v72 do
                                                    local stock = v2.Stock
                                                    if stock and 0 < stock then
                                                        if callback9[k][k2] == true then
                                                            for i = 1, stock do
                                                                game:GetService("ReplicatedStorage").GameEvents.BuyEventShopStock:FireServer(k2, k)
                                                                task.wait(0.15)
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                        if not success then
                            warn("autoBuyEventShop error:", result)
                        end
                        task.wait(2)
                    end
                    tbl16 = nil
                end)
                tbl16 = v41
            else
                callback10 = false
                tbl16 = nil
            end
        end
        callback11.Callback = tbl18
        local v42 = createToggle4(tab14, callback11)
        callback11 = tab
        tab14 = tab.CreateParagraph
        tbl18 = {}
        tbl18.Title = "Auto Restock:"
        tbl18.Content = "->Anubis Coin Shop only"
        tab14(callback11, tbl18)
        tab14 = nil
        tbl18 = tab
        callback11 = tab.CreateInput
        local tbl38 = {
            Name = "Sheckles Limit",
            CurrentValue = "",
            PlaceholderText = "limit",
            RemoveTextAfterFocusLost = false,
            Flag = "autoRestockBudget",
        }
        tbl38.Callback = function(arg11)
            local num = tonumber(arg11)
            if num then
                tab14 = num
            else
                tab14 = 10
            end
        end
        callback11(tbl18, tbl38)
        callback11 = false
        tbl18 = nil
        local createToggle8 = tab.CreateToggle
        createToggle8(tab, {
            Name = "Auto Restock Anubis Shop",
            CurrentValue = false,
            Flag = "autoRestockAnubisShop",
            Callback = function(value)
                local getgenv2, callback22
                callback11 = value
                if callback11 then
                    if tbl18 then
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
                            callback22 = callback
                            callback22("UI failed to load, please rejoin", "", 5)
                            return
                        end
                        callback22 = task
                        callback22 = callback22.wait
                        callback22(0.5)
                    end
                    getgenv2 = task
                    getgenv2 = getgenv2.wait
                    getgenv2(1)
                    getgenv2 = callback
                    getgenv2("Auto Restock Anubis Shop running", "", 3)
                    function getgenv2()
                        local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
                        return module:GetData()
                    end
                    function callback22()
                        local eventShopStock = getgenv2().EventShopStock
                        if not eventShopStock then
                            eventShopStock = nil
                        end
                        local v40, v41, v64 = pairs(eventShopStock)
                        for k, v in v40, v41, v64 do
                            if k == "Anubis Coin Shop" then
                                return v.RestockCost
                            end
                        end
                    end
                    local v39 = task.spawn(function()
                        while true do
                            if not callback11 then
                                break
                            end
                            if callback10 then
                                local v = callback22()
                                local str16 = "Anubis Coin Shop"
                                if tab14 then
                                    if v < tab14 then
                                        callback("Waiting 7sec for auto buy", "default delay", 7)
                                        task.wait(7)
                                        local tbl35 = {str16}
                                        game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("BuyEventShopRestock", 9000000000):FireServer(unpack(tbl35))
                                        callback("Shop restocked!", str16, 2)
                                    end
                                end
                            end
                            task.wait(2)
                        end
                        tbl18 = nil
                    end)
                    tbl18 = v39
                else
                    callback11 = false
                    if tbl18 then
                        tbl18 = nil
                    end
                end
            end,
        })
        local createDivider3 = tab.CreateDivider
        createDivider3(tab)
        local function fn11()
            local seasonPass = fn4().SeasonPass
            local num = 0
            local k3 = nil
            local v39, v40, v41 = pairs(seasonPass)
            for k, v in v39, v40, v41 do
                local v64 = k:match("(%d)$")
                local num2 = tonumber(v64)
                if num2 and num < num2 then
                    num = num2
                    k3 = k
                end
            end
            return k3
        end
        local fn22 = function(arg11)
            local v = arg11:gsub("%s+", "")
            return v
        end
        local v44, v45, v47, v48, v51, v53, v55, v56, v57, v58, v59, v60, v61, v62, v63
        v44, v45, v47, v48, list, callback12, tbl20, tbl21, v51, tab15, tbl22, createToggle2, tab16, callback13, tab17, callback14, v53, tbl25, tbl26, createToggle3, tab18, tbl27, str9, v33, v34, createSection, tab19, callback15, tbl28, instance4, tbl29, str11, str12, tbl30, ipairs3, str14, str15, createSection2, tab20, callback16, v38, v55, v56, v57, v58, v59, v60, v61, v62, v63 = fn11()
        local v43 = fn22(v44, v45, v47, v48, list, callback12, tbl20, tbl21, v51, tab15, tbl22, createToggle2, tab16, callback13, tab17, callback14, v53, tbl25, tbl26, createToggle3, tab18, tbl27, str9, v33, v34, createSection, tab19, callback15, tbl28, instance4, tbl29, str11, str12, tbl30, ipairs3, str14, str15, createSection2, tab20, callback16, v38, v55, v56, v57, v58, v59, v60, v61, v62, v63)
        task.wait()
        local fn23 = function(arg11)
            local module = require(game:GetService("ReplicatedStorage").Data.SeasonPass.SeasonPassData[arg11])
            local list2 = {}
            local shopItems = module.ShopItems
            if not shopItems then
                shopItems = {}
            end
            local v2, v39, v40 = pairs(shopItems)
            for k, v in v2, v39, v40 do
                local type2 = v.Type
                if not type2 then
                    type2 = ""
                end
                table.insert(list2, arg11 .. " | " .. k .. " | " .. tostring(type2))
            end
            return list2
        end
        local list3 = fn23(v43 .. "Data")
        local str21 = "\n"
        local v46 = table.concat(list3, str21)
        local v49 = v46 or str21
        if v46 == "" or not v46 then
            v49 = "No items found"
        end
        local text = "Possible Stocks:\n" .. v49
        list = tab
        local createSection3 = tab.CreateSection
        createSection3(list, "Season Pass")
        list = tab
        local createParagraph = tab.CreateParagraph
        callback12 = {}
        callback12.Title = "Current Season: "
        callback12.Content = "Loading.."
        local v50 = createParagraph(list, callback12)
        callback12 = v50
        list = v50.Set
        tbl20 = {}
        tbl20.Title = "Current Season:"
        tbl20.Content = v43
        list(callback12, tbl20)
        list = {}
        tbl20 = tab
        callback12 = tab.CreateDropdown
        tbl21 = {}
        tbl21.Name = "Select Items"
        tbl21.Options = list3
        tbl21.CurrentOption = {}
        tbl21.MultipleOptions = true
        tbl21.Flag = "autoBuyPassShopItems"
        tbl21.Callback = function(arg11)
            table.clear(list)
            local v2, v39, v41 = ipairs(arg11)
            for _, v in v2, v39, v41 do
                local v66 = string.split(v, " | ")
                local v67 = v66[2]
                if not v67 then
                    v67 = v66[1]
                end
                if v67 then
                    list[v67] = true
                end
            end
            local num = 0
            local v40, v64, v65 = pairs(list)
            for _, v in v40, v64, v65 do
                num = num + 1
            end
            if num ~= 0 then
            end
        end
        callback12 = callback12(tbl20, tbl21)
        tbl20 = false
        tbl21 = nil
        tab15 = tab
        local createToggle5 = tab.CreateToggle
        tbl22 = {}
        tbl22.Name = "Auto Buy Season Pass Shop"
        tbl22.CurrentValue = false
        tbl22.Flag = "autoBuySeasonPassToggle"
        function createToggle2(arg11)
            tbl20 = arg11
            if tbl20 then
                if tbl21 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("Auto buy season pass failed, please rejoin", "", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(1)
                local v41 = task.spawn(function()
                    local ReplicatedStorage = game:GetService("ReplicatedStorage")
                    local gameEvents = ReplicatedStorage.GameEvents
                    local seasonPass = gameEvents.SeasonPass
                    local buySeasonPassStock = seasonPass.BuySeasonPassStock
                    local function fn10()
                        local module = require(ReplicatedStorage.Modules.DataService)
                        return module:GetData()
                    end
                    while true do
                        if not tbl20 then
                            break
                        end
                        local success, result = pcall(function()
                            local v64 = callback12
                            do
                                local skipped = false
                                if v64 then
                                    v64 = callback12.CurrentOption
                                    if v64 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    v64 = {}
                                end
                            end
                            local flag2 = true
                            local v39
                            if #v64 == 0 then
                                local num2 = 0
                                while num2 < 10 do
                                    task.wait(0.5)
                                    num2 = num2 + 0.5
                                    local v = callback12
                                    do
                                        local skipped = false
                                        if v then
                                            local currentOption = callback12.CurrentOption
                                            if currentOption then
                                                skipped = true
                                                if not skipped then
                                                    v64 = currentOption or v64
                                                end
                                            end
                                        end
                                        if not skipped then
                                            v64 = {}
                                        end
                                    end
                                    if 0 < #v64 then
                                        break
                                    end
                                end
                                v39 = #v64
                                if v39 == 0 then
                                    flag2 = false
                                end
                            end
                            if flag2 then
                                local v65 = fn10()
                                local v66 = v65 or v39
                                if v65 then
                                    v66 = v65.SeasonPass
                                end
                                local v67 = fn11()
                                local v40
                                local v68 = v67 or (v66 or v40)
                                if v66 and v67 then
                                    v68 = v66[v67]
                                end
                                if v68 then
                                    if v68.Stocks then
                                        local v69, v70, v71 = pairs(v68.Stocks)
                                        for k, v in v69, v70, v71 do
                                            local stock = v.Stock
                                            if stock and 0 < stock then
                                                if list then
                                                    if list[k] == true then
                                                        for i = 1, stock do
                                                            if not tbl20 then
                                                                break
                                                            end
                                                            buySeasonPassStock:FireServer(k)
                                                            task.wait(0.15)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                        if not success then
                            warn("autoBuySeasonPass error:", result)
                        end
                        task.wait(2)
                    end
                    tbl21 = nil
                end)
                tbl21 = v41
            else
                tbl20 = false
                tbl21 = nil
            end
        end
        tbl22.Callback = createToggle2
        local v52 = createToggle5(tab15, tbl22)
        tab15 = false
        tbl22 = nil
        tab16 = tab
        createToggle2 = tab.CreateToggle
        callback13 = {}
        callback13.Name = "Auto Claim Extra Points"
        callback13.CurrentValue = false
        callback13.Flag = "autoClaimPoints"
        function tab17(arg11)
            tab15 = arg11
            if tab15 then
                if tbl22 then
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
                callback("Auto Claim Points running", "", 3)
                local v = task.spawn(function()
                    while true do
                        if not tab15 then
                            break
                        end
                        for i = 1, 5 do
                            if not tab15 then
                                break
                            end
                            local tbl35 = {51, false}
                            local claimSeasonPassInfReward = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("SeasonPass", 9000000000):WaitForChild("ClaimSeasonPassInfReward", 9000000000)
                            claimSeasonPassInfReward:FireServer(unpack(tbl35))
                            task.wait(math.random(2, 10) / 10)
                        end
                        task.wait(4)
                    end
                    tbl22 = nil
                end)
                tbl22 = v
            else
                tab15 = false
                if tbl22 then
                    tbl22 = nil
                end
            end
        end
        callback13.Callback = tab17
        createToggle2(tab16, callback13)
        tab16 = tab
        createToggle2 = tab.CreateDivider
        createToggle2(tab16)
        tab16 = tab
        createToggle2 = tab.CreateSection
        createToggle2(tab16, "Troll")
        tab16 = tab
        createToggle2 = tab.CreateParagraph
        callback13 = {}
        callback13.Title = "Auto attack"
        callback13.Content = "Only activates during Hill event or anytime if you have Rainbow Shovel"
        createToggle2(tab16, callback13)
        createToggle2 = false
        tab16 = nil
        tab17 = tab
        callback13 = tab.CreateToggle
        callback14 = {}
        callback14.Name = "Auto Attack Nearby (any player)"
        callback14.CurrentValue = false
        callback14.Flag = "autoAttackNearby"
        callback14.Callback = function(arg11)
            createToggle2 = arg11
            if createToggle2 then
                if tab16 then
                    return
                end
                local v = task.spawn(function()
                    local localPlayer = game:GetService("Players").LocalPlayer
                    while true do
                        if not createToggle2 then
                            break
                        end
                        local character = localPlayer.Character
                        if character then
                            if character:FindFirstChild("HumanoidRootPart") then
                                local humanoidRootPart = character.HumanoidRootPart
                                local instance = nil
                                local huge = math.huge
                                local v2, v39, v40 = ipairs(game:GetService("Players"):GetPlayers())
                                for _, player in v2, v39, v40 do
                                    if player ~= localPlayer then
                                        if player.Character then
                                            if player.Character:FindFirstChild("HumanoidRootPart") then
                                                local humanoidRootPart2 = player.Character.HumanoidRootPart
                                                local distance = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
                                                if huge > distance then
                                                    huge = distance
                                                    instance = humanoidRootPart2
                                                end
                                            end
                                        end
                                    end
                                end
                                if instance and huge <= 8 then
                                    fn("Shovel [Destroy Plants]")
                                    task.wait()
                                    local activation = localPlayer:WaitForChild("PlayerScripts"):WaitForChild("InputGateway"):WaitForChild("Activation")
                                    local remoteEvent = workspace:WaitForChild(localPlayer.Name):WaitForChild("Shovel [Destroy Plants]"):WaitForChild("RemoteEvent")
                                    local cframe = workspace.CurrentCamera.CFrame
                                    local character2 = game:GetService("Players").LocalPlayer.Character
                                    if character2 then
                                        local tool = character2:FindFirstChildOfClass("Tool")
                                        if tool then
                                            tool:Activate()
                                            local parent = instance.Parent
                                            if parent then
                                                parent = game:GetService("Players"):FindFirstChild(instance.Parent.Name)
                                            end
                                            local tbl35 = {parent}
                                            if tbl35[1] then
                                                remoteEvent:FireServer(unpack(tbl35))
                                            end
                                        end
                                    end
                                    task.wait(0.1)
                                end
                            end
                        end
                        task.wait(0.1)
                    end
                    tab16 = nil
                end)
                tab16 = v
            else
                createToggle2 = false
                if tab16 then
                    tab16 = nil
                end
            end
        end
        callback13(tab17, callback14)
        callback13 = {}
        callback14 = tab
        tab17 = tab.CreateDropdown
        local tbl34 = {Name = "Target Player/s (for teleport)"}
        tbl25 = {}
        tbl34.Options = tbl25
        tbl25 = {}
        tbl34.CurrentOption = tbl25
        tbl34.MultipleOptions = true
        tbl34.Flag = "dropdownTargetTeleports"
        function tbl25(arg11)
            callback13 = {}
            local v2, v39, v40 = ipairs(arg11)
            for _, v in v2, v39, v40 do
                callback13[v] = true
            end
        end
        tbl34.Callback = tbl25
        tab17 = tab17(callback14, tbl34)
        callback14 = tab.CreateButton
        tbl25 = {}
        tbl25.Name = "Refresh player list"
        function tbl26()
            local list2 = {}
            local v, v2, v39 = ipairs(Players:GetPlayers())
            for _, instance in v, v2, v39 do
                if instance ~= Players.LocalPlayer then
                    table.insert(list2, instance.Name)
                end
            end
            tab17:Refresh(list2)
            tab17:Set({})
        end
        tbl25.Callback = tbl26
        callback14(tab, tbl25)
        callback14 = 2
        tbl25 = tab
        local createInput = tab.CreateInput
        tbl26 = {}
        tbl26.Name = "Teleport Delay"
        tbl26.CurrentValue = ""
        tbl26.PlaceholderText = "Default 2"
        tbl26.RemoveTextAfterFocusLost = false
        tbl26.Flag = "autoTpToPlayersDelay"
        function createToggle3(arg11)
            local num = tonumber(arg11)
            if num and 0 < num then
                callback14 = num
            else
                callback14 = 2
            end
        end
        tbl26.Callback = createToggle3
        local v54 = createInput(tbl25, tbl26)
        tbl25 = false
        tbl26 = nil
        tab18 = tab
        createToggle3 = tab.CreateToggle
        tbl27 = {}
        tbl27.Name = "Auto TP Players"
        tbl27.CurrentValue = false
        tbl27.Flag = "autoTPPlayers"
        function str9(arg11)
            tbl25 = arg11
            if tbl25 then
                if tbl26 then
                    return
                end
                local v = task.spawn(function()
                    local localPlayer = Players.LocalPlayer
                    while true do
                        if not tbl25 then
                            break
                        end
                        local character = localPlayer.Character
                        if character then
                            if character:FindFirstChild("HumanoidRootPart") then
                                local humanoidRootPart = character.HumanoidRootPart
                                local v2, v39, v40 = ipairs(Players:GetPlayers())
                                for _, player in v2, v39, v40 do
                                    if not tbl25 then
                                        break
                                    end
                                    if callback13[player.Name] and player ~= localPlayer then
                                        if player.Character then
                                            if player.Character:FindFirstChild("HumanoidRootPart") then
                                                local humanoidRootPart2 = player.Character.HumanoidRootPart
                                                local offset = humanoidRootPart.Position - humanoidRootPart2.Position
                                                if offset.Magnitude == 0 then
                                                    offset = Vector3.new(0, 0, 1)
                                                end
                                                local pos = offset.Unit * 3
                                                local v41 = humanoidRootPart2.Position + Vector3.new(0, 50, 0)
                                                local vector3 = Vector3.new(0, -200, 0)
                                                local v64 = RaycastParams.new()
                                                v64.FilterDescendantsInstances = {character, player.Character}
                                                v64.FilterType = Enum.RaycastFilterType.Blacklist
                                                local raycastResult = workspace:Raycast(v41, vector3, v64)
                                                local v66
                                                if raycastResult then
                                                    v66 = raycastResult.Position.Y + 3
                                                else
                                                    v66 = humanoidRootPart2.Position.Y
                                                end
                                                humanoidRootPart.CFrame = CFrame.new(Vector3.new(humanoidRootPart2.Position.X + pos.X, v66, humanoidRootPart2.Position.Z + pos.Z), humanoidRootPart2.Position)
                                                task.wait(callback14)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        task.wait(0.1)
                    end
                    tbl26 = nil
                end)
                tbl26 = v
            else
                tbl25 = false
                if tbl26 then
                    tbl26 = nil
                end
            end
        end
        tbl27.Callback = str9
        createToggle3(tab18, tbl27)
        tab18 = tab
        createToggle3 = tab.CreateDivider
        createToggle3(tab18)
        createToggle3 = game
        tab18 = createToggle3
        createToggle3 = createToggle3.GetService
        createToggle3 = createToggle3(tab18, "ReplicatedStorage")
        tab18 = game
        tbl27 = tab18
        tab18 = tab18.GetService
        tab18 = tab18(tbl27, "MarketplaceService")
        tbl27 = {}
        str9 = {}
        function v33(arg11)
            if tbl27[arg11] then
                return tbl27[arg11]
            end
            local str16 = "N/A"
            local success, result = pcall(function()
                return tab18:GetProductInfo(arg11, Enum.InfoType.Product)
            end)
            if success and result then
                if result.PriceInRobux then
                    str16 = result.PriceInRobux
                end
            end
            tbl27[arg11] = str16
            task.wait(0.05)
            return str16
        end
        function v34()
            local tostring2
            local list2 = {}
            local num = 0
            local num2 = 0
            local num4 = 0
            callback("Starting full marketplace scan...", "", 2)
            local module = require(createToggle3.Data.ExoticPackData)
            local v39, v41, v66 = pairs(module)
            for _, v in v39, v41, v66 do
                if typeof(v) == "table" then
                    if typeof(v.Products) == "table" then
                        local v74, v77, v81 = pairs(v.Products)
                        for _, v2 in v74, v77, v81 do
                            num = num + 1
                        end
                    end
                end
            end
            callback("Batch 1 items: " .. num, "", 2)
            local v40, v64, v67 = pairs(module)
            for k, v in v40, v64, v67 do
                if typeof(v) == "table" then
                    if typeof(v.Products) == "table" then
                        local v74, v77, v81 = pairs(v.Products)
                        for k2, v2 in v74, v77, v81 do
                            local v87 = typeof(v2)
                            do
                                local skipped = false
                                if v87 == "number" then
                                    v87 = v33(v2)
                                    if v87 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    v87 = "N/A"
                                end
                            end
                            tostring2 = tostring
                            tostring2 = tostring2(k)
                            tostring2 = tostring2 .. " | QTY: " .. tostring(k2) .. " | Price: " .. tostring(v87) .. " | ID:" .. tostring(v2)
                            table.insert(list2, tostring2)
                            num4 = num4 + 1
                            if num4 % 5 == 0 then
                                tostring2 = num4
                                local text2 = "Batch 1: " .. tostring2 .. "/" .. num
                                tostring2 = ""
                                callback(text2, tostring2, 1)
                            end
                        end
                    end
                end
            end
            callback("Batch 1 done", "", 2)
            local module2 = require(createToggle3.Data.GiftData)
            local v65, v68, v70 = pairs(module2)
            for _, v in v65, v68, v70 do
                if typeof(v) == "table" then
                    num2 = num2 + 1
                end
            end
            callback("Batch 2 items: " .. num2, "", 2)
            local num5 = 0
            local v69, v71, v72 = pairs(module2)
            for k, v in v69, v71, v72 do
                if typeof(v) == "table" then
                    local normalId = v.NormalId
                    local v2 = typeof(normalId)
                    do
                        local skipped = false
                        if v2 == "number" then
                            v2 = v33(normalId)
                            if v2 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            v2 = "N/A"
                        end
                    end
                    local str16 = tostring(k)
                    tostring2 = tostring
                    tostring2 = tostring2(v2)
                    table.insert(list2, str16 .. " | Price: " .. tostring2 .. " | ID:" .. tostring(normalId))
                    num5 = num5 + 1
                    if num5 % 5 == 0 then
                        tostring2 = num2
                        callback("Batch 2: " .. num5 .. "/" .. tostring2, "", 1)
                    end
                end
            end
            callback("Batch 2 done", "", 2)
            local packs = createToggle3:WaitForChild("Data"):WaitForChild("Packs")
            local list4 = {}
            local v75, v78, v82, v84, v86, v88, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109
            v75, v78, v82, v84, v86, v88, v90, v91, tostring2, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109 = packs:GetDescendants()
            local v73, v76, v79 = ipairs(v75, v78, v82, v84, v86, v88, v90, v91, tostring2, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107, v108, v109)
            for _, moduleScript in v73, v76, v79 do
                if moduleScript:IsA("ModuleScript") then
                    table.insert(list4, moduleScript)
                end
            end
            local num6 = 0
            local num7 = 0
            callback("Scanning Packs Modules: " .. #list4, "", 2)
            local v80, v83, v85 = ipairs(list4)
            for _, instance in v80, v83, v85 do
                tostring2 = instance
                local success, result = pcall(require, tostring2)
                if success then
                    tostring2 = type
                    tostring2 = tostring2(result)
                    if tostring2 == "table" then
                        tostring2 = result.ProductId
                        if typeof(tostring2) == "number" then
                            local v = v33(tostring2)
                            local name = instance.Name
                            local success2, result2 = pcall(function()
                                return tab18:GetProductInfo(tostring2, Enum.InfoType.Product)
                            end)
                            if success2 and result2 then
                                local name2 = result2.Name
                                name = name2 or name
                                if not name2 then
                                end
                            end
                            table.insert(list2, tostring(name) .. " | Price: " .. tostring(v) .. " | ID:" .. tostring(tostring2))
                            num7 = num7 + 1
                        else
                            warn("[PACK] Missing ProductId:", instance.Name)
                        end
                    end
                else
                    tostring2 = warn
                    tostring2("[PACK] Require failed:", instance:GetFullName())
                end
                num6 = num6 + 1
                tostring2 = num6 % 3
                if tostring2 == 0 then
                    tostring2 = callback
                    tostring2("Packs: " .. num6 .. "/" .. #list4 .. " | Valid: " .. num7, "", 1)
                end
            end
            callback("Packs done. Valid: " .. num7, "", 2)
            callback("TOTAL ITEMS: " .. #list2, "", 3)
            str9 = list2
            return list2
        end
        tab19 = tab
        createSection = tab.CreateSection
        createSection(tab19, "(Tokens - SOME ITEMS MAY NOT WORK. BUY AT YOUR OWN RISK)")
        tab19 = tab
        createSection = tab.CreateSection
        createSection(tab19, "Prompt Purchase v1 (better for premium eggs)")
        tab19 = tab
        createSection = tab.CreateDropdown
        callback15 = {}
        callback15.Name = "Select Item to buy"
        tbl28 = {}
        callback15.Options = tbl28
        tbl28 = {}
        callback15.CurrentOption = tbl28
        callback15.MultipleOptions = false
        callback15.Flag = "combinedPromptSelectedV1"
        function tbl28()
        end
        callback15.Callback = tbl28
        createSection = createSection(tab19, callback15)
        tab19 = nil
        tbl28 = tab
        callback15 = tab.CreateInput
        instance4 = {}
        instance4.Name = "Search Item"
        instance4.PlaceholderText = "Search Items..."
        instance4.RemoveTextAfterFocusLost = false
        function tbl29(arg11)
            if tab19 then
                task.cancel(tab19)
            end
            local v2 = task.delay(0.4, function()
                local v39 = arg11
                if not v39 then
                    v39 = ""
                end
                local text2 = string.lower(v39)
                local list2 = {}
                if text2 == "" then
                    list2 = str9
                else
                    local v40, v41, v64 = ipairs(str9)
                    for _, v in v40, v41, v64 do
                        if string.find(string.lower(v), text2, 1, true) then
                            table.insert(list2, v)
                        end
                    end
                end
                createSection:Refresh(list2)
            end)
            tab19 = v2
        end
        instance4.Callback = tbl29
        callback15(tbl28, instance4)
        callback15 = false
        instance4 = tab
        tbl28 = tab.CreateButton
        tbl29 = {}
        tbl29.Name = "Refresh Product List"
        function str11()
            if callback15 then
                callback("Already scanning...", "", 2)
                return
            end
            callback15 = true
            task.spawn(function()
                local success, result = pcall(function()
                    return v34()
                end)
                if success then
                    if type(result) == "table" then
                        str9 = result
                        createSection:Refresh(str9, true)
                        callback("Loaded " .. #str9 .. " items", "", 3)
                    end
                else
                    callback("Scan failed", "", 3)
                end
                callback15 = false
            end)
        end
        tbl29.Callback = str11
        tbl28(instance4, tbl29)
        instance4 = tab
        tbl28 = tab.CreateButton
        tbl29 = {}
        tbl29.Name = "Try Buy (DO NOT SPAM CLICK)"
        function str11()
            local callback23
            local v2 = createSection.CurrentOption[1]
            if not v2 then
                callback23 = callback
                callback23("Please select an item", "", 3)
                return
            end
            callback23 = tonumber
            callback23 = callback23(string.match(v2, "ID:%s*(%d+)"))
            if not callback23 then
                callback("Failed to parse ProductId", "", 3)
                return
            end
            callback("Purchasing: " .. callback23, "", 2)
            local success, result = pcall(function()
                local tradeTokens = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("TradeEvents", 9000000000):WaitForChild("TradeTokens", 9000000000)
                tradeTokens:WaitForChild("Purchase", 9000000000):InvokeServer(callback23)
            end)
            if not success then
                warn(result)
                callback("Purchase failed", "", 3)
            end
        end
        tbl29.Callback = str11
        tbl28(instance4, tbl29)
        tbl28 = ""
        tbl29 = tab
        instance4 = tab.CreateInput
        str11 = {}
        str11.Name = "[Gift] Username"
        str11.PlaceholderText = "username"
        str11.RemoveTextAfterFocusLost = false
        function str12(arg11)
            tbl28 = arg11:match("^%s*(.-)%s*$"):gsub("^@", "")
        end
        str11.Callback = str12
        instance4(tbl29, str11)
        tbl29 = tab
        instance4 = tab.CreateButton
        str11 = {}
        str11.Name = "Send Gift"
        function str12()
            local callback24, callback25
            local v2 = createSection.CurrentOption[1]
            if not v2 then
                callback24 = callback
                callback25 = 3
                callback24("Please select an item", "", callback25)
                return
            end
            callback24 = tonumber
            callback25 = "ID:%s*(%d+)"
            local v39, v41, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75
            v39, v41, callback25, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75 = string.match(v2, callback25)
            callback24 = callback24(v39, v41, callback25, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75)
            if not callback24 then
                callback25 = ""
                callback("Failed to parse ProductId", callback25, 3)
                return
            end
            if tbl28 == "" then
                callback25 = ""
                callback("Please enter a username", callback25, 3)
                return
            end
            local success, result = pcall(function()
                return game:GetService("Players"):GetUserIdFromNameAsync(tbl28)
            end)
            if not success or not result then
                callback25 = callback
                callback25("Failed to find username", "", 3)
                return
            end
            callback25 = result
            local success2, result2 = pcall(function()
                local sendGiftTo = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Gift", 9000000000):WaitForChild("SendGiftTo", 9000000000)
                sendGiftTo:FireServer({targetUserId = callback25, productId = callback24})
            end)
            if success2 then
                callback("Gift request sent to " .. tbl28, "", 3)
            else
                warn(result2)
                callback("Failed to send gift request", "", 3)
            end
        end
        str11.Callback = str12
        instance4(tbl29, str11)
        tbl29 = tab
        instance4 = tab.CreateDivider
        instance4(tbl29)
        instance4 = game
        tbl29 = instance4
        instance4 = instance4.GetService
        instance4 = instance4(tbl29, "ReplicatedStorage")
        tbl29 = game
        str11 = tbl29
        tbl29 = tbl29.GetService
        tbl29 = tbl29(str11, "MarketplaceService")
        str11 = {}
        str12 = {}
        tbl30 = {}
        str15 = "X10 UFO Pet Shards | Price: 1399 | ID:3546404927"
        tbl30[1] = "X1 UFO Pet Shard | Price: 199 | ID:3546404036"
        tbl30[2] = "Horse Shoe Magnet | Price: 537 | ID:3455271745"
        tbl30[3] = str15
        ipairs3 = ipairs
        str14 = tbl30
        ipairs3, str14, str15 = ipairs3(str14)
        for _, v in ipairs3, str14, str15 do
            callback16 = table
            callback16 = callback16.insert
            v38 = str12
            callback16(v38, v)
        end
        function ipairs3(arg11)
            if str11[arg11] then
                return str11[arg11]
            end
            local success, result = pcall(function()
                return tbl29:GetProductInfo(arg11, Enum.InfoType.Product)
            end)
            if success and result then
                local name = result.Name
                if not name then
                    name = "Unknown"
                end
                local tbl35 = {Name = name}
                local description = result.Description
                if not description then
                    description = "N/A"
                end
                tbl35.Description = description
                local priceInRobux = result.PriceInRobux
                if not priceInRobux then
                    priceInRobux = "N/A"
                end
                tbl35.Price = priceInRobux
                tbl35.ProductId = arg11
                str11[arg11] = tbl35
                task.wait(0.05)
                return tbl35
            end
            str11[arg11] = false
            task.wait(0.05)
            return nil
        end
        function str14()
            local list2 = {}
            local tbl35 = {}
            local v39, v40, v41 = pairs(getgc(true))
            for _, v in v39, v40, v41 do
                if type(v) == "table" then
                    local v64, v65, v66 = pairs(v)
                    for k, v2 in v64, v65, v66 do
                        if type(k) == "string" then
                            local text2 = string.lower(k)
                            if text2 == "productid" or text2 == "product_id" or text2 == "purchaseid" then
                                if type(v2) == "number" then
                                    if math.floor(v2) == v2 then
                                        if not tbl35[v2] then
                                            tbl35[v2] = true
                                            table.insert(list2, {Id = v2, Table = v})
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            return list2
        end
        function str15()
            local list2 = {}
            local tbl35 = {}
            local v2, v40, v41 = ipairs(tbl30)
            for _, v in v2, v40, v41 do
                table.insert(list2, v)
                local num3 = tonumber(string.match(v, "ID:(%d+)"))
                if num3 then
                    tbl35[num3] = true
                end
            end
            callback("Scanning products...", "", 3)
            local v39 = str14()
            callback("Scanning: " .. #v39, "", 3)
            local num = 0
            local v64, v65, v66 = ipairs(v39)
            for _, v in v64, v65, v66 do
                local id = v.Id
                if not tbl35[id] then
                    tbl35[id] = true
                    local instance = ipairs3(id)
                    if instance then
                        table.insert(list2, tostring(instance.Name) .. " | Price: " .. tostring(instance.Price) .. " | ID:" .. tostring(id))
                    else
                        table.insert(list2, "[Unknown] | Price: N/A | ID:" .. tostring(id))
                    end
                end
                num = num + 1
                if num % 10 == 0 then
                    callback("Scanning: " .. num .. "/" .. #v39, "", 1)
                end
            end
            table.sort(list2, function(arg11, arg12)
                return arg11 < arg12
            end)
            str12 = list2
            callback("Scan Complete | Total: " .. #list2, "", 4)
            return list2
        end
        tab20 = tab
        createSection2 = tab.CreateSection
        createSection2(tab20, "Prompt Purchase v2 (shards, seeds, cosmetics)")
        tab20 = tab
        createSection2 = tab.CreateDropdown
        callback16 = {}
        callback16.Name = "Select Item to buy"
        callback16.Options = str12
        v38 = {}
        callback16.CurrentOption = v38
        callback16.MultipleOptions = false
        callback16.Flag = "combinedPromptSelected"
        function v38()
        end
        callback16.Callback = v38
        createSection2 = createSection2(tab20, callback16)
        tab20 = nil
        v38 = tab
        callback16 = tab.CreateInput
        callback16(v38, {
            Name = "Search Item",
            PlaceholderText = "Search Items...",
            RemoveTextAfterFocusLost = false,
            Callback = function(value)
                if tab20 then
                    task.cancel(tab20)
                end
                local v2 = task.delay(0.5, function()
                    local value2 = value
                    if not value2 then
                        value2 = ""
                    end
                    local text2 = string.lower(value2)
                    local list2 = {}
                    if text2 == "" then
                        list2 = str12
                    else
                        local v40, v41, v64 = ipairs(str12)
                        for _, v in v40, v41, v64 do
                            if string.find(string.lower(v), text2, 1, true) then
                                table.insert(list2, v)
                            end
                        end
                    end
                    createSection2:Refresh(list2)
                end)
                tab20 = v2
            end,
        })
        callback16 = false
        v38 = tab.CreateButton
        v38(tab, {
            Name = "Refresh Product List",
            Callback = function()
                if callback16 then
                    callback("Already scanning GC...", "", 2)
                    return
                end
                callback16 = true
                task.spawn(function()
                    local success, result = pcall(str15)
                    if success then
                        if type(result) == "table" then
                            str12 = result
                            createSection2:Refresh(str12, true)
                            callback("Loaded " .. #str12 .. " items", "", 3)
                        end
                    else
                        callback("GC scan failed", "", 3)
                    end
                    callback16 = false
                end)
            end,
        })
        v38 = tab.CreateButton
        v38(tab, {
            Name = "Try Buy (DO NOT SPAM CLICK)",
            Callback = function()
                local callback26
                local v2 = createSection2.CurrentOption[1]
                if not v2 then
                    callback26 = callback
                    callback26("No item selected", "", 3)
                    return
                end
                callback26 = tonumber
                callback26 = callback26(string.match(v2, "ID:%s*(%d+)"))
                if not callback26 then
                    callback("Invalid ProductId", "", 3)
                    return
                end
                callback("Purchasing: " .. callback26, "", 2)
                local success, result = pcall(function()
                    local tradeTokens = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("TradeEvents", 9000000000):WaitForChild("TradeTokens", 9000000000)
                    tradeTokens:WaitForChild("Purchase", 9000000000):InvokeServer(callback26)
                end)
                if not success then
                    warn(result)
                    callback("Purchase failed", "", 3)
                end
            end,
        })
        v38 = ""
        tab:CreateInput({
            Name = "[Gift] Username",
            PlaceholderText = "username",
            RemoveTextAfterFocusLost = false,
            Callback = function(value)
                v38 = value:match("^%s*(.-)%s*$"):gsub("^@", "")
            end,
        })
        tab:CreateButton({
            Name = "Send Gift",
            Callback = function()
                local callback27, getUserIdFromNameAsync
                local v2 = createSection2.CurrentOption[1]
                if not v2 then
                    callback27 = callback
                    getUserIdFromNameAsync = ""
                    callback27("No item selected", getUserIdFromNameAsync, 3)
                    return
                end
                callback27 = tonumber
                getUserIdFromNameAsync = v2
                local v39, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75
                v39, getUserIdFromNameAsync, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75 = string.match(getUserIdFromNameAsync, "ID:%s*(%d+)")
                callback27 = callback27(v39, getUserIdFromNameAsync, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75)
                if not callback27 then
                    getUserIdFromNameAsync = "Invalid ProductId"
                    callback(getUserIdFromNameAsync, "", 3)
                    return
                end
                if v38 == "" then
                    getUserIdFromNameAsync = "Please enter a username"
                    callback(getUserIdFromNameAsync, "", 3)
                    return
                end
                function getUserIdFromNameAsync()
                    return game:GetService("Players"):GetUserIdFromNameAsync(v38)
                end
                local v41
                v41, getUserIdFromNameAsync = pcall(getUserIdFromNameAsync)
                if not v41 or not getUserIdFromNameAsync then
                    callback("Failed to find username", "", 3)
                    return
                end
                local success, result = pcall(function()
                    local sendGiftTo = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("Gift", 9000000000):WaitForChild("SendGiftTo", 9000000000)
                    sendGiftTo:FireServer({
                        targetUserId = getUserIdFromNameAsync,
                        productId = callback27,
                    })
                end)
                if success then
                    callback("Gift request sent to " .. v38, "", 3)
                else
                    warn(result)
                    callback("Failed to send gift request", "", 3)
                end
            end,
        })
        tab:CreateDivider()
    end,
}



