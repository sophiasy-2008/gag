return {
    isSafeToPickPlace = true,
    init = function(instance, callback, window, arg, callback2, arg2)
        local character, v2, str2, str3, instance2, tbl, tbl2, tbl4, tbl5
        local function fn2()
            local getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2.BeastHubLoaded = false
            getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2.BeastHubRayfield = nil
            getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2.BeastHubLink = nil
            getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2.BeastHubFunctions = nil
            getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2.InfiniteJumpConnection = nil
            autoPlaceEggsEnabled = false
            autoPlaceEggsThread = nil
            getgenv2 = connectionHideProximity
            if getgenv2 then
                getgenv2 = connectionHideProximity
                local v7 = getgenv2
                getgenv2 = getgenv2.Disconnect
                getgenv2(v7)
                getgenv2 = nil
                connectionHideProximity = getgenv2
            end
            getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2 = getgenv2.BeastHubFunctions
            if getgenv2 then
                getgenv2 = getgenv
                getgenv2 = getgenv2()
                getgenv2 = getgenv2.BeastHubFunctions
                if arg._fairyAutoRejoinRunning then
                    arg._fairyAutoRejoinRunning = false
                    print("Stopped Fairy Auto Rejoin loop")
                end
            end
            getgenv2 = typeof
            getgenv2 = getgenv2(instance)
            if getgenv2 == "table" then
                getgenv2 = instance
                getgenv2 = getgenv2.Destroy
                if getgenv2 then
                    pcall(function()
                        instance:Destroy()
                    end)
                    getgenv2 = print
                    getgenv2("Rayfield destroyed via reference")
                end
            else
                getgenv2 = game
                local v7 = getgenv2
                getgenv2 = getgenv2.GetService
                getgenv2 = getgenv2(v7, "CoreGui")
                local v13 = getgenv2
                getgenv2 = getgenv2.FindFirstChild
                getgenv2 = getgenv2(v13, "Rayfield")
                if getgenv2 then
                    pcall(function()
                        getgenv2:Destroy()
                    end)
                    print("Rayfield destroyed in CoreGui")
                end
            end
            print("BeastHub closed")
        end
        character = game.Players.LocalPlayer.Character
        if not character then
            character = game.Players.LocalPlayer.CharacterAdded
            v2 = character
            character = character.Wait
            character = character(v2)
        end
        local character3 = character
        v2 = character.WaitForChild
        v2 = v2(character3, "Humanoid")
        local UserInputService = game:GetService("UserInputService")
        local RunService = game:GetService("RunService")
        local tab = window:CreateTab("Main")
        str2 = tab
        local createSection = tab.CreateSection
        createSection(str2, "Player")
        str2 = tab
        local createParagraph = tab.CreateParagraph
        str3 = {}
        str3.Title = "Shortcut Key = H"
        str3.Content = "Press H in keyboard to hide/unhide script interface"
        local v9 = createParagraph(str2, str3)
        str3 = tab
        str2 = tab.CreateSlider
        instance2 = {}
        instance2.Name = "Walk Speed"
        tbl = {}
        tbl[1] = 20
        tbl[2] = 100
        instance2.Range = tbl
        instance2.Increment = 1
        instance2.Suffix = ""
        instance2.CurrentValue = 20
        instance2.Flag = "walkSpeed"
        function tbl(arg3)
            if character then
                if character:FindFirstChildOfClass("Humanoid") then
                    local humanoid = character:FindFirstChildOfClass("Humanoid")
                    humanoid.WalkSpeed = arg3
                end
            end
        end
        instance2.Callback = tbl
        str2 = str2(str3, instance2)
        Slider_walkSpeed = str2
        str3 = tab
        str2 = tab.CreateSlider
        instance2 = {}
        instance2.Name = "Jump Power"
        tbl = {}
        tbl[1] = 50
        tbl[2] = 200
        instance2.Range = tbl
        instance2.Increment = 5
        instance2.Suffix = ""
        instance2.CurrentValue = 50
        instance2.Flag = "jumpPower"
        function tbl(arg3)
            v2.JumpPower = arg3
        end
        instance2.Callback = tbl
        str2 = str2(str3, instance2)
        Slider_jumpPower = str2
        str3 = tab
        str2 = tab.CreateToggle
        instance2 = {}
        instance2.Name = "Infinite jump"
        instance2.CurrentValue = false
        instance2.Flag = "infiniteJump"
        function tbl(arg3)
            local service = game:GetService("UserInputService")
            if arg3 then
                if not getgenv().InfiniteJumpConnection then
                    local env = getgenv()
                    local connection = service.JumpRequest:Connect(function()
                        if game.Players.LocalPlayer.Character then
                            if game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                                game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                            end
                        end
                    end)
                    env.InfiniteJumpConnection = connection
                end
            elseif getgenv().InfiniteJumpConnection then
                getgenv().InfiniteJumpConnection:Disconnect()
                local env = getgenv()
                env.InfiniteJumpConnection = nil
            end
        end
        instance2.Callback = tbl
        str2 = str2(str3, instance2)
        Toggle_infiniteJump = str2
        str2 = false
        str3 = 50
        instance2 = nil
        tbl = nil
        local tbl3 = {W = false, A = false, S = false, D = false}
        local tbl6 = {Space = false}
        local inputBegan = UserInputService.InputBegan
        local connect = inputBegan.Connect
        function tbl2(arg3, arg4)
            if arg4 then
                return
            end
            if arg3.KeyCode == Enum.KeyCode.LeftShift then
                str3 = 150
                local humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                humanoid.WalkSpeed = 100
            end
        end
        connect(inputBegan, tbl2)
        local inputEnded = UserInputService.InputEnded
        local connect2 = inputEnded.Connect
        function tbl2(arg3, arg4)
            if arg4 then
                return
            end
            if arg3.KeyCode == Enum.KeyCode.LeftShift then
                str3 = 50
                local humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                humanoid.WalkSpeed = instance.Flags.walkSpeed.CurrentValue
            end
        end
        connect2(inputEnded, tbl2)
        local inputBegan2 = UserInputService.InputBegan
        local connect3 = inputBegan2.Connect
        function tbl2(arg3)
            if arg3.KeyCode == Enum.KeyCode.W then
                tbl3.W = true
            end
            if arg3.KeyCode == Enum.KeyCode.A then
                tbl3.A = true
            end
            if arg3.KeyCode == Enum.KeyCode.S then
                tbl3.S = true
            end
            if arg3.KeyCode == Enum.KeyCode.D then
                tbl3.D = true
            end
            if arg3.KeyCode == Enum.KeyCode.Space then
                tbl6.Space = true
            end
        end
        connect3(inputBegan2, tbl2)
        local inputEnded2 = UserInputService.InputEnded
        local connect4 = inputEnded2.Connect
        function tbl2(arg3)
            if arg3.KeyCode == Enum.KeyCode.W then
                tbl3.W = false
            end
            if arg3.KeyCode == Enum.KeyCode.A then
                tbl3.A = false
            end
            if arg3.KeyCode == Enum.KeyCode.S then
                tbl3.S = false
            end
            if arg3.KeyCode == Enum.KeyCode.D then
                tbl3.D = false
            end
            if arg3.KeyCode == Enum.KeyCode.Space then
                tbl6.Space = false
            end
        end
        connect4(inputEnded2, tbl2)
        local createToggle = tab.CreateToggle
        tbl2 = {}
        tbl2.Name = "Fly (no clip)"
        tbl2.CurrentValue = false
        tbl2.Flag = "fly"
        tbl2.Callback = function(arg3)
            local v7
            str2 = arg3
            local character2 = game.Players.LocalPlayer.Character
            if character2 then
                v7 = game.Players.LocalPlayer.Character
                character2 = game.Players.LocalPlayer.Character.FindFirstChild(v7, "HumanoidRootPart")
            end
            v7 = workspace
            v7 = v7.CurrentCamera
            if str2 then
                local bodyVelocity = Instance.new("BodyVelocity")
                instance2 = bodyVelocity
                instance2.MaxForce = Vector3.new(100000, 100000, 100000)
                instance2.Velocity = Vector3.new(0, 0, 0)
                instance2.Parent = character2
                local connection = RunService.RenderStepped:Connect(function()
                    if not str2 then
                        return
                    end
                    if not game.Players.LocalPlayer.Character then
                        return
                    end
                    local humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
                    if not humanoid then
                        return
                    end
                    local vector3 = Vector3.new()
                    local touchEnabled = UserInputService.TouchEnabled
                    if touchEnabled then
                        touchEnabled = not UserInputService.KeyboardEnabled
                    end
                    if not touchEnabled then
                        if tbl3.W then
                            vector3 = vector3 + v7.CFrame.LookVector
                        end
                        if tbl3.S then
                            vector3 = vector3 - v7.CFrame.LookVector
                        end
                        if tbl3.D then
                            vector3 = vector3 + v7.CFrame.RightVector
                        end
                        if tbl3.A then
                            vector3 = vector3 - v7.CFrame.RightVector
                        end
                        if tbl6.Space then
                            vector3 = vector3 + Vector3.new(0, 1, 0)
                        end
                    else
                        local moveDirection = humanoid.MoveDirection
                        if 0 < moveDirection.Magnitude then
                            local vector32 = Vector3.new(moveDirection.X, 0, moveDirection.Z)
                            vector3 = Vector3.new(vector32.X, v7.CFrame.LookVector.Y, vector32.Z)
                        end
                    end
                    if 0 < vector3.Magnitude then
                        instance2.Velocity = vector3.Unit * str3
                    else
                        instance2.Velocity = Vector3.new(0, 0, 0)
                    end
                end)
                tbl = connection
            else
                if instance2 then
                    instance2:Destroy()
                end
                if tbl then
                    tbl:Disconnect()
                end
            end
        end
        Toggle_fly = createToggle(tab, tbl2)
        local createParagraph2 = tab.CreateParagraph
        tbl2 = {}
        tbl2.Title = "Dash"
        tbl2.Content = "F key shortcut for Fly. Left Shift key to Dash while Walking or Flying."
        local v10 = createParagraph2(tab, tbl2)
        tbl2 = tab
        local createDivider = tab.CreateDivider
        createDivider(tbl2)
        tbl2 = tab
        local createSection2 = tab.CreateSection
        createSection2(tbl2, "Server")
        tbl2 = tab
        local createButton = tab.CreateButton
        createButton(tbl2, {
            Name = "Instant rejoin",
            Callback = function()
                arg.delayedRejoin(0.1)
            end,
        })
        tbl2 = tab
        local createInput = tab.CreateInput
        local v = createInput(tbl2, {
            Name = "Auto Rejoin Delay",
            CurrentValue = "",
            PlaceholderText = "seconds",
            RemoveTextAfterFocusLost = false,
            Flag = "rejoinDelay",
            Callback = function(value) end,
        })
        tbl2 = false
        task.wait()
        local tbl7 = {
            Name = "Enable Auto Rejoin",
            CurrentValue = false,
            Flag = "autoRejoinNew",
        }
        function tbl4(arg3)
            task.wait()
            tbl2 = arg3
            task.wait()
            if tbl2 == true then
                local num3 = tonumber(v.CurrentValue)
                if num3 and 0 < num3 then
                    arg.delayedRejoin(num3)
                end
            end
        end
        tbl7.Callback = tbl4
        local toggle = tab:CreateToggle(tbl7)
        local createParagraph3 = tab.CreateParagraph
        tbl4 = {}
        tbl4.Title = "Server Hop:"
        tbl4.Content = "You must TURN OFF DELTA ANTI SCAM in Delta settings first and then REJOIN one time. Take note: turning off Delta Anti Scam will make you vulnerable to other stealer scripts, please turn off with caution and do not use untrusted scripts!"
        local v11 = createParagraph3(tab, tbl4)
        tbl4 = tab
        local createDivider2 = tab.CreateDivider
        createDivider2(tbl4)
        tbl4 = tab
        local createButton2 = tab.CreateButton
        tbl5 = {}
        tbl5.Name = "Instant Hop"
        tbl5.Callback = function()
            callback("Attempting server hop..", "", 240)
            arg.instantServerHop()
        end
        createButton2(tbl4, tbl5)
        tbl4 = tab
        local createInput2 = tab.CreateInput
        tbl5 = {}
        tbl5.Name = "Auto Server Hop Delay"
        tbl5.CurrentValue = ""
        tbl5.PlaceholderText = "seconds"
        tbl5.RemoveTextAfterFocusLost = false
        tbl5.Flag = "serverHopDelay"
        tbl5.Callback = function(arg3) end
        local v3 = createInput2(tbl4, tbl5)
        tbl4 = false
        tbl5 = nil
        task.wait()
        local createToggle2 = tab.CreateToggle
        local tbl8 = {
            Name = "Enable Auto Server Hop",
            CurrentValue = false,
            Flag = "autoServerHopNew2",
        }
        tbl8.Callback = function(arg3)
            tbl4 = arg3
            if tbl4 then
                if tbl5 then
                    return
                end
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 240 <= tick() - now then
                        callback("Auto Server Hop failed", "Please rejoin", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(3)
                callback("Auto Server Hop Enabled", "", 5)
                local v7 = task.spawn(function()
                    while true do
                        if not tbl4 then
                            break
                        end
                        local num4 = tonumber(v3.CurrentValue)
                        if num4 and 0 < num4 then
                            callback("Server hopping in:" .. tostring(num4) .. " seconds", "", 3)
                            task.wait(num4)
                            if not tbl4 then
                                break
                            end
                            callback("Attempting server hop..", "", 240)
                            arg.instantServerHopDesc()
                        else
                            task.wait(2)
                        end
                        task.wait(1)
                    end
                    tbl5 = nil
                end)
                tbl5 = v7
            else
                tbl4 = false
                if tbl5 then
                    tbl5 = nil
                end
            end
        end
        local v12 = createToggle2(tab, tbl8)
        local createDivider3 = tab.CreateDivider
        createDivider3(tab)
        local inputBegan3 = UserInputService.InputBegan
        local connect5 = inputBegan3.Connect
        connect5(inputBegan3, function(arg3, arg4)
            if arg4 then
                return
            end
            if arg3.KeyCode == Enum.KeyCode.F then
                Toggle_fly:Set(not str2)
            end
        end)
        local stepped = RunService.Stepped
        local connect6 = stepped.Connect
        connect6(stepped, function()
            if str2 then
                if character then
                    arg.setNoclip(str2)
                end
            end
        end)
        local createSection3 = tab.CreateSection
        createSection3(tab, "Script")
        tab:CreateButton({
            Name = "Reset All Settings (except Loadouts)",
            Callback = function()
                local function fn()
                    Slider_walkSpeed:Set(20)
                    Slider_jumpPower:Set(50)
                    Toggle_infiniteJump:Set(false)
                    Toggle_fly:Set(false)
                end
                if isfile then
                    if delfile then
                        if isfile("BeastHub/userConfig.rfld") then
                            delfile("BeastHub/userConfig.rfld")
                            task.wait(0.5)
                            callback2("Reset config")
                            task.wait(0.5)
                            instance:Notify({
                                Title = "BeastHub",
                                Content = "Some player effects need game rejoin to fully reset",
                                Duration = 5,
                                Image = arg2,
                            })
                            fn()
                        end
                    end
                end
            end,
        })
        tab:CreateButton({
            Name = "Exit Script",
            Image = "badge-x",
            Callback = function()
                print("Closing BeastHub..")
                fn2()
                if luckGUI then
                    if luckGUI.Parent then
                        luckGUI:Destroy()
                        print("Luck GUI destroyed")
                    end
                end
            end,
        })
        tab:CreateDivider()
    end,
}
