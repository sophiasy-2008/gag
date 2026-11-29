local tbl = {autoSnipeWebhook = false, webhookURL = ""}
tbl.init = function(arg, callback, window, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, callback2)
    local v3, str, connection, v4, v5, tbl3, tbl4, tbl5, tbl6, v6, v7, tbl9, tbl10, tbl11, tbl12, createToggle3, tbl14, tbl15, tbl16, tbl17, v9, list, tbl18, createInput, v10, name, tbl19, num, v11, tbl20, tbl21, v13, tbl23, tbl24, tbl25, str2, str3, v14, v15, tbl29, tbl30, tbl31, tbl32, tbl33
    v3 = window
    local createTab = window.CreateTab
    local tab = createTab(v3, "Trader", "handshake")
    str = tab
    v3 = tab.CreateSection
    v3(str, "Trading Booth")
    v3 = false
    str = nil
    connection = nil
    v4 = tab
    local createToggle = tab.CreateToggle
    local tbl2 = {
        Name = "Auto Claim Booth",
        CurrentValue = false,
        Flag = "autoClaimBooth",
    }
    tbl2.Callback = function(arg10)
        v3 = arg10
        local connection2 = v3
        if connection2 then
            connection2 = str
            if connection2 then
                return
            end
            connection2 = false
            local notification = game:GetService("ReplicatedStorage").GameEvents.Notification
            if connection then
                connection:Disconnect()
                connection = nil
            end
            local connection3 = notification.OnClientEvent:Connect(function(label)
                local v
                if typeof(label) == "string" then
                    v = label
                elseif typeof(label) == "table" then
                    if typeof(label.Text) == "string" then
                        v = label.Text
                    end
                end
                if v then
                    if v:lower():find("you already have a booth") then
                        connection2 = true
                    end
                end
            end)
            connection = connection3
            local v2 = task.spawn(function()
                local tradeWorld = workspace:FindFirstChild("TradeWorld")
                if tradeWorld then
                    tradeWorld = workspace.TradeWorld:FindFirstChild("Booths")
                end
                if tradeWorld then
                    local vector3 = Vector3.new(-9114.93164, 1.60952759, 7.74859619)
                    local list2 = {}
                    local v16, v19, v21 = ipairs(tradeWorld:GetChildren())
                    for _, model in v16, v19, v21 do
                        if model:IsA("Model") then
                            table.insert(list2, {
                                model = model,
                                dist = (model:GetPivot().Position - vector3).Magnitude,
                            })
                        end
                    end
                    table.sort(list2, function(arg11, arg12)
                        return arg11.dist < arg12.dist
                    end)
                    local v18, v20, v22 = ipairs(list2)
                    for _, v in v18, v20, v22 do
                        if not v3 then
                            break
                        end
                        if connection2 then
                            break
                        end
                        local model = v.model
                        local dynamicInstances = model:FindFirstChild("DynamicInstances")
                        if dynamicInstances then
                            if #dynamicInstances:GetChildren() == 0 then
                                local tbl34 = {model}
                                local claimBooth = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 5):WaitForChild("TradeEvents", 5):WaitForChild("Booths", 5):WaitForChild("ClaimBooth", 5)
                                claimBooth:FireServer(unpack(tbl34))
                                task.wait(5)
                            end
                        end
                    end
                end
                v3 = false
                str = nil
            end)
            str = v2
        else
            v3 = false
            str = nil
            connection2 = connection
            if connection2 then
                connection2 = connection
                local v = connection2
                connection2 = connection2.Disconnect
                connection2(v)
                connection2 = nil
                connection = connection2
            end
        end
    end
    createToggle(v4, tbl2)
    v4 = tab
    local createDivider = tab.CreateDivider
    createDivider(v4)
    v4 = tab
    local createSection = tab.CreateSection
    createSection(v4, "Auto Create Listing")
    v4 = tab
    local createParagraph = tab.CreateParagraph
    local tbl7 = {Title = "Pets:", Content = "None"}
    local v8 = createParagraph(v4, tbl7)
    v4 = {}
    local v12 = arg8()
    v5 = tab
    local createDropdown = tab.CreateDropdown
    tbl3 = {}
    tbl3.Name = "Select Pet/s"
    tbl3.Options = v12
    tbl4 = {}
    tbl3.CurrentOption = tbl4
    tbl3.MultipleOptions = true
    tbl3.Flag = "selectPetsForCreateListing"
    function tbl4(list2)
        v4 = list2
        local v = table.concat(list2, ", ")
        if v == "" then
            v = "None"
        end
        v8:Set({Title = "Pets:", Content = v})
    end
    tbl3.Callback = tbl4
    local v55 = createDropdown(v5, tbl3)
    v5 = nil
    tbl4 = tab
    tbl3 = tab.CreateInput
    tbl5 = {}
    tbl5.Name = "Search"
    tbl5.PlaceholderText = "Search Pet..."
    tbl5.RemoveTextAfterFocusLost = false
    function tbl6(arg10)
        if v5 then
            task.cancel(v5)
        end
        local v2 = task.delay(0.5, function()
            local list2 = {}
            local text = string.lower(arg10)
            if text == "" then
                list2 = v12
            else
                local v16, v18, v19 = ipairs(v12)
                for _, v in v16, v18, v19 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list2, v)
                    end
                end
            end
            v55:Refresh(list2)
            v55:Set(v4)
        end)
        v5 = v2
    end
    tbl5.Callback = tbl6
    tbl3(tbl4, tbl5)
    tbl4 = tab
    tbl3 = tab.CreateButton
    tbl5 = {}
    tbl5.Name = "Clear selection"
    function tbl6()
        v55:Set({})
        v4 = {}
    end
    tbl5.Callback = tbl6
    tbl3(tbl4, tbl5)
    tbl3 = nil
    tbl5 = tab
    tbl4 = tab.CreateInput
    tbl6 = {}
    tbl6.Name = "List Below (KG)"
    tbl6.CurrentValue = ""
    tbl6.PlaceholderText = "Kg"
    tbl6.RemoveTextAfterFocusLost = false
    tbl6.Flag = "listBelowKGNew"
    tbl6.Callback = function(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl3 = num2
        else
            tbl3 = 0
        end
    end
    tbl4(tbl5, tbl6)
    tbl4 = nil
    tbl6 = tab
    tbl5 = tab.CreateInput
    local tbl8 = {
        Name = "Token Price",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForListing",
    }
    tbl8.Callback = function(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl4 = num2
        else
            tbl4 = nil
        end
    end
    tbl5(tbl6, tbl8)
    tbl5 = false
    tbl6 = nil
    local function fn4(arg10, arg11, arg12, callback3)
        local function fn2(arg13)
            local service = game:GetService("Players")
            local instance2 = game:GetService("ReplicatedStorage")
            local instance = instance2.WaitForChild
            instance = instance(instance2, "Modules")
            local v26 = instance
            instance = instance.WaitForChild
            instance = instance(v26, "TradeBoothControllers")
            local v27 = instance
            instance = instance.WaitForChild
            local v28, v29, v30, v31, v33, v35, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46
            instance, v28, v29, v30, v31, v33, v35, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46 = instance(v27, "TradeBoothController")
            local module = require(instance, v28, v29, v30, v31, v33, v35, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46)
            instance = service.LocalPlayer
            local success, result = pcall(function()
                return module:GetPlayerBoothData(instance)
            end)
            if success then
                if type(result) == "table" then
                    local listings = result.Listings
                    if type(listings) == "table" then
                        local v32, v34, v36 = pairs(listings)
                        for _, v in v32, v34, v36 do
                            if v.ItemId == arg13 then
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
        local list2 = {}
        local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
        local v16, v18, v21 = pairs(data)
        for k, v in v16, v18, v21 do
            local petType = v.PetType
            local isFavorite = v.PetData.IsFavorite
            if not isFavorite then
                isFavorite = false
            end
            if not fn2(k) and not isFavorite then
                if tbl5 then
                    local v26 = k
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
                    local v27, v28, v29 = ipairs(arg10)
                    for _, v2 in v27, v28, v29 do
                        if petType == v2 then
                            flag = true
                            break
                        end
                    end
                    if flag and num3 and arg11 > num3 then
                        table.insert(list2, v26)
                    end
                end
            end
        end
        local tbl34 = {}
        local v19, v22, v24 = ipairs(list2)
        for _, v in v19, v22, v24 do
            tbl34[v] = true
        end
        local v20, v23, v25 = ipairs(backpack:GetChildren())
        for _, instance in v20, v23, v25 do
            local b = instance:GetAttribute("b")
            local d = instance:GetAttribute("d")
            if b == "l" and d == false then
                if tbl5 then
                    local petUUID = instance:GetAttribute("PET_UUID")
                    local name2 = instance.Name
                    local v = name2
                    local match = name2.match(v, "%[(%d+%.?%d*)%s*[Kk][Gg]%]")
                    local v2 = match or v
                    if match then
                        v2 = tonumber(match)
                    end
                    if tbl34[petUUID] and v2 and arg11 > v2 then
                        callback("Creating Listing: ", instance.Name, "1")
                        local tbl35 = {"Pet", petUUID, arg12}
                        game:GetService("ReplicatedStorage").GameEvents.TradeEvents.Booths.CreateListing:InvokeServer(unpack(tbl35))
                        task.wait(5.05)
                    end
                end
            end
        end
        if typeof(callback3) == "function" then
            callback3()
        end
    end
    v6 = tab
    local createToggle2 = tab.CreateToggle
    local tbl13 = {
        Name = "Auto Create Listings",
        CurrentValue = false,
        Flag = "autoCreateListings",
    }
    function v7(arg10)
        tbl5 = arg10
        if tbl5 then
            if tbl6 then
                return
            end
            callback("Auto Create Listings running", "", 3)
            local num2 = 5
            while 0 < num2 do
                if #v4 ~= 0 then
                    if tbl3 then
                        if tbl4 then
                            break
                        end
                    end
                end
                task.wait(0.5)
                num2 = num2 - 0.5
            end
            local v = #v4
            if v == 0 or not tbl3 or not tbl4 then
                callback("Missing setup", "Auto Create Listings", 3)
                tbl5 = false
                return
            end
            local v2 = task.spawn(function()
                while true do
                    if not tbl5 then
                        break
                    end
                    fn4(v4, tbl3, tbl4, function() end)
                    task.wait(6)
                end
                tbl6 = nil
            end)
            tbl6 = v2
        else
            tbl5 = false
            if tbl6 then
                tbl6 = nil
            end
        end
    end
    tbl13.Callback = v7
    createToggle2(v6, tbl13)
    v6 = tab
    local createDivider2 = tab.CreateDivider
    createDivider2(v6)
    v6 = tab
    local createSection2 = tab.CreateSection
    createSection2(v6, "Auto Create Listing 2")
    v6 = tab
    local createParagraph2 = tab.CreateParagraph
    local tbl22 = {Title = "Pets:", Content = "None"}
    local v56 = createParagraph2(v6, tbl22)
    v6 = {}
    v7 = tab
    local createDropdown2 = tab.CreateDropdown
    tbl9 = {}
    tbl9.Name = "Select Pet/s"
    tbl9.Options = v12
    tbl10 = {}
    tbl9.CurrentOption = tbl10
    tbl9.MultipleOptions = true
    tbl9.Flag = "selectPetsForCreateListing2"
    function tbl10(list2)
        v6 = list2
        local v = table.concat(list2, ", ")
        if v == "" then
            v = "None"
        end
        v56:Set({Title = "Pets:", Content = v})
    end
    tbl9.Callback = tbl10
    local v57 = createDropdown2(v7, tbl9)
    v7 = nil
    tbl10 = tab
    tbl9 = tab.CreateInput
    tbl11 = {}
    tbl11.Name = "Search"
    tbl11.PlaceholderText = "Search Pet..."
    tbl11.RemoveTextAfterFocusLost = false
    function tbl12(arg10)
        if v7 then
            task.cancel(v7)
        end
        local v2 = task.delay(0.5, function()
            local list2 = {}
            local text = string.lower(arg10)
            if text == "" then
                list2 = v12
            else
                local v16, v18, v19 = ipairs(v12)
                for _, v in v16, v18, v19 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list2, v)
                    end
                end
            end
            v57:Refresh(list2)
            v57:Set(v6)
        end)
        v7 = v2
    end
    tbl11.Callback = tbl12
    tbl9(tbl10, tbl11)
    tbl10 = tab
    tbl9 = tab.CreateButton
    tbl11 = {}
    tbl11.Name = "Clear selection"
    function tbl12()
        v57:Set({})
        v6 = {}
    end
    tbl11.Callback = tbl12
    tbl9(tbl10, tbl11)
    tbl9 = nil
    tbl11 = tab
    tbl10 = tab.CreateInput
    tbl12 = {}
    tbl12.Name = "List Below (KG)"
    tbl12.CurrentValue = ""
    tbl12.PlaceholderText = "Kg"
    tbl12.RemoveTextAfterFocusLost = false
    tbl12.Flag = "listBelowKGNew2"
    tbl12.Callback = function(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl9 = num2
        else
            tbl9 = 0
        end
    end
    tbl10(tbl11, tbl12)
    tbl10 = nil
    tbl12 = tab
    tbl11 = tab.CreateInput
    local tbl26 = {
        Name = "Token Price",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForListing2",
    }
    function createToggle3(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl10 = num2
        else
            tbl10 = nil
        end
    end
    tbl26.Callback = createToggle3
    tbl11(tbl12, tbl26)
    tbl11 = false
    tbl12 = nil
    local function fn5(arg10, arg11, arg12, callback3)
        local function fn2(arg13)
            local service = game:GetService("Players")
            local instance2 = game:GetService("ReplicatedStorage")
            local instance = instance2.WaitForChild
            instance = instance(instance2, "Modules")
            local v26 = instance
            instance = instance.WaitForChild
            instance = instance(v26, "TradeBoothControllers")
            local v27 = instance
            instance = instance.WaitForChild
            local v28, v29, v30, v31, v33, v35, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46
            instance, v28, v29, v30, v31, v33, v35, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46 = instance(v27, "TradeBoothController")
            local module = require(instance, v28, v29, v30, v31, v33, v35, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46)
            instance = service.LocalPlayer
            local success, result = pcall(function()
                return module:GetPlayerBoothData(instance)
            end)
            if success then
                if type(result) == "table" then
                    local listings = result.Listings
                    if type(listings) == "table" then
                        local v32, v34, v36 = pairs(listings)
                        for _, v in v32, v34, v36 do
                            if v.ItemId == arg13 then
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
        local list2 = {}
        local backpack = game.Players.LocalPlayer:WaitForChild("Backpack")
        local v16, v18, v21 = pairs(data)
        for k, v in v16, v18, v21 do
            local petType = v.PetType
            local isFavorite = v.PetData.IsFavorite
            if not isFavorite then
                isFavorite = false
            end
            if not fn2(k) and not isFavorite then
                if tbl11 then
                    local v26 = k
                    local num3 = tonumber(string.format("%.2f", v.PetData.BaseWeight * 1.1))
                    if not num3 then
                        num3 = 0
                    end
                    local flag = false
                    local v27, v28, v29 = ipairs(arg10)
                    for _, v2 in v27, v28, v29 do
                        if petType == v2 then
                            flag = true
                            break
                        end
                    end
                    if flag and num3 and arg11 > num3 then
                        table.insert(list2, v26)
                    end
                end
            end
        end
        local tbl34 = {}
        local v19, v22, v24 = ipairs(list2)
        for _, v in v19, v22, v24 do
            tbl34[v] = true
        end
        local v20, v23, v25 = ipairs(backpack:GetChildren())
        for _, instance in v20, v23, v25 do
            local b = instance:GetAttribute("b")
            local d = instance:GetAttribute("d")
            if b == "l" and d == false then
                if tbl11 then
                    local petUUID = instance:GetAttribute("PET_UUID")
                    local name2 = instance.Name
                    local v = name2
                    local match = name2.match(v, "%[(%d+%.?%d*)%s*[Kk][Gg]%]")
                    local v2 = match or v
                    if match then
                        v2 = tonumber(match)
                    end
                    if tbl34[petUUID] and v2 and arg11 > v2 then
                        callback("Creating Listing 2: ", instance.Name, "1")
                        local tbl35 = {"Pet", petUUID, arg12}
                        game:GetService("ReplicatedStorage").GameEvents.TradeEvents.Booths.CreateListing:InvokeServer(unpack(tbl35))
                        task.wait(5.05)
                    end
                end
            end
        end
        if typeof(callback3) == "function" then
            callback3()
        end
    end
    createToggle3 = tab.CreateToggle
    tbl14 = {}
    tbl14.Name = "Auto Create Listings 2"
    tbl14.CurrentValue = false
    tbl14.Flag = "autoCreateListings2"
    function tbl15(arg10)
        tbl11 = arg10
        if tbl11 then
            if tbl12 then
                return
            end
            callback("Auto Create Listings 2 running", "", 3)
            local num2 = 5
            while 0 < num2 do
                if #v6 ~= 0 then
                    if tbl9 then
                        if tbl10 then
                            break
                        end
                    end
                end
                task.wait(0.5)
                num2 = num2 - 0.5
            end
            local v = #v6
            if v == 0 or not tbl9 or not tbl10 then
                callback("Missing setup", "Auto Create Listings 2", 3)
                tbl11 = false
                return
            end
            local v2 = task.spawn(function()
                while true do
                    if not tbl11 then
                        break
                    end
                    fn5(v6, tbl9, tbl10, function() end)
                    task.wait(6)
                end
                tbl12 = nil
            end)
            tbl12 = v2
        else
            tbl11 = false
            if tbl12 then
                tbl12 = nil
            end
        end
    end
    tbl14.Callback = tbl15
    createToggle3(tab, tbl14)
    createToggle3 = tab.CreateDivider
    createToggle3(tab)
    createToggle3 = tab.CreateSection
    createToggle3(tab, "Auto Unlist")
    createToggle3 = {}
    tbl14 = tab
    local createDropdown3 = tab.CreateDropdown
    tbl15 = {}
    tbl15.Name = "Select Pet/s"
    tbl15.Options = v12
    tbl16 = {}
    tbl15.CurrentOption = tbl16
    tbl15.MultipleOptions = true
    tbl15.Flag = "selectPetsForUnlist"
    function tbl16(arg10)
        createToggle3 = arg10
    end
    tbl15.Callback = tbl16
    local v58 = createDropdown3(tbl14, tbl15)
    tbl14 = nil
    tbl16 = tab
    tbl15 = tab.CreateInput
    tbl17 = {}
    tbl17.Name = "Search"
    tbl17.PlaceholderText = "Search Pet..."
    tbl17.RemoveTextAfterFocusLost = false
    function v9(arg10)
        if tbl14 then
            task.cancel(tbl14)
        end
        local v2 = task.delay(0.5, function()
            local list2 = {}
            local text = string.lower(arg10)
            if text == "" then
                list2 = v12
            else
                local v16, v18, v19 = ipairs(v12)
                for _, v in v16, v18, v19 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list2, v)
                    end
                end
            end
            v58:Refresh(list2)
            v58:Set(createToggle3)
        end)
        tbl14 = v2
    end
    tbl17.Callback = v9
    tbl15(tbl16, tbl17)
    tbl16 = tab
    tbl15 = tab.CreateButton
    tbl17 = {}
    tbl17.Name = "Clear selection"
    function v9()
        v58:Set({})
        createToggle3 = {}
    end
    tbl17.Callback = v9
    tbl15(tbl16, tbl17)
    tbl15 = false
    tbl16 = nil
    v9 = tab
    tbl17 = tab.CreateToggle
    list = {}
    list.Name = "Auto Unlist"
    list.CurrentValue = false
    list.Flag = "autoUnlist"
    function tbl18(arg10)
        local str4
        tbl15 = arg10
        if tbl15 then
            if tbl16 then
                return
            end
            str4 = ""
            callback("Auto Unlist running", str4, 3)
            local num2 = 5
            while 0 < num2 do
                if #createToggle3 ~= 0 then
                    break
                end
                str4 = 0.5
                task.wait(str4)
                num2 = num2 - 0.5
            end
            if #createToggle3 == 0 then
                str4 = "Please select Pet!"
                callback(str4, "", 3)
                tbl15 = false
                return
            end
            local name2 = game:GetService("Players").LocalPlayer.Name
            function str4(arg11, arg12)
                local service = game:GetService("Players")
                local service2 = game:GetService("ReplicatedStorage")
                local v16 = service2
                local forChild = service2.WaitForChild(v16, "Modules")
                v16 = forChild
                local forChild2 = forChild.WaitForChild(v16, "TradeBoothControllers")
                v16 = forChild2
                local v22, v23, v24, v25, v26, v27, v29, v31, v33, v34, v35, v37, v39, v41, v43, v45, v47, v48, v49, v50, v51, v52, v53, v54
                v22, v16, v23, v24, v25, v26, v27, v29, v31, v33, v34, v35, v37, v39, v41, v43, v45, v47, v48, v49, v50, v51, v52, v53, v54 = forChild2.WaitForChild(v16, "TradeBoothController")
                local module = require(v22, v16, v23, v24, v25, v26, v27, v29, v31, v33, v34, v35, v37, v39, v41, v43, v45, v47, v48, v49, v50, v51, v52, v53, v54)
                if not arg12 then
                    arg12 = 0.1
                end
                local function fn2(arg13)
                    local petType = arg13.PetType
                    if type(petType) == "table" then
                        return petType[1]
                    elseif type(petType) == "string" then
                        return petType
                    end
                end
                v16 = service.LocalPlayer
                local success, result = pcall(function()
                    return module:GetPlayerBoothData(v16)
                end)
                if success then
                    if type(result) == "table" then
                        local items = result.Items
                        local listings = result.Listings
                        if type(items) == "table" then
                            if type(listings) == "table" then
                                local v28, v30, v32 = pairs(items)
                                for _, v in v28, v30, v32 do
                                    if type(v) == "table" then
                                        local v36 = fn2(v)
                                        if v36 and arg11 then
                                            if string.lower(v36) == string.lower(arg11) then
                                                local v38 = nil
                                                local v40 = nil
                                                local v42, v44, v46 = pairs(listings)
                                                for k, v2 in v42, v44, v46 do
                                                    if v2.ItemId == v.UUID then
                                                        v38 = v2
                                                        v40 = k
                                                        break
                                                    end
                                                end
                                                if v38 then
                                                    if type(v38.Price) == "number" then
                                                        local tbl34 = {v40}
                                                        local booths = game:GetService("ReplicatedStorage"):WaitForChild("GameEvents", 9000000000):WaitForChild("TradeEvents", 9000000000):WaitForChild("Booths", 9000000000)
                                                        booths:WaitForChild("RemoveListing", 9000000000):InvokeServer(unpack(tbl34))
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
                task.wait(arg12)
            end
            local v20 = task.spawn(function()
                while true do
                    if not tbl15 then
                        break
                    end
                    local v2, v16, v21 = ipairs(createToggle3)
                    for _, v in v2, v16, v21 do
                        if not tbl15 then
                            break
                        end
                        str4(v)
                        task.wait(0.2)
                    end
                    task.wait(6)
                end
                tbl16 = nil
            end)
            tbl16 = v20
        else
            tbl15 = false
            if tbl16 then
                tbl16 = nil
            end
        end
    end
    list.Callback = tbl18
    tbl17(v9, list)
    v9 = tab
    tbl17 = tab.CreateDivider
    tbl17(v9)
    v9 = tab
    tbl17 = tab.CreateSection
    tbl17(v9, "Auto Accept Gift")
    tbl17 = 5
    v9 = false
    list = {}
    tbl18 = {}
    v10 = tab
    createInput = tab.CreateInput
    name = {}
    name.Name = "Delay to Accept"
    name.CurrentValue = ""
    name.PlaceholderText = "Seconds"
    name.RemoveTextAfterFocusLost = false
    name.Flag = "delayToAcceptGift"
    function tbl19(arg10)
        local num2 = tonumber(arg10)
        if not num2 then
            num2 = 5
        end
        tbl17 = num2
    end
    name.Callback = tbl19
    createInput(v10, name)
    v10 = tab
    createInput = tab.CreateToggle
    name = {}
    name.Name = "Auto Accept Gifts"
    name.CurrentValue = false
    name.Flag = "autoAcceptGifts"
    function tbl19(arg10)
        local Players = game:GetService("Players")
        local service = game:GetService("ReplicatedStorage")
        local localPlayer = Players.LocalPlayer
        local waitForChild = localPlayer.WaitForChild
        local instance = waitForChild(localPlayer, "PlayerGui")
        local giftPet = service:WaitForChild("GameEvents"):WaitForChild("GiftPet")
        v9 = arg10
        if arg10 then
            local connection3 = giftPet.OnClientEvent:Connect(function(arg11, arg12, arg13)
                if not arg11 or tbl18[arg11] then
                    return
                end
                tbl18[arg11] = true
                table.insert(list, {giftID = arg11, petName = arg12, sender = arg13})
            end)
            task.spawn(function()
                local button
                local num2 = 0
                while true do
                    if not v9 then
                        break
                    end
                    if 0 < #list then
                        local v2 = os.clock()
                        if v2 - num2 >= tbl17 then
                            local giftNotification = instance:FindFirstChild("Gift_Notification")
                            if giftNotification then
                                local frame = giftNotification.Frame
                                if frame then
                                    local frame2 = giftNotification.Frame
                                    button = "Gift_Notification"
                                    frame = frame2:FindFirstChild(button)
                                end
                                if frame then
                                    local holder = frame.Holder
                                    if holder then
                                        local holder2 = frame.Holder
                                        button = holder2
                                        holder = holder2.FindFirstChild(button, "Frame")
                                    end
                                    if holder then
                                        button = holder.FindFirstChild
                                        button = button(holder, "Accept")
                                        if button then
                                            if button:IsA("TextButton") or button:IsA("ImageButton") then
                                                num2 = v2
                                                table.remove(list, 1)
                                                pcall(function()
                                                    firesignal(button.MouseButton1Click)
                                                end)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(0.1)
                end
            end)
        else
            list = {}
            tbl18 = {}
        end
    end
    name.Callback = tbl19
    createInput(v10, name)
    v10 = tab
    createInput = tab.CreateDivider
    createInput(v10)
    createInput = false
    v10 = nil
    name = ""
    tbl19 = {}
    num = 2
    v11 = tab
    local createSection3 = tab.CreateSection
    createSection3(v11, "Auto Send Gift")
    v11 = tab
    local createInput2 = tab.CreateInput
    createInput2(v11, {
        Name = "Gift Target Username",
        PlaceholderText = "Enter username",
        RemoveTextAfterFocusLost = false,
        Flag = "GiftTargetUser",
        Callback = function(value)
            name = value
        end,
    })
    v11 = tab
    local createDropdown4 = tab.CreateDropdown
    local v59 = createDropdown4(v11, {
        Name = "Select Pet",
        Options = v12,
        CurrentOption = {},
        Flag = "GiftPetSelect",
        MultipleOptions = true,
        Callback = function(value)
            tbl19 = value
        end,
    })
    v11 = nil
    tbl20 = {}
    tbl20.Name = "Search"
    tbl20.PlaceholderText = "Search Pet..."
    tbl20.RemoveTextAfterFocusLost = false
    tbl20.Callback = function(arg10)
        if v11 then
            task.cancel(v11)
        end
        local v2 = task.delay(0.5, function()
            local list2 = {}
            local text = string.lower(arg10)
            if text == "" then
                list2 = v12
            else
                local v16, v18, v19 = ipairs(v12)
                for _, v in v16, v18, v19 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list2, v)
                    end
                end
            end
            v59:Refresh(list2)
            v59:Set(tbl19)
        end)
        v11 = v2
    end
    tab:CreateInput(tbl20)
    tbl20 = {}
    tbl20.Name = "Select All"
    tbl20.Callback = function()
        if #v12 == 0 then
            return
        end
        v59:Set(v12)
        tbl19 = v12
    end
    tab:CreateButton(tbl20)
    tbl20 = {}
    tbl20.Name = "Clear selection"
    tbl20.Callback = function()
        v59:Set({})
        tbl19 = {}
    end
    tab:CreateButton(tbl20)
    local fn = function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local success, result = pcall(function()
            return require(ReplicatedStorage:WaitForChild("Data"):WaitForChild("PetRegistry"):WaitForChild("PetMutationRegistry"))
        end)
        if not success or type(result) ~= "table" then
            warn("Failed to load PetMutationRegistry module.")
            local tbl34 = {}
            return tbl34
        end
        local petMutationRegistry = result.PetMutationRegistry
        if type(petMutationRegistry) ~= "table" then
            warn("MachineMutationTypes not found in PetMutationRegistry.")
            return {}
        end
        local list2 = {}
        local v16, v18, v19 = pairs(petMutationRegistry)
        for k, v in v16, v18, v19 do
            table.insert(list2, tostring(k))
        end
        table.sort(list2)
        return list2
    end
    local v17 = fn()
    tbl20 = nil
    local createDropdown5 = tab.CreateDropdown
    tbl21 = {}
    tbl21.Name = "Select Mutation"
    tbl21.Options = v17
    local tbl27 = {}
    tbl21.CurrentOption = tbl27
    tbl21.MultipleOptions = true
    tbl21.Flag = "selectedMutationsForAutoGift"
    tbl21.Callback = function(arg10)
        tbl20 = arg10
    end
    local v60 = createDropdown5(tab, tbl21)
    tbl21 = tab
    local createButton = tab.CreateButton
    local tbl28 = {Name = "Clear mutations"}
    function v13()
        if v60 then
            v60:Set({})
            tbl20 = {}
        end
    end
    tbl28.Callback = v13
    createButton(tbl21, tbl28)
    tbl21 = tab
    local createInput3 = tab.CreateInput
    local tbl36 = {
        Name = "Gift Delay (seconds)",
        PlaceholderText = "Enter delay",
        RemoveTextAfterFocusLost = false,
        Flag = "GiftDelayInput",
    }
    function v13(arg10)
        local num2 = tonumber(arg10)
        if num2 and 0 < num2 then
            num = num2
        else
            num = 4
        end
    end
    tbl36.Callback = v13
    createInput3(tbl21, tbl36)
    tbl21 = tab
    local createToggle4 = tab.CreateToggle
    local tbl37 = {
        Name = "Auto Send Gift",
        CurrentValue = false,
        Flag = "autoSendGift",
    }
    function v13(arg10)
        createInput = arg10
        if createInput then
            if v10 then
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
            local v16 = task.spawn(function()
                local Players = game:GetService("Players")
                local ReplicatedStorage = game:GetService("ReplicatedStorage")
                local localPlayer = Players.LocalPlayer
                local petGiftingService = ReplicatedStorage:WaitForChild("GameEvents", 9000000000):WaitForChild("PetGiftingService", 9000000000)
                while true do
                    if not createInput then
                        break
                    end
                    if name ~= "" then
                        if 0 < #tbl19 then
                            local child = Players:FindFirstChild(name)
                            if child then
                                if createInput then
                                    local v18, v19, v20 = ipairs(localPlayer:WaitForChild("Backpack"):GetChildren())
                                    for _, tool in v18, v19, v20 do
                                        if tool:IsA("Tool") then
                                            if tool:GetAttribute("d") == false then
                                                if createInput then
                                                    local v21 = tool.Name:match("^(.-)%s*%[")
                                                    if not v21 then
                                                        v21 = tool.Name
                                                    end
                                                    local v22 = v21:match("^%s*(.-)%s*$")
                                                    local v23, v24, v25 = ipairs(tbl19)
                                                    for _, v in v23, v24, v25 do
                                                        local v26 = tbl20
                                                        if not v26 then
                                                            v26 = {}
                                                        end
                                                        if 0 < #v26 then
                                                            local v27, v28, v29 = ipairs(v26)
                                                            for _, v2 in v27, v28, v29 do
                                                                local text = v2 .. " " .. v
                                                                if v2 == "Normal" then
                                                                    text = v
                                                                end
                                                                if v22 == text then
                                                                    if createInput then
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
                                                        if #v26 == 0 and v22 == v then
                                                            if createInput then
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
                v10 = nil
            end)
            v10 = v16
        else
            createInput = false
            if v10 then
                v10 = nil
            end
        end
    end
    tbl37.Callback = v13
    createToggle4(tbl21, tbl37)
    tbl21 = tab
    local createSection4 = tab.CreateSection
    createSection4(tbl21, "Auto Snipe")
    tbl21 = tab
    local createParagraph3 = tab.CreateParagraph
    local tbl38 = {Title = "Pets:", Content = "None"}
    local v61 = createParagraph3(tbl21, tbl38)
    tbl21 = {}
    v13 = tab
    local createDropdown6 = tab.CreateDropdown
    tbl23 = {}
    tbl23.Name = "Select Pet/s"
    tbl23.Options = v12
    tbl24 = {}
    tbl23.CurrentOption = tbl24
    tbl23.MultipleOptions = true
    tbl23.Flag = "selectPetsForAutoSnipe"
    function tbl24(list2)
        tbl21 = list2
        local v = table.concat(list2, ", ")
        if v == "" then
            v = "None"
        end
        v61:Set({Title = "Pets:", Content = v})
    end
    tbl23.Callback = tbl24
    local v62 = createDropdown6(v13, tbl23)
    v13 = nil
    tbl24 = tab
    tbl23 = tab.CreateInput
    tbl25 = {}
    tbl25.Name = "Search"
    tbl25.PlaceholderText = "Search Pet..."
    tbl25.RemoveTextAfterFocusLost = false
    tbl25.Callback = function(arg10)
        if v13 then
            task.cancel(v13)
        end
        local v2 = task.delay(0.5, function()
            local list2 = {}
            local text = string.lower(arg10)
            if text == "" then
                list2 = v12
            else
                local v16, v18, v19 = ipairs(v12)
                for _, v in v16, v18, v19 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list2, v)
                    end
                end
            end
            v62:Refresh(list2)
            v62:Set(tbl21)
        end)
        v13 = v2
    end
    tbl23(tbl24, tbl25)
    tbl24 = tab
    tbl23 = tab.CreateButton
    tbl25 = {}
    tbl25.Name = "Clear selection"
    tbl25.Callback = function()
        v62:Set({})
        tbl21 = {}
    end
    tbl23(tbl24, tbl25)
    tbl23 = nil
    tbl25 = tab
    tbl24 = tab.CreateDropdown
    local tbl39 = {Name = "KG Mode"}
    local tbl40 = {[1] = "Above", [2] = "Below"}
    tbl39.Options = tbl40
    local tbl41 = {[1] = ""}
    tbl39.CurrentOption = tbl41
    tbl39.MultipleOptions = false
    tbl39.Flag = "KGmodeAutoSnipe"
    tbl39.Callback = function(arg10)
        tbl23 = string.lower(arg10[1])
    end
    tbl24(tbl25, tbl39)
    tbl24 = nil
    tbl25 = tab.CreateInput
    local tbl42 = {
        Name = "Base KG to snipe",
        CurrentValue = "",
        PlaceholderText = "Weight",
        RemoveTextAfterFocusLost = false,
        Flag = "kgToSnipe",
    }
    function str2(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl24 = num2
        else
            tbl24 = 0
        end
    end
    tbl42.Callback = str2
    tbl25(tab, tbl42)
    tbl25 = nil
    local createInput4 = tab.CreateInput
    str2 = {}
    str2.Name = "Buy Price (below or equal)"
    str2.CurrentValue = ""
    str2.PlaceholderText = "Tokens"
    str2.RemoveTextAfterFocusLost = false
    str2.Flag = "tokenPriceForAutoSnipe"
    function str3(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl25 = num2
        else
            tbl25 = 0
        end
    end
    str2.Callback = str3
    createInput4(tab, str2)
    local function fn6(arg10, arg11, arg12, arg13, arg14)
        local service = game:GetService("Players")
        local service2 = game:GetService("ReplicatedStorage")
        local module = require(service2:WaitForChild("Modules"):WaitForChild("TradeBoothControllers"):WaitForChild("TradeBoothController"))
        if not arg14 then
            arg14 = 0.1
        end
        local list2 = {}
        local function fn2(arg15)
            local petType = arg15.PetType
            if type(petType) == "table" then
                return petType[1]
            elseif type(petType) == "string" then
                return petType
            end
        end
        local v18, v19, v20 = ipairs(service:GetPlayers())
        for _, player in v18, v19, v20 do
            local success, result = pcall(function()
                return module:GetPlayerBoothData(player)
            end)
            if success then
                if type(result) == "table" then
                    local items = result.Items
                    local listings = result.Listings
                    if type(items) == "table" then
                        if type(listings) == "table" then
                            local v21, v22, v23 = pairs(items)
                            for _, v in v21, v22, v23 do
                                if type(v) == "table" then
                                    local v24 = fn2(v)
                                    local petData = v.PetData
                                    if petData then
                                        petData = v.PetData.BaseWeight
                                    end
                                    local num2 = tonumber(petData)
                                    if v24 and arg10 then
                                        if string.lower(v24) == string.lower(arg10) then
                                            local v25 = nil
                                            local v26 = nil
                                            local v27, v28, v29 = pairs(listings)
                                            for k, v2 in v27, v28, v29 do
                                                if v2.ItemId == v.UUID then
                                                    v25 = v2
                                                    v26 = k
                                                    break
                                                end
                                            end
                                            if v25 then
                                                if type(v25.Price) == "number" and num2 then
                                                    local v2 = math.floor(num2 * 1.1 * 100 + 0.5) / 100
                                                    local flag = false
                                                    if arg12 and arg13 then
                                                        local text = string.lower(arg12)
                                                        if text == "below" then
                                                            flag = arg13 > v2
                                                        elseif text == "above" then
                                                            flag = arg13 < v2
                                                        end
                                                    else
                                                        flag = false
                                                    end
                                                    if flag then
                                                        if arg11 >= v25.Price then
                                                            table.insert(list2, {
                                                                UserId = player.UserId,
                                                                Username = player.Name,
                                                                ListingId = v26,
                                                                PetData = v,
                                                                BaseWeightFound = v2,
                                                                ListingInfo = v25,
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
            task.wait(arg14)
        end
        return list2
    end
    local function fn7(arg10, arg11, arg12)
        local service = game:GetService("Players")
        local instance = game:GetService("ReplicatedStorage")
        if not arg12 then
            arg12 = 0.1
        end
        local remote = service
        local getPlayerByUserId = service.GetPlayerByUserId
        local v = getPlayerByUserId(remote, arg10)
        if not v then
            remote = false
            return remote, "Player not found"
        end
        remote = instance.WaitForChild
        remote = remote(instance, "GameEvents")
        local v2 = remote
        remote = remote.WaitForChild
        remote = remote(v2, "TradeEvents")
        local v16 = remote
        remote = remote.WaitForChild
        remote = remote(v16, "Booths")
        local v18 = remote
        remote = remote.WaitForChild
        remote = remote(v18, "BuyListing")
        local success, result = pcall(function()
            return remote:InvokeServer(v, arg11)
        end)
        if not success then
            return false, "Invoke failed"
        end
        return true, result
    end
    str2 = false
    str3 = nil
    v14 = tab
    local createToggle5 = tab.CreateToggle
    local tbl43 = {
        Name = "Auto Snipe",
        CurrentValue = false,
        Flag = "autoSnipe",
    }
    function v15(arg10)
        str2 = arg10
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
                local list2 = {}
                if #tbl21 == 0 then
                    table.insert(list2, "Pets")
                end
                local v16 = tbl24
                if not v16 or tbl24 < 0 then
                    table.insert(list2, "Base KG")
                end
                local v18 = tbl25
                if not v18 or tbl25 <= 0 then
                    table.insert(list2, "Buy Price")
                end
                local v19 = tbl23
                if not v19 or tbl23 == "" then
                    table.insert(list2, "KG Mode")
                end
                if 0 < #list2 then
                    callback("Auto Snipe setup missing!", "Missing: " .. table.concat(list2, ", "), 5)
                    str2 = false
                    str3 = nil
                    return
                end
                callback("Auto Snipe running", "", 3)
                while true do
                    if not str2 then
                        break
                    end
                    local v20, v21, v22 = ipairs(tbl21)
                    for _, v in v20, v21, v22 do
                        local v23 = fn6(v, tbl25, tbl23, tbl24)
                        if #v23 == 0 then
                        end
                        local v24, v25, v26 = ipairs(v23)
                        for _, player in v24, v25, v26 do
                            local v27, v28 = fn7(player.UserId, player.ListingId, 0.5)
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
                            if v27 and v28 then
                                callback("Purchased: " .. v, "", 3)
                                if tbl.autoSnipeWebhook then
                                    callback2(tbl.webhookURL, v, tbl23, baseWeightFound, listingInfo, player.Username)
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
    tbl43.Callback = v15
    createToggle5(v14, tbl43)
    v14 = tab
    local createDivider3 = tab.CreateDivider
    createDivider3(v14)
    v14 = tab
    local createSection5 = tab.CreateSection
    createSection5(v14, "Auto Snipe 2")
    v14 = tab
    local createParagraph4 = tab.CreateParagraph
    local tbl44 = {Title = "Pets:", Content = "None"}
    local v63 = createParagraph4(v14, tbl44)
    v14 = {}
    v15 = tab
    local createDropdown7 = tab.CreateDropdown
    tbl29 = {}
    tbl29.Name = "Select Pet/s"
    tbl29.Options = v12
    tbl30 = {}
    tbl29.CurrentOption = tbl30
    tbl29.MultipleOptions = true
    tbl29.Flag = "selectPetsForAutoSnipe2"
    function tbl30(list2)
        v14 = list2
        local v = table.concat(list2, ", ")
        if v == "" then
            v = "None"
        end
        v63:Set({Title = "Pets:", Content = v})
    end
    tbl29.Callback = tbl30
    local v64 = createDropdown7(v15, tbl29)
    v15 = nil
    tbl30 = tab
    tbl29 = tab.CreateInput
    tbl31 = {}
    tbl31.Name = "Search"
    tbl31.PlaceholderText = "Search Pet..."
    tbl31.RemoveTextAfterFocusLost = false
    function tbl32(arg10)
        if v15 then
            task.cancel(v15)
        end
        local v2 = task.delay(0.5, function()
            local list2 = {}
            local text = string.lower(arg10)
            if text == "" then
                list2 = v12
            else
                local v16, v18, v19 = ipairs(v12)
                for _, v in v16, v18, v19 do
                    if string.find(string.lower(v), text, 1, true) then
                        table.insert(list2, v)
                    end
                end
            end
            v64:Refresh(list2)
            v64:Set(v14)
        end)
        v15 = v2
    end
    tbl31.Callback = tbl32
    tbl29(tbl30, tbl31)
    tbl30 = tab
    tbl29 = tab.CreateButton
    tbl31 = {}
    tbl31.Name = "Clear selection"
    function tbl32()
        v64:Set({})
        v14 = {}
    end
    tbl31.Callback = tbl32
    tbl29(tbl30, tbl31)
    tbl29 = nil
    tbl31 = tab
    tbl30 = tab.CreateDropdown
    tbl32 = {}
    tbl32.Name = "KG Mode"
    tbl33 = {}
    tbl33[1] = "Above"
    tbl33[2] = "Below"
    tbl32.Options = tbl33
    tbl33 = {}
    tbl33[1] = ""
    tbl32.CurrentOption = tbl33
    tbl32.MultipleOptions = false
    tbl32.Flag = "KGmodeAutoSnipe2"
    function tbl33(arg10)
        tbl29 = string.lower(arg10[1])
    end
    tbl32.Callback = tbl33
    tbl30(tbl31, tbl32)
    tbl30 = nil
    tbl32 = tab
    tbl31 = tab.CreateInput
    tbl33 = {}
    tbl33.Name = "Base KG to snipe"
    tbl33.CurrentValue = ""
    tbl33.PlaceholderText = "Weight"
    tbl33.RemoveTextAfterFocusLost = false
    tbl33.Flag = "kgToSnipe2"
    tbl33.Callback = function(arg10)
        local num2 = tonumber(arg10)
        if num2 then
            tbl30 = num2
        else
            tbl30 = 0
        end
    end
    tbl31(tbl32, tbl33)
    tbl31 = nil
    tbl33 = tab
    tbl32 = tab.CreateInput
    tbl32(tbl33, {
        Name = "Buy Price (below or equal)",
        CurrentValue = "",
        PlaceholderText = "Tokens",
        RemoveTextAfterFocusLost = false,
        Flag = "tokenPriceForAutoSnipe2",
        Callback = function(value)
            local num2 = tonumber(value)
            if num2 then
                tbl31 = num2
            else
                tbl31 = 0
            end
        end,
    })
    tbl32 = false
    tbl33 = nil
    tab:CreateToggle({
        Name = "Auto Snipe 2",
        CurrentValue = false,
        Flag = "autoSnipe2",
        Callback = function(value)
            tbl32 = value
            if tbl32 then
                if tbl33 then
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
                    local list2 = {}
                    if #v14 == 0 then
                        table.insert(list2, "Pets")
                    end
                    local v16 = tbl30
                    if not v16 or tbl30 < 0 then
                        table.insert(list2, "Base KG")
                    end
                    local v18 = tbl31
                    if not v18 or tbl31 <= 0 then
                        table.insert(list2, "Buy Price")
                    end
                    local v19 = tbl29
                    if not v19 or tbl29 == "" then
                        table.insert(list2, "KG Mode")
                    end
                    if 0 < #list2 then
                        callback("Auto Snipe 2 setup missing!", "Missing: " .. table.concat(list2, ", "), 5)
                        tbl32 = false
                        tbl33 = nil
                        return
                    end
                    callback("Auto Snipe 2 running", "", 3)
                    while true do
                        if not tbl32 then
                            break
                        end
                        local v20, v21, v22 = ipairs(v14)
                        for _, v in v20, v21, v22 do
                            local v24 = fn6(v, tbl31, tbl29, tbl30)
                            local v23, v25, v26 = ipairs(v24)
                            for _, player in v23, v25, v26 do
                                local v27, v28 = fn7(player.UserId, player.ListingId, 0.5)
                                local price = player.ListingInfo.Price
                                local baseWeightFound = player.BaseWeightFound
                                if v27 and v28 then
                                    callback("Purchased: " .. v, "", 3)
                                    if tbl.autoSnipeWebhook then
                                        callback2(tbl.webhookURL, v, tbl29, baseWeightFound, price, player.Username)
                                    end
                                else
                                    callback("Purchase Failed: " .. v, "", 3)
                                end
                            end
                        end
                        task.wait()
                    end
                    tbl33 = nil
                end)
                tbl33 = v2
            else
                tbl32 = false
                if tbl33 then
                    tbl33 = nil
                end
            end
        end,
    })
    tab:CreateDivider()
end
return tbl
