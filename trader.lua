--[[ ZeroVector Premium Report
  Services: Players, VirtualInputManager, GuiService, Lighting, ReplicatedStorage
  Remotes: ReplicatedStorage.GameEvents.TradeEvents.Booths.ClaimBooth:FireServer, ReplicatedStorage.GameEvents.TradeEvents.Booths.CreateListing:InvokeServer, ReplicatedStorage.GameEvents.TradeEvents.Booths.RemoveListing:InvokeServer, ReplicatedStorage.GameEvents.PetGiftingService:FireServer, service:InvokeServer
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
local tbl = {autoSnipeWebhook = false, webhookURL = ""}
tbl.init = function(arg, callback, window, arg2, arg3, arg4, arg5, arg6, arg7, callback4, arg9, callback2, arg10, arg11)
    local window2, createInput, tab2, callback5, tab3, connection, tab4, tab5, callback6, tbl5, callback7, tbl7, tab6, tab7, callback8, tbl11, callback9, tbl13, tab8, tab9, callback10, tbl17, tbl18, createToggle4, tbl20, tbl21, tbl22, instance2, tab10, name, str, num, tab11, tbl23, tbl24, tab12, callback11, tbl27, callback12, str2, str3, tab13, tab14, callback13, tbl33, callback14, tbl35, tbl36
    window2 = window
    local tab = window.CreateTab(window2, "Trader")
    window2 = tab.CreateSection
    window2(tab, "Auto Accept Gift")
    window2 = 5
    tab2 = tab
    createInput = tab.CreateInput
    callback5 = {}
    callback5.Name = "Delay to Accept"
    callback5.CurrentValue = ""
    callback5.PlaceholderText = "Seconds"
    callback5.RemoveTextAfterFocusLost = false
    callback5.Flag = "delayToAcceptGift"
    function tab3(arg12)
        local num2 = tonumber(arg12)
        if not num2 then
            num2 = 5
        end
        window2 = num2
    end
    callback5.Callback = tab3
    createInput(tab2, callback5)
    createInput = false
    tab2 = nil
    tab3 = tab
    callback5 = tab.CreateToggle
    connection = {}
    connection.Name = "Auto Accept Gifts V2"
    connection.CurrentValue = false
    connection.Flag = "autoAcceptGifts"
    connection.Callback = function(arg12)
        local getgenv2, str4
        createInput = arg12
        if createInput then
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
                    str4 = "UI failed to load, please rejoin"
                    callback(str4, "", 5)
                    return
                end
                str4 = 0.5
                task.wait(str4)
            end
            getgenv2 = task
            getgenv2 = getgenv2.wait
            getgenv2(1)
            getgenv2 = callback
            getgenv2("Auto Accept Gifts running", "", 3)
            function getgenv2()
                local playerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
                if not playerGui then
                    return nil
                end
                local findFirstChild = playerGui.FindFirstChild
                local str8 = "Gift_Notification"
                local instance = findFirstChild(playerGui, str8)
                local instance3 = instance or playerGui
                local str5
                if instance then
                    str8 = instance
                    local findFirstChild2 = instance.FindFirstChild
                    str5 = "Frame"
                    instance3 = findFirstChild2(str8, str5)
                end
                local instance4 = instance3 or str8
                local str6
                if instance3 then
                    str5 = instance3
                    local findFirstChild2 = instance3.FindFirstChild
                    str6 = "Gift_Notification"
                    instance4 = findFirstChild2(str5, str6)
                end
                local instance5 = instance4 or str5
                local str7
                if instance4 then
                    str6 = instance4
                    local findFirstChild2 = instance4.FindFirstChild
                    str7 = "Holder"
                    instance5 = findFirstChild2(str6, str7)
                end
                local instance6 = instance5 or str6
                if instance5 then
                    str7 = instance5
                    instance6 = instance5.FindFirstChild(str7, "Frame")
                end
                local guiButton = instance6 or str7
                if instance6 then
                    guiButton = instance6:FindFirstChild("Accept")
                end
                if guiButton then
                    if guiButton:IsA("GuiButton") then
                        if guiButton.Visible then
                            if guiButton.Active then
                                return guiButton
                            end
                        end
                    end
                end
                return nil
            end
            function str4(guiButton)
                if not guiButton or not guiButton:IsA("GuiButton") then
                    return false
                end
                local visible = guiButton.Visible
                if not visible or not guiButton.Active then
                    return false
                end
                local absolutePosition = guiButton.AbsolutePosition
                local num3 = 0
                for i = 1, 30 do
                    local createInput5 = createInput
                    if not createInput5 or not guiButton.Parent or not guiButton.Visible or not guiButton.Active then
                        return false
                    end
                    local absolutePosition3 = guiButton.AbsolutePosition
                    if (absolutePosition3 - absolutePosition).Magnitude <= 0.5 then
                        num3 = num3 + 1
                    else
                        num3 = 0
                    end
                    if 4 <= num3 then
                        break
                    end
                    absolutePosition = absolutePosition3
                    task.wait(0.05)
                end
                if num3 < 4 then
                    return false
                end
                local VirtualInputManager = game:GetService("VirtualInputManager")
                local guiInset = game:GetService("GuiService"):GetGuiInset()
                local absolutePosition2 = guiButton.AbsolutePosition
                local absoluteSize = guiButton.AbsoluteSize
                local v19 = absolutePosition2.X + absoluteSize.X / 2 + guiInset.X
                local v21 = absolutePosition2.Y + absoluteSize.Y / 2 + guiInset.Y
                local decline = guiButton.Parent:FindFirstChild("Decline")
                if decline then
                    if decline:IsA("GuiButton") then
                        local absolutePosition3 = decline.AbsolutePosition
                        local absoluteSize2 = decline.AbsoluteSize
                        if v19 >= absolutePosition3.X + guiInset.X then
                            return false
                        end
                    end
                end
                for i = 1, 10 do
                    local createInput6 = createInput
                    if not createInput6 or not guiButton.Parent or not guiButton.Visible or not guiButton.Active then
                        return false
                    end
                    VirtualInputManager:SendMouseMoveEvent(v19, v21, game)
                    task.wait(0.05)
                end
                VirtualInputManager:SendMouseButtonEvent(v19, v21, 0, true, game, 0)
                task.wait(0.1)
                VirtualInputManager:SendMouseButtonEvent(v19, v21, 0, false, game, 0)
                return true
            end
            local v2 = task.spawn(function()
                local num3 = 0
                while true do
                    if not createInput then
                        break
                    end
                    local v = getgenv2()
                    local v19 = os.clock()
                    if v then
                        if v19 - num3 >= window2 then
                            if str4(v) then
                                num3 = os.clock()
                            end
                        end
                    end
                    task.wait(0.3)
                end
                tab2 = nil
            end)
            tab2 = v2
        else
            createInput = false
            if tab2 then
                tab2 = nil
            end
        end
    end
    callback5(tab3, connection)
    tab3 = tab
    callback5 = tab.CreateDivider
    callback5(tab3)
    tab3 = tab
    callback5 = tab.CreateSection
    callback5(tab3, "Trading Ticket")
    tab3 = tab
    callback5 = tab.CreateButton
    connection = {}
    connection.Name = "Hide Trade ticket window"
    connection.Callback = function()
        local v, v2, v19 = pairs(game:GetService("Lighting"):GetChildren())
        for _, blurEffect in v, v2, v19 do
            if blurEffect:IsA("BlurEffect") then
                blurEffect:Destroy()
            end
        end
        workspace.CurrentCamera.FieldOfView = 70
        local tradingUI = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("TradingUI")
        if tradingUI then
            local liveTrade = tradingUI:FindFirstChild("LiveTrade")
            if liveTrade then
                if liveTrade:IsA("ScreenGui") then
                    liveTrade.Enabled = false
                else
                    liveTrade.Visible = false
                end
            end
        end
    end
    callback5(tab3, connection)
    tab3 = tab
    callback5 = tab.CreateButton
    connection = {}
    connection.Name = "Unhide Trade ticket window"
    connection.Callback = function()
        local tradingUI = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("TradingUI")
        if tradingUI then
            local liveTrade = tradingUI:FindFirstChild("LiveTrade")
            if liveTrade then
                if liveTrade:IsA("ScreenGui") then
                    liveTrade.Enabled = true
                else
                    liveTrade.Visible = true
                end
            end
        end
    end
    callback5(tab3, connection)
    tab3 = tab
    callback5 = tab.CreateDivider
    callback5(tab3)
    tab3 = tab
    callback5 = tab.CreateSection
    callback5(tab3, "Trading Booth")
    callback5 = false
    tab3 = nil
    connection = nil
    tab4 = tab
    local createToggle = tab.CreateToggle
    local tbl3 = {
        Name = "Auto Claim Booth",
        CurrentValue = false,
        Flag = "autoClaimBooth",
    }
    tbl3.Callback = function(arg12)
        local flag
        callback5 = arg12
        if callback5 then
            if tab3 then
                return
            end
            flag = false
            local notification = game:GetService("ReplicatedStorage").GameEvents.Notification
            if connection then
                connection:Disconnect()
                connection = nil
            end
            local connection2 = notification.OnClientEvent:Connect(function(label)
                local label2
                if typeof(label) == "string" then
                    label2 = label
                elseif typeof(label) == "table" then
                    if typeof(label.Text) == "string" then
                        label2 = label.Text
                    end
                end
                if label2 then
                    if label2:lower():find("you already have a booth") then
                        flag = true
                    end
                end
            end)
            connection = connection2
            local v2 = task.spawn(function()
                local tradeWorld = workspace:FindFirstChild("TradeWorld")
                if tradeWorld then
                    tradeWorld = workspace.TradeWorld:FindFirstChild("Booths")
                end
                if tradeWorld then
                    local vector3 = Vector3.new(-9114.93164, 1.60952759, 7.74859619)
                    local list = {}
                    local v19, v22, v24 = ipairs(tradeWorld:GetChildren())
                    for _, model in v19, v22, v24 do
                        if model:IsA("Model") then
                            table.insert(list, {
                                model = model,
                                dist = (model:GetPivot().Position - vector3).Magnitude,
                            })
                        end
                    end
                    table.sort(list, function(arg13, arg14)
                        return arg13.dist < arg14.dist
                    end)
                    local v21, v23, v25 = ipairs(list)
                    for _, v in v21, v23, v25 do
                        if not callback5 then
                            break
                        end
                        if flag then
                            break
                        end
                        local model = v.model
                        local dynamicInstances = model:FindFirstChild("DynamicInstances")
                        if dynamicInstances then
                            if #dynamicInstances:GetChildren() == 0 then
                                local tbl39 = {model}
                                local claimBooth = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("TradeEvents", 5):WaitForChild("Booths", 5):WaitForChild("ClaimBooth", 5)
                                claimBooth:FireServer(unpack(tbl39))
                                task.wait(5)
                            end
                        end
                    end
                end
                callback5 = false
                tab3 = nil
            end)
            tab3 = v2
        else
            callback5 = false
            tab3 = nil
            if connection then
                local connection2 = connection
                flag = connection2
                connection2.Disconnect(flag)
                connection = nil
            end
        end
    end
    createToggle(tab4, tbl3)
    tab4 = tab
    local createDivider = tab.CreateDivider
    createDivider(tab4)
    tab4 = tab
    local createSection = tab.CreateSection
    createSection(tab4, "Auto Create Listing (Pet)")
    tab4 = tab
    local createParagraph = tab.CreateParagraph
    local tbl8 = {Title = "Pets:", Content = "None"}
    local v12 = createParagraph(tab4, tbl8)
    tab4 = {}
    local v15 = callback4()
    tab5 = tab
    local createDropdown = tab.CreateDropdown
    callback6 = {}
    callback6.Name = "Select Pet/s"
    callback6.Options = v15
    tbl5 = {}
    callback6.CurrentOption = tbl5
    callback6.MultipleOptions = true
    callback6.Flag = "selectPetsForCreateListing"
    function tbl5(list)
        tab4 = list
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v12:Set({Title = "Pets:", Content = v})
    end
    callback6.Callback = tbl5
    local v58 = createDropdown(tab5, callback6)
    tab5 = nil
    tbl5 = tab
    callback6 = tab.CreateInput
    callback7 = {}
    callback7.Name = "Search"
    callback7.PlaceholderText = "Search Pet..."
    callback7.RemoveTextAfterFocusLost = false
    function tbl7(arg12)
        if tab5 then
            task.cancel(tab5)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = v15
            else
                local v19, v21, v22 = ipairs(v15)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v58:Refresh(list)
            v58:Set(tab4)
        end)
        tab5 = v2
    end
    callback7.Callback = tbl7
    callback6(tbl5, callback7)
    tbl5 = tab
    callback6 = tab.CreateButton
    callback7 = {}
    callback7.Name = "Clear selection"
    function tbl7()
        v58:Set({})
        tab4 = {}
    end
    callback7.Callback = tbl7
    callback6(tbl5, callback7)
    callback6 = nil
    callback7 = tab
    tbl5 = tab.CreateInput
    tbl7 = {}
    tbl7.Name = "List Below (KG)"
    tbl7.CurrentValue = ""
    tbl7.PlaceholderText = "Kg"
    tbl7.RemoveTextAfterFocusLost = false
    tbl7.Flag = "listBelowKGNew"
    tbl7.Callback = function(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            callback6 = num2
        else
            callback6 = 0
        end
    end
    tbl5(callback7, tbl7)
    tbl5 = nil
    tbl7 = tab
    callback7 = tab.CreateInput
    local tbl9 = {
        Name = "Token Price",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForListing",
    }
    tbl9.Callback = function(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            tbl5 = num2
        else
            tbl5 = nil
        end
    end
    callback7(tbl7, tbl9)
    callback7 = false
    tbl7 = nil
    local function fn4(arg12, arg13, arg14, callback3)
        local function fn2(arg15)
            local service = game:GetService("Players")
            local instance3 = game:GetService("ReplicatedStorage")
            local instance = instance3.WaitForChild
            instance = instance(instance3, "Modules")
            local instance7 = instance
            instance = instance.WaitForChild
            instance = instance(instance7, "TradeBoothControllers")
            local instance8 = instance
            instance = instance.WaitForChild
            local v31, v32, v33, v34, v36, v38, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49
            instance, v31, v32, v33, v34, v36, v38, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49 = instance(instance8, "TradeBoothController")
            local module = require(instance, v31, v32, v33, v34, v36, v38, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49)
            instance = service.LocalPlayer
            local success, result = pcall(function()
                return module:GetPlayerBoothData(instance)
            end)
            if success then
                if type(result) == "table" then
                    local listings = result.Listings
                    if type(listings) == "table" then
                        local v35, v37, v39 = pairs(listings)
                        for _, v in v35, v37, v39 do
                            if v.ItemId == arg15 then
                                return true
                            end
                        end
                    end
                end
            end
            return false
        end
        local fn3 = function()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            local data2 = module:GetData()
            return data2
        end
        local data = fn3().PetsData.PetInventory.Data
        local list = {}
        local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
        local v19, v21, v24 = pairs(data)
        for k, v in v19, v21, v24 do
            local petType = v.PetType
            local isFavorite = v.PetData.IsFavorite
            if not isFavorite then
                isFavorite = false
            end
            if not fn2(k) and not isFavorite then
                if callback7 then
                    local k2 = k
                    local num3 = tonumber(string.format("%.2f", v.PetData.BaseWeight * 1.1))
                    if not num3 then
                        num3 = 0
                    end
                    if num3 == 0 then
                        local str4 = tostring(k)
                        if not str4 then
                            str4 = "nil id"
                        end
                        warn("Weight error for: " .. str4)
                    end
                    local flag = false
                    local v30, v31, v32 = ipairs(arg12)
                    for _, v2 in v30, v31, v32 do
                        if petType == v2 then
                            flag = true
                            break
                        end
                    end
                    if flag and num3 and arg13 > num3 then
                        table.insert(list, k2)
                    end
                end
            end
        end
        local tbl39 = {}
        local v22, v25, v27 = ipairs(list)
        for _, v in v22, v25, v27 do
            tbl39[v] = true
        end
        local v23, v26, v28 = ipairs(backpack:GetChildren())
        for _, instance in v23, v26, v28 do
            local b = instance:GetAttribute("b")
            local d = instance:GetAttribute("d")
            if b == "l" and d == false then
                if callback7 then
                    local petUUID = instance:GetAttribute("PET_UUID")
                    local name2 = instance.Name
                    local name3 = name2
                    local match = name2.match(name3, "%[(%d+%.?%d*)%s*[Kk][Gg]%]")
                    local match2 = match or name3
                    if match then
                        match2 = tonumber(match)
                    end
                    if tbl39[petUUID] and match2 and arg13 > match2 then
                        callback("Creating Listing: ", instance.Name, "1")
                        local tbl40 = {"Pet", petUUID, arg14}
                        game:GetService("ReplicatedStorage").GameEvents.TradeEvents.Booths.CreateListing:InvokeServer(unpack(tbl40))
                        task.wait(5.05)
                    end
                end
            end
        end
        if typeof(callback3) == "function" then
            callback3()
        end
    end
    tab6 = tab
    local createToggle2 = tab.CreateToggle
    local tbl14 = {
        Name = "Auto Create Listings (Pet)",
        CurrentValue = false,
        Flag = "autoCreateListings",
    }
    function tab7(arg12)
        callback7 = arg12
        if callback7 then
            if tbl7 then
                return
            end
            callback("Auto Create Listings running", "", 3)
            local num2 = 5
            while 0 < num2 do
                if #tab4 ~= 0 then
                    if callback6 then
                        if tbl5 then
                            break
                        end
                    end
                end
                task.wait(0.5)
                num2 = num2 - 0.5
            end
            local v = #tab4
            if v == 0 or not callback6 or not tbl5 then
                callback("Missing setup", "Auto Create Listings", 3)
                callback7 = false
                return
            end
            local v2 = task.spawn(function()
                while true do
                    if not callback7 then
                        break
                    end
                    fn4(tab4, callback6, tbl5, function() end)
                    task.wait(6)
                end
                tbl7 = nil
            end)
            tbl7 = v2
        else
            callback7 = false
            if tbl7 then
                tbl7 = nil
            end
        end
    end
    tbl14.Callback = tab7
    createToggle2(tab6, tbl14)
    tab6 = tab
    local createDivider2 = tab.CreateDivider
    createDivider2(tab6)
    tab6 = tab
    local createSection2 = tab.CreateSection
    createSection2(tab6, "Auto Create Listing 2 (Pet)")
    tab6 = tab
    local createParagraph2 = tab.CreateParagraph
    local tbl15 = {Title = "Pets:", Content = "None"}
    local v59 = createParagraph2(tab6, tbl15)
    tab6 = {}
    tab7 = tab
    local createDropdown2 = tab.CreateDropdown
    callback8 = {}
    callback8.Name = "Select Pet/s"
    callback8.Options = v15
    tbl11 = {}
    callback8.CurrentOption = tbl11
    callback8.MultipleOptions = true
    callback8.Flag = "selectPetsForCreateListing2"
    function tbl11(list)
        tab6 = list
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v59:Set({Title = "Pets:", Content = v})
    end
    callback8.Callback = tbl11
    local v60 = createDropdown2(tab7, callback8)
    tab7 = nil
    tbl11 = tab
    callback8 = tab.CreateInput
    callback9 = {}
    callback9.Name = "Search"
    callback9.PlaceholderText = "Search Pet..."
    callback9.RemoveTextAfterFocusLost = false
    function tbl13(arg12)
        if tab7 then
            task.cancel(tab7)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = v15
            else
                local v19, v21, v22 = ipairs(v15)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v60:Refresh(list)
            v60:Set(tab6)
        end)
        tab7 = v2
    end
    callback9.Callback = tbl13
    callback8(tbl11, callback9)
    tbl11 = tab
    callback8 = tab.CreateButton
    callback9 = {}
    callback9.Name = "Clear selection"
    function tbl13()
        v60:Set({})
        tab6 = {}
    end
    callback9.Callback = tbl13
    callback8(tbl11, callback9)
    callback8 = nil
    callback9 = tab
    tbl11 = tab.CreateInput
    tbl13 = {}
    tbl13.Name = "List Below (KG)"
    tbl13.CurrentValue = ""
    tbl13.PlaceholderText = "Kg"
    tbl13.RemoveTextAfterFocusLost = false
    tbl13.Flag = "listBelowKGNew2"
    tbl13.Callback = function(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            callback8 = num2
        else
            callback8 = 0
        end
    end
    tbl11(callback9, tbl13)
    tbl11 = nil
    tbl13 = tab
    callback9 = tab.CreateInput
    local tbl19 = {
        Name = "Token Price",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForListing2",
    }
    tbl19.Callback = function(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            tbl11 = num2
        else
            tbl11 = nil
        end
    end
    callback9(tbl13, tbl19)
    callback9 = false
    tbl13 = nil
    local function fn5(arg12, arg13, arg14, callback3)
        local function fn2(arg15)
            local service = game:GetService("Players")
            local instance3 = game:GetService("ReplicatedStorage")
            local instance = instance3.WaitForChild
            instance = instance(instance3, "Modules")
            local instance9 = instance
            instance = instance.WaitForChild
            instance = instance(instance9, "TradeBoothControllers")
            local instance10 = instance
            instance = instance.WaitForChild
            local v31, v32, v33, v34, v36, v38, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49
            instance, v31, v32, v33, v34, v36, v38, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49 = instance(instance10, "TradeBoothController")
            local module = require(instance, v31, v32, v33, v34, v36, v38, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49)
            instance = service.LocalPlayer
            local success, result = pcall(function()
                return module:GetPlayerBoothData(instance)
            end)
            if success then
                if type(result) == "table" then
                    local listings = result.Listings
                    if type(listings) == "table" then
                        local v35, v37, v39 = pairs(listings)
                        for _, v in v35, v37, v39 do
                            if v.ItemId == arg15 then
                                return true
                            end
                        end
                    end
                end
            end
            return false
        end
        local fn3 = function()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            return module:GetData()
        end
        local data = fn3().PetsData.PetInventory.Data
        local list = {}
        local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
        local v19, v21, v24 = pairs(data)
        for k, v in v19, v21, v24 do
            local petType = v.PetType
            local isFavorite = v.PetData.IsFavorite
            if not isFavorite then
                isFavorite = false
            end
            if not fn2(k) and not isFavorite then
                if callback9 then
                    local k3 = k
                    local num3 = tonumber(string.format("%.2f", v.PetData.BaseWeight * 1.1))
                    if not num3 then
                        num3 = 0
                    end
                    local flag = false
                    local v30, v31, v32 = ipairs(arg12)
                    for _, v2 in v30, v31, v32 do
                        if petType == v2 then
                            flag = true
                            break
                        end
                    end
                    if flag and num3 and arg13 > num3 then
                        table.insert(list, k3)
                    end
                end
            end
        end
        local tbl39 = {}
        local v22, v25, v27 = ipairs(list)
        for _, v in v22, v25, v27 do
            tbl39[v] = true
        end
        local v23, v26, v28 = ipairs(backpack:GetChildren())
        for _, instance in v23, v26, v28 do
            local b = instance:GetAttribute("b")
            local d = instance:GetAttribute("d")
            if b == "l" and d == false then
                if callback9 then
                    local petUUID = instance:GetAttribute("PET_UUID")
                    local name2 = instance.Name
                    local name4 = name2
                    local match = name2.match(name4, "%[(%d+%.?%d*)%s*[Kk][Gg]%]")
                    local match3 = match or name4
                    if match then
                        match3 = tonumber(match)
                    end
                    if tbl39[petUUID] and match3 and arg13 > match3 then
                        callback("Creating Listing 2: ", instance.Name, "1")
                        local tbl40 = {"Pet", petUUID, arg14}
                        game:GetService("ReplicatedStorage").GameEvents.TradeEvents.Booths.CreateListing:InvokeServer(unpack(tbl40))
                        task.wait(5.05)
                    end
                end
            end
        end
        if typeof(callback3) == "function" then
            callback3()
        end
    end
    tab8 = tab
    local createToggle3 = tab.CreateToggle
    local tbl25 = {
        Name = "Auto Create Listings 2 (Pet)",
        CurrentValue = false,
        Flag = "autoCreateListings2",
    }
    tbl25.Callback = function(arg12)
        callback9 = arg12
        if callback9 then
            if tbl13 then
                return
            end
            callback("Auto Create Listings 2 running", "", 3)
            local num2 = 5
            while 0 < num2 do
                if #tab6 ~= 0 then
                    if callback8 then
                        if tbl11 then
                            break
                        end
                    end
                end
                task.wait(0.5)
                num2 = num2 - 0.5
            end
            local v = #tab6
            if v == 0 or not callback8 or not tbl11 then
                callback("Missing setup", "Auto Create Listings 2", 3)
                callback9 = false
                return
            end
            local v2 = task.spawn(function()
                while true do
                    if not callback9 then
                        break
                    end
                    fn5(tab6, callback8, tbl11, function() end)
                    task.wait(6)
                end
                tbl13 = nil
            end)
            tbl13 = v2
        else
            callback9 = false
            if tbl13 then
                tbl13 = nil
            end
        end
    end
    createToggle3(tab8, tbl25)
    tab8 = tab
    local createDivider3 = tab.CreateDivider
    createDivider3(tab8)
    tab8 = tab
    local createSection3 = tab.CreateSection
    createSection3(tab8, "Auto Create Listing (Fruit)")
    tab8 = tab
    local createParagraph3 = tab.CreateParagraph
    local tbl29 = {Title = "Fruits:", Content = "None"}
    local v61 = createParagraph3(tab8, tbl29)
    tab8 = {}
    tab9 = tab
    local createDropdown3 = tab.CreateDropdown
    callback10 = {}
    callback10.Name = "Select Fruit/s"
    callback10.Options = arg10
    tbl17 = {}
    callback10.CurrentOption = tbl17
    callback10.MultipleOptions = true
    callback10.Flag = "selectFruitsForCreateListing"
    function tbl17(list)
        tab8 = list
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v61:Set({Title = "Fruits:", Content = v})
    end
    callback10.Callback = tbl17
    local v62 = createDropdown3(tab9, callback10)
    tab9 = nil
    tbl17 = tab
    callback10 = tab.CreateInput
    tbl18 = {}
    tbl18.Name = "Search Fruit"
    tbl18.PlaceholderText = "Search Fruit..."
    tbl18.RemoveTextAfterFocusLost = false
    tbl18.Callback = function(arg12)
        if tab9 then
            task.cancel(tab9)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = arg10
            else
                local v19, v21, v22 = ipairs(arg10)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v62:Refresh(list)
            v62:Set(tab8)
        end)
        tab9 = v2
    end
    callback10(tbl17, tbl18)
    tbl17 = tab
    callback10 = tab.CreateButton
    tbl18 = {}
    tbl18.Name = "Clear selection"
    tbl18.Callback = function()
        v62:Set({})
        tab8 = {}
    end
    callback10(tbl17, tbl18)
    callback10 = nil
    tbl18 = tab
    tbl17 = tab.CreateInput
    local tbl30 = {
        Name = "Token Price",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForFruitListing",
    }
    function createToggle4(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            callback10 = num2
        else
            callback10 = nil
        end
    end
    tbl30.Callback = createToggle4
    tbl17(tbl18, tbl30)
    tbl17 = false
    tbl18 = nil
    local function fn6(arg12, arg13)
        local function fn2(arg14)
            local module = require(game:GetService("ReplicatedStorage").Modules.TradeBoothControllers.TradeBoothController)
            local success, result = pcall(function()
                return module:GetPlayerBoothData(game.Players.LocalPlayer)
            end)
            if success then
                if type(result) == "table" then
                    local listings = result.Listings
                    if type(listings) == "table" then
                        local v25, v26, v27 = pairs(listings)
                        for _, v in v25, v26, v27 do
                            if v.ItemId == arg14 then
                                return true
                            end
                        end
                    end
                end
            end
            return false
        end
        local tbl39 = {}
        local v2, v19, v21 = ipairs(arg12)
        for _, v in v2, v19, v21 do
            tbl39[v] = true
        end
        local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
        local v22, v23, v24 = ipairs(backpack:GetChildren())
        for _, v in v22, v23, v24 do
            if not tbl17 then
                break
            end
            local b = v:GetAttribute("b")
            local d = v:GetAttribute("d")
            local c = v:GetAttribute("c")
            local f = v:GetAttribute("f")
            if b == "j" and d == false and c then
                if not fn2(c) then
                    local v26, v27, v28 = pairs(tbl39)
                    for k in v26, v27, v28 do
                        if string.find(string.lower(f), string.lower(k), 1, true) then
                            callback("Creating Fruit Listing:", f, "1")
                            local tbl40 = {"Holdable", c, arg13}
                            local createListing = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("TradeEvents"):WaitForChild("Booths"):WaitForChild("CreateListing")
                            createListing:InvokeServer(unpack(tbl40))
                            task.wait(5.05)
                            break
                        end
                    end
                end
            end
        end
    end
    createToggle4 = tab.CreateToggle
    tbl20 = {}
    tbl20.Name = "Auto Create Listings (Fruit)"
    tbl20.CurrentValue = false
    tbl20.Flag = "autoCreateFruitListings"
    function tbl21(arg12)
        tbl17 = arg12
        if tbl17 then
            if tbl18 then
                return
            end
            local num2 = 5
            while 0 < num2 do
                if #tab8 ~= 0 then
                    if callback10 then
                        break
                    end
                end
                task.wait(0.5)
                num2 = num2 - 0.5
            end
            local v = #tab8
            if v == 0 or not callback10 then
                callback("Missing setup", "Auto Fruit Listings", 3)
                tbl17 = false
                return
            end
            callback("Auto Fruit Listings running", "", 3)
            local v2 = task.spawn(function()
                while true do
                    if not tbl17 then
                        break
                    end
                    fn6(tab8, callback10)
                    task.wait(6)
                end
                tbl18 = nil
            end)
            tbl18 = v2
        else
            tbl17 = false
            tbl18 = nil
        end
    end
    tbl20.Callback = tbl21
    createToggle4(tab, tbl20)
    createToggle4 = tab.CreateSection
    createToggle4(tab, "Auto Unlist")
    createToggle4 = {}
    tbl20 = tab
    local createDropdown4 = tab.CreateDropdown
    tbl21 = {}
    tbl21.Name = "Select Pet/s"
    tbl21.Options = v15
    tbl22 = {}
    tbl21.CurrentOption = tbl22
    tbl21.MultipleOptions = true
    tbl21.Flag = "selectPetsForUnlist"
    function tbl22(arg12)
        createToggle4 = arg12
    end
    tbl21.Callback = tbl22
    local v63 = createDropdown4(tbl20, tbl21)
    tbl20 = nil
    tbl22 = tab
    tbl21 = tab.CreateInput
    instance2 = {}
    instance2.Name = "Search"
    instance2.PlaceholderText = "Search Pet..."
    instance2.RemoveTextAfterFocusLost = false
    function tab10(arg12)
        if tbl20 then
            task.cancel(tbl20)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = v15
            else
                local v19, v21, v22 = ipairs(v15)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v63:Refresh(list)
            v63:Set(createToggle4)
        end)
        tbl20 = v2
    end
    instance2.Callback = tab10
    tbl21(tbl22, instance2)
    tbl22 = tab
    tbl21 = tab.CreateButton
    instance2 = {}
    instance2.Name = "Clear selection"
    function tab10()
        v63:Set({})
        createToggle4 = {}
    end
    instance2.Callback = tab10
    tbl21(tbl22, instance2)
    tbl21 = false
    tbl22 = nil
    tab10 = tab
    instance2 = tab.CreateToggle
    name = {}
    name.Name = "Auto Unlist"
    name.CurrentValue = false
    name.Flag = "autoUnlist"
    function str(arg12)
        local str4
        tbl21 = arg12
        if tbl21 then
            if tbl22 then
                return
            end
            str4 = ""
            callback("Auto Unlist running", str4, 3)
            local num2 = 5
            while 0 < num2 do
                if #createToggle4 ~= 0 then
                    break
                end
                str4 = 0.5
                task.wait(str4)
                num2 = num2 - 0.5
            end
            if #createToggle4 == 0 then
                str4 = "Please select Pet!"
                callback(str4, "", 3)
                tbl21 = false
                return
            end
            local name2 = game:GetService("Players").LocalPlayer.Name
            function str4(arg13, arg14)
                local service = game:GetService("Players")
                local service2 = game:GetService("ReplicatedStorage")
                local service3 = service2
                local forChild = service2.WaitForChild(service3, "Modules")
                service3 = forChild
                local forChild2 = forChild.WaitForChild(service3, "TradeBoothControllers")
                service3 = forChild2
                local v25, v26, v27, v28, v29, v30, v32, v34, v36, v37, v38, v40, v42, v44, v46, v48, v50, v51, v52, v53, v54, v55, v56, v57
                v25, service3, v26, v27, v28, v29, v30, v32, v34, v36, v37, v38, v40, v42, v44, v46, v48, v50, v51, v52, v53, v54, v55, v56, v57 = forChild2.WaitForChild(service3, "TradeBoothController")
                local module = require(v25, service3, v26, v27, v28, v29, v30, v32, v34, v36, v37, v38, v40, v42, v44, v46, v48, v50, v51, v52, v53, v54, v55, v56, v57)
                if not arg14 then
                    arg14 = 0.1
                end
                local function fn2(arg15)
                    local petType = arg15.PetType
                    if type(petType) == "table" then
                        return petType[1]
                    elseif type(petType) == "string" then
                        return petType
                    end
                end
                service3 = service.LocalPlayer
                local success, result = pcall(function()
                    return module:GetPlayerBoothData(service3)
                end)
                if success then
                    if type(result) == "table" then
                        local items = result.Items
                        local listings = result.Listings
                        if type(items) == "table" then
                            if type(listings) == "table" then
                                local v31, v33, v35 = pairs(items)
                                for _, v in v31, v33, v35 do
                                    if type(v) == "table" then
                                        local v39 = fn2(v)
                                        if v39 and arg13 then
                                            if string.lower(v39) == string.lower(arg13) then
                                                local v41 = nil
                                                local k4 = nil
                                                local v45, v47, v49 = pairs(listings)
                                                for k, v2 in v45, v47, v49 do
                                                    if v2.ItemId == v.UUID then
                                                        v41 = v2
                                                        k4 = k
                                                        break
                                                    end
                                                end
                                                if v41 then
                                                    if type(v41.Price) == "number" then
                                                        local tbl39 = {k4}
                                                        local booths = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("TradeEvents", 9000000000):WaitForChild("Booths", 9000000000)
                                                        booths:WaitForChild("RemoveListing", 9000000000):InvokeServer(unpack(tbl39))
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
                task.wait(arg14)
            end
            local v23 = task.spawn(function()
                while true do
                    if not tbl21 then
                        break
                    end
                    local v2, v19, v24 = ipairs(createToggle4)
                    for _, v in v2, v19, v24 do
                        if not tbl21 then
                            break
                        end
                        str4(v)
                        task.wait(0.2)
                    end
                    task.wait(6)
                end
                tbl22 = nil
            end)
            tbl22 = v23
        else
            tbl21 = false
            if tbl22 then
                tbl22 = nil
            end
        end
    end
    name.Callback = str
    instance2(tab10, name)
    tab10 = tab
    instance2 = tab.CreateDivider
    instance2(tab10)
    instance2 = false
    tab10 = nil
    name = ""
    str = {}
    num = 2
    tab11 = tab
    local createSection4 = tab.CreateSection
    createSection4(tab11, "Auto Send Gift (Pet)")
    tab11 = tab
    local createInput2 = tab.CreateInput
    createInput2(tab11, {
        Name = "Gift Target Username",
        PlaceholderText = "Enter username",
        RemoveTextAfterFocusLost = false,
        Flag = "GiftTargetUser",
        Callback = function(value)
            name = value
        end,
    })
    tab11 = tab
    local createDropdown5 = tab.CreateDropdown
    local v64 = createDropdown5(tab11, {
        Name = "Select Pet",
        Options = v15,
        CurrentOption = {},
        Flag = "GiftPetSelect",
        MultipleOptions = true,
        Callback = function(value)
            str = value
        end,
    })
    tab11 = nil
    tbl23 = {}
    tbl23.Name = "Search"
    tbl23.PlaceholderText = "Search Pet..."
    tbl23.RemoveTextAfterFocusLost = false
    tbl23.Callback = function(arg12)
        if tab11 then
            task.cancel(tab11)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = v15
            else
                local v19, v21, v22 = ipairs(v15)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v64:Refresh(list)
            v64:Set(str)
        end)
        tab11 = v2
    end
    tab:CreateInput(tbl23)
    tbl23 = {}
    tbl23.Name = "Select All"
    tbl23.Callback = function()
        if #v15 == 0 then
            return
        end
        v64:Set(v15)
        str = v15
    end
    tab:CreateButton(tbl23)
    tbl23 = {}
    tbl23.Name = "Clear selection"
    tbl23.Callback = function()
        v64:Set({})
        str = {}
    end
    tab:CreateButton(tbl23)
    local fn = function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local success, result = pcall(function()
            return require(ReplicatedStorage:WaitForChild("Data"):WaitForChild("PetRegistry"):WaitForChild("PetMutationRegistry"))
        end)
        if not success or type(result) ~= "table" then
            warn("Failed to load PetMutationRegistry module.")
            local tbl39 = {}
            return tbl39
        end
        local petMutationRegistry = result.PetMutationRegistry
        if type(petMutationRegistry) ~= "table" then
            warn("MachineMutationTypes not found in PetMutationRegistry.")
            return {}
        end
        local list = {}
        local v19, v21, v22 = pairs(petMutationRegistry)
        for k, v in v19, v21, v22 do
            table.insert(list, tostring(k))
        end
        table.sort(list)
        return list
    end
    local v20 = fn()
    tbl23 = nil
    local createDropdown6 = tab.CreateDropdown
    tbl24 = {}
    tbl24.Name = "Select Mutation"
    tbl24.Options = v20
    local tbl31 = {}
    tbl24.CurrentOption = tbl31
    tbl24.MultipleOptions = true
    tbl24.Flag = "selectedMutationsForAutoGift"
    tbl24.Callback = function(arg12)
        tbl23 = arg12
    end
    local v65 = createDropdown6(tab, tbl24)
    tbl24 = tab
    local createButton = tab.CreateButton
    local tbl37 = {Name = "Clear mutations"}
    function tab12()
        if v65 then
            v65:Set({})
            tbl23 = {}
        end
    end
    tbl37.Callback = tab12
    createButton(tbl24, tbl37)
    tbl24 = tab
    local createInput3 = tab.CreateInput
    local tbl38 = {
        Name = "Gift Delay (seconds)",
        PlaceholderText = "Enter delay",
        RemoveTextAfterFocusLost = false,
        Flag = "GiftDelayInput",
    }
    function tab12(arg12)
        local num2 = tonumber(arg12)
        if num2 and 0 < num2 then
            num = num2
        else
            num = 4
        end
    end
    tbl38.Callback = tab12
    createInput3(tbl24, tbl38)
    tbl24 = tab
    local createToggle5 = tab.CreateToggle
    local tbl41 = {
        Name = "Auto Send Gift",
        CurrentValue = false,
        Flag = "autoSendGift",
    }
    function tab12(arg12)
        instance2 = arg12
        if instance2 then
            if tab10 then
                return
            end
            local now = tick()
            while true do
                if getgenv().ConfigLoaded then
                    break
                end
                if 10 <= tick() - now then
                    callback("Auto gift UI failed to load, please rejoin", "", 5)
                    break
                end
                task.wait(0.5)
            end
            task.wait(3)
            local v19 = task.spawn(function()
                local Players = game:GetService("Players")
                local ReplicatedStorage = game:GetService("ReplicatedStorage")
                local localPlayer = Players.LocalPlayer
                local petGiftingService = ReplicatedStorage:WaitForChild("GameEvents", 9000000000):WaitForChild("PetGiftingService", 9000000000)
                while true do
                    if not instance2 then
                        break
                    end
                    if name ~= "" then
                        if 0 < #str then
                            local child = Players:FindFirstChild(name)
                            if child then
                                if instance2 then
                                    local v21, v22, v23 = ipairs(localPlayer:WaitForChild("Backpack"):GetChildren())
                                    for _, tool in v21, v22, v23 do
                                        if tool:IsA("Tool") then
                                            if tool:GetAttribute("d") == false then
                                                if instance2 then
                                                    local v24 = tool.Name:match("^(.-)%s*%[")
                                                    if not v24 then
                                                        v24 = tool.Name
                                                    end
                                                    local v25 = v24:match("^%s*(.-)%s*$")
                                                    local v26, v27, v28 = ipairs(str)
                                                    for _, v in v26, v27, v28 do
                                                        local v29 = tbl23
                                                        if not v29 then
                                                            v29 = {}
                                                        end
                                                        if 0 < #v29 then
                                                            local v30, v31, v32 = ipairs(v29)
                                                            for _, v2 in v30, v31, v32 do
                                                                local text = v2 .. " " .. v
                                                                if v2 == "Normal" then
                                                                    text = v
                                                                end
                                                                if v25 == text then
                                                                    if instance2 then
                                                                        local character = localPlayer.Character
                                                                        if character then
                                                                            character = localPlayer.Character:FindFirstChildWhichIsA("Humanoid")
                                                                        end
                                                                        if character then
                                                                            character:EquipTool(tool)
                                                                        end
                                                                        petGiftingService:FireServer(unpack({"GivePet", child, text}))
                                                                        task.wait(num)
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if #v29 == 0 and v25 == v then
                                                            if instance2 then
                                                                local character = localPlayer.Character
                                                                if character then
                                                                    character = localPlayer.Character:FindFirstChildWhichIsA("Humanoid")
                                                                end
                                                                if character then
                                                                    character:EquipTool(tool)
                                                                end
                                                                petGiftingService:FireServer(unpack({"GivePet", child, v}))
                                                                task.wait(num)
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                print("Target player not found: " .. name)
                                callback("Player not found: " .. name, "Auto Send Gift", 3)
                            end
                        end
                    else
                        callback("Missing target username or pet selection", "Auto Send Gift", 3)
                    end
                    task.wait(2)
                end
                tab10 = nil
            end)
            tab10 = v19
        else
            instance2 = false
            if tab10 then
                tab10 = nil
            end
        end
    end
    tbl41.Callback = tab12
    createToggle5(tbl24, tbl41)
    tbl24 = tab
    local createSection5 = tab.CreateSection
    createSection5(tbl24, "Auto Snipe")
    tbl24 = tab
    local createParagraph4 = tab.CreateParagraph
    local tbl42 = {Title = "Pets:", Content = "None"}
    local v66 = createParagraph4(tbl24, tbl42)
    tbl24 = {}
    tab12 = tab
    local createDropdown7 = tab.CreateDropdown
    callback11 = {}
    callback11.Name = "Select Pet/s"
    callback11.Options = v15
    tbl27 = {}
    callback11.CurrentOption = tbl27
    callback11.MultipleOptions = true
    callback11.Flag = "selectPetsForAutoSnipe"
    function tbl27(list)
        tbl24 = list
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v66:Set({Title = "Pets:", Content = v})
    end
    callback11.Callback = tbl27
    local v67 = createDropdown7(tab12, callback11)
    tab12 = nil
    tbl27 = tab
    callback11 = tab.CreateInput
    callback12 = {}
    callback12.Name = "Search"
    callback12.PlaceholderText = "Search Pet..."
    callback12.RemoveTextAfterFocusLost = false
    callback12.Callback = function(arg12)
        if tab12 then
            task.cancel(tab12)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = v15
            else
                local v19, v21, v22 = ipairs(v15)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v67:Refresh(list)
            v67:Set(tbl24)
        end)
        tab12 = v2
    end
    callback11(tbl27, callback12)
    tbl27 = tab
    callback11 = tab.CreateButton
    callback12 = {}
    callback12.Name = "Clear selection"
    callback12.Callback = function()
        v67:Set({})
        tbl24 = {}
    end
    callback11(tbl27, callback12)
    callback11 = nil
    callback12 = tab
    tbl27 = tab.CreateDropdown
    local tbl43 = {Name = "KG Mode"}
    local tbl44 = {[1] = "Above", [2] = "Below"}
    tbl43.Options = tbl44
    local tbl45 = {[1] = ""}
    tbl43.CurrentOption = tbl45
    tbl43.MultipleOptions = false
    tbl43.Flag = "KGmodeAutoSnipe"
    tbl43.Callback = function(arg12)
        callback11 = string.lower(arg12[1])
    end
    tbl27(callback12, tbl43)
    tbl27 = nil
    callback12 = tab.CreateInput
    local tbl46 = {
        Name = "Base KG to snipe",
        CurrentValue = "",
        PlaceholderText = "Weight",
        RemoveTextAfterFocusLost = false,
        Flag = "kgToSnipe",
    }
    function str2(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            tbl27 = num2
        else
            tbl27 = 0
        end
    end
    tbl46.Callback = str2
    callback12(tab, tbl46)
    callback12 = nil
    local createInput4 = tab.CreateInput
    str2 = {}
    str2.Name = "Buy Price (below or equal)"
    str2.CurrentValue = ""
    str2.PlaceholderText = "Tokens"
    str2.RemoveTextAfterFocusLost = false
    str2.Flag = "tokenPriceForAutoSnipe"
    function str3(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            callback12 = num2
        else
            callback12 = 0
        end
    end
    str2.Callback = str3
    createInput4(tab, str2)
    local function fn7(arg12, arg13, arg14, arg15, arg16)
        local service = game:GetService("Players")
        local service2 = game:GetService("ReplicatedStorage")
        local module = require(service2:WaitForChild("Modules"):WaitForChild("TradeBoothControllers"):WaitForChild("TradeBoothController"))
        if not arg16 then
            arg16 = 0.1
        end
        local list = {}
        local function fn2(arg17)
            local petType = arg17.PetType
            if type(petType) == "table" then
                return petType[1]
            elseif type(petType) == "string" then
                return petType
            end
        end
        local v21, v22, v23 = ipairs(service:GetPlayers())
        for _, player in v21, v22, v23 do
            local success, result = pcall(function()
                return module:GetPlayerBoothData(player)
            end)
            if success then
                if type(result) == "table" then
                    local items = result.Items
                    local listings = result.Listings
                    if type(items) == "table" then
                        if type(listings) == "table" then
                            local v24, v25, v26 = pairs(items)
                            for _, v in v24, v25, v26 do
                                if type(v) == "table" then
                                    local v27 = fn2(v)
                                    local petData = v.PetData
                                    if petData then
                                        petData = v.PetData.BaseWeight
                                    end
                                    local num2 = tonumber(petData)
                                    if v27 and arg12 then
                                        if string.lower(v27) == string.lower(arg12) then
                                            local v28 = nil
                                            local k5 = nil
                                            local v30, v31, v32 = pairs(listings)
                                            for k, v2 in v30, v31, v32 do
                                                if v2.ItemId == v.UUID then
                                                    v28 = v2
                                                    k5 = k
                                                    break
                                                end
                                            end
                                            if v28 then
                                                if type(v28.Price) == "number" and num2 then
                                                    local v2 = math.floor(num2 * 1.1 * 100 + 0.5) / 100
                                                    local flag = false
                                                    if arg14 and arg15 then
                                                        local text = string.lower(arg14)
                                                        if text == "below" then
                                                            flag = arg15 > v2
                                                        elseif text == "above" then
                                                            flag = arg15 < v2
                                                        end
                                                    else
                                                        flag = false
                                                    end
                                                    if flag then
                                                        if arg13 >= v28.Price then
                                                            table.insert(list, {
                                                                UserId = player.UserId,
                                                                Username = player.Name,
                                                                ListingId = k5,
                                                                PetData = v,
                                                                BaseWeightFound = v2,
                                                                ListingInfo = v28,
                                                            })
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
            task.wait(arg16)
        end
        return list
    end
    local function fn8(arg12, arg13, arg14)
        local service = game:GetService("Players")
        local instance = game:GetService("ReplicatedStorage")
        if not arg14 then
            arg14 = 0.1
        end
        local remote = service
        local getPlayerByUserId = service.GetPlayerByUserId
        local v = getPlayerByUserId(remote, arg12)
        if not v then
            remote = false
            return remote, "Player not found"
        end
        remote = instance.WaitForChild
        remote = remote(instance, "GameEvents")
        local remote2 = remote
        remote = remote.WaitForChild
        remote = remote(remote2, "TradeEvents")
        local remote3 = remote
        remote = remote.WaitForChild
        remote = remote(remote3, "Booths")
        local remote4 = remote
        remote = remote.WaitForChild
        remote = remote(remote4, "BuyListing")
        local success, result = pcall(function()
            return remote:InvokeServer(v, arg13)
        end)
        if not success then
            return false, "Invoke failed"
        end
        return true, result
    end
    str2 = false
    str3 = nil
    tab13 = tab
    local createToggle6 = tab.CreateToggle
    local tbl47 = {
        Name = "Auto Snipe",
        CurrentValue = false,
        Flag = "autoSnipe",
    }
    function tab14(arg12)
        str2 = arg12
        if str2 then
            if str3 then
                return
            end
            local v2 = task.spawn(function()
                local now = tick()
                while true do
                    if getgenv().ConfigLoaded then
                        break
                    end
                    if 10 <= tick() - now then
                        callback("Auto snipe failed to load, please rejoin", "", 5)
                        break
                    end
                    task.wait(0.5)
                end
                task.wait(2)
                local list = {}
                if #tbl24 == 0 then
                    table.insert(list, "Pets")
                end
                local v19 = tbl27
                if not v19 or tbl27 < 0 then
                    table.insert(list, "Base KG")
                end
                local v21 = callback12
                if not v21 or callback12 <= 0 then
                    table.insert(list, "Buy Price")
                end
                local v22 = callback11
                if not v22 or callback11 == "" then
                    table.insert(list, "KG Mode")
                end
                if 0 < #list then
                    callback("Auto Snipe setup missing!", "Missing: " .. table.concat(list, ", "), 5)
                    str2 = false
                    str3 = nil
                    return
                end
                callback("Auto Snipe running", "", 3)
                while true do
                    if not str2 then
                        break
                    end
                    local v23, v24, v25 = ipairs(tbl24)
                    for _, v in v23, v24, v25 do
                        local v26 = fn7(v, callback12, callback11, tbl27)
                        if #v26 == 0 then
                        end
                        local v27, v28, v29 = ipairs(v26)
                        for _, player in v27, v28, v29 do
                            local v30, v31 = fn8(player.UserId, player.ListingId, 0.5)
                            local listingInfo = player.ListingInfo
                            do
                                local skipped = false
                                if listingInfo then
                                    listingInfo = player.ListingInfo.Price
                                    if listingInfo then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    listingInfo = "?"
                                end
                            end
                            local baseWeightFound = player.BaseWeightFound
                            if not baseWeightFound then
                                baseWeightFound = "?"
                            end
                            if v30 and v31 then
                                callback("Purchased: " .. v, "", 3)
                                if tbl.autoSnipeWebhook then
                                    callback2(tbl.webhookURL, v, callback11, baseWeightFound, listingInfo, player.Username)
                                end
                            else
                                callback("Purchase Failed: " .. v, "", 3)
                            end
                        end
                    end
                    task.wait()
                end
                str3 = nil
            end)
            str3 = v2
        else
            str2 = false
            if str3 then
                str3 = nil
            end
        end
    end
    tbl47.Callback = tab14
    createToggle6(tab13, tbl47)
    tab13 = tab
    local createDivider4 = tab.CreateDivider
    createDivider4(tab13)
    tab13 = tab
    local createSection6 = tab.CreateSection
    createSection6(tab13, "Auto Snipe 2")
    tab13 = tab
    local createParagraph5 = tab.CreateParagraph
    local tbl48 = {Title = "Pets:", Content = "None"}
    local v68 = createParagraph5(tab13, tbl48)
    tab13 = {}
    tab14 = tab
    local createDropdown8 = tab.CreateDropdown
    callback13 = {}
    callback13.Name = "Select Pet/s"
    callback13.Options = v15
    tbl33 = {}
    callback13.CurrentOption = tbl33
    callback13.MultipleOptions = true
    callback13.Flag = "selectPetsForAutoSnipe2"
    function tbl33(list)
        tab13 = list
        local v = table.concat(list, ", ")
        if v == "" then
            v = "None"
        end
        v68:Set({Title = "Pets:", Content = v})
    end
    callback13.Callback = tbl33
    local v69 = createDropdown8(tab14, callback13)
    tab14 = nil
    tbl33 = tab
    callback13 = tab.CreateInput
    callback14 = {}
    callback14.Name = "Search"
    callback14.PlaceholderText = "Search Pet..."
    callback14.RemoveTextAfterFocusLost = false
    function tbl35(arg12)
        if tab14 then
            task.cancel(tab14)
        end
        local v2 = task.delay(0.5, function()
            local list = {}
            local text = string.lower(arg12)
            if text == "" then
                list = v15
            else
                local v19, v21, v22 = ipairs(v15)
                for _, v in v19, v21, v22 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list, v)
                    end
                end
            end
            v69:Refresh(list)
            v69:Set(tab13)
        end)
        tab14 = v2
    end
    callback14.Callback = tbl35
    callback13(tbl33, callback14)
    tbl33 = tab
    callback13 = tab.CreateButton
    callback14 = {}
    callback14.Name = "Clear selection"
    function tbl35()
        v69:Set({})
        tab13 = {}
    end
    callback14.Callback = tbl35
    callback13(tbl33, callback14)
    callback13 = nil
    callback14 = tab
    tbl33 = tab.CreateDropdown
    tbl35 = {}
    tbl35.Name = "KG Mode"
    tbl36 = {}
    tbl36[1] = "Above"
    tbl36[2] = "Below"
    tbl35.Options = tbl36
    tbl36 = {}
    tbl36[1] = ""
    tbl35.CurrentOption = tbl36
    tbl35.MultipleOptions = false
    tbl35.Flag = "KGmodeAutoSnipe2"
    function tbl36(arg12)
        callback13 = string.lower(arg12[1])
    end
    tbl35.Callback = tbl36
    tbl33(callback14, tbl35)
    tbl33 = nil
    tbl35 = tab
    callback14 = tab.CreateInput
    tbl36 = {}
    tbl36.Name = "Base KG to snipe"
    tbl36.CurrentValue = ""
    tbl36.PlaceholderText = "Weight"
    tbl36.RemoveTextAfterFocusLost = false
    tbl36.Flag = "kgToSnipe2"
    tbl36.Callback = function(arg12)
        local num2 = tonumber(arg12)
        if num2 then
            tbl33 = num2
        else
            tbl33 = 0
        end
    end
    callback14(tbl35, tbl36)
    callback14 = nil
    tbl36 = tab
    tbl35 = tab.CreateInput
    tbl35(tbl36, {
        Name = "Buy Price (below or equal)",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForAutoSnipe2",
        Callback = function(value)
            local num2 = tonumber(value)
            if num2 then
                callback14 = num2
            else
                callback14 = 0
            end
        end,
    })
    tbl35 = false
    tbl36 = nil
    tab:CreateToggle({
        Name = "Auto Snipe 2",
        CurrentValue = false,
        Flag = "autoSnipe2",
        Callback = function(value)
            tbl35 = value
            if tbl35 then
                if tbl36 then
                    return
                end
                local v2 = task.spawn(function()
                    local now = tick()
                    while true do
                        if getgenv().ConfigLoaded then
                            break
                        end
                        if 10 <= tick() - now then
                            callback("Auto snipe failed to load, please rejoin", "", 5)
                            break
                        end
                        task.wait(0.5)
                    end
                    task.wait(2)
                    local list = {}
                    if #tab13 == 0 then
                        table.insert(list, "Pets")
                    end
                    local v19 = tbl33
                    if not v19 or tbl33 < 0 then
                        table.insert(list, "Base KG")
                    end
                    local v21 = callback14
                    if not v21 or callback14 <= 0 then
                        table.insert(list, "Buy Price")
                    end
                    local v22 = callback13
                    if not v22 or callback13 == "" then
                        table.insert(list, "KG Mode")
                    end
                    if 0 < #list then
                        callback("Auto Snipe 2 setup missing!", "Missing: " .. table.concat(list, ", "), 5)
                        tbl35 = false
                        tbl36 = nil
                        return
                    end
                    callback("Auto Snipe 2 running", "", 3)
                    while true do
                        if not tbl35 then
                            break
                        end
                        local v23, v24, v25 = ipairs(tab13)
                        for _, v in v23, v24, v25 do
                            local v27 = fn7(v, callback14, callback13, tbl33)
                            local v26, v28, v29 = ipairs(v27)
                            for _, player in v26, v28, v29 do
                                local v30, v31 = fn8(player.UserId, player.ListingId, 0.5)
                                local price = player.ListingInfo.Price
                                local baseWeightFound = player.BaseWeightFound
                                if v30 and v31 then
                                    callback("Purchased: " .. v, "", 3)
                                    if tbl.autoSnipeWebhook then
                                        callback2(tbl.webhookURL, v, callback13, baseWeightFound, price, player.Username)
                                    end
                                else
                                    callback("Purchase Failed: " .. v, "", 3)
                                end
                            end
                        end
                        task.wait()
                    end
                    tbl36 = nil
                end)
                tbl36 = v2
            else
                tbl35 = false
                if tbl36 then
                    tbl36 = nil
                end
            end
        end,
    })
    tab:CreateDivider()
end
return tbl
