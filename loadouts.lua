--[[ ZeroVector Premium Report
  Services: ReplicatedStorage
  Remotes: ReplicatedStorage.GameEvents.PetsService:FireServer
  Worth a look:
    Writes files (writefile)
    Shares globals with other scripts (getgenv)
    Deletes files (delfile)
]]
return {
    init = function(arg, callback, window, arg2, arg3, arg4, arg5, arg6, callback2, arg7, arg8, arg9, arg10, arg11, arg12)
        local tab2, value2, isfolder2, v3, v4, v5
        local createTab = window.CreateTab
        local tab = createTab(window, "Loadouts")
        tab2 = tab
        local createSection = tab.CreateSection
        createSection(tab2, "Save custom team")
        local str4 = "BeastHub"
        tab2 = ""
        value2 = nil
        isfolder2 = isfolder
        v3 = str4
        isfolder2 = isfolder2(v3)
        if not isfolder2 then
            isfolder2 = makefolder
            v3 = str4
            isfolder2(v3)
        end
        isfolder2 = getgenv
        isfolder2 = isfolder2()
        v3 = getgenv
        v3 = v3()
        v3 = v3.preloadedCustomLoadouts
        if not v3 then
            v3 = {}
        end
        isfolder2.preloadedCustomLoadouts = v3
        v3 = tab
        isfolder2 = tab.CreateInput
        local tbl = {
            Name = "Set Name",
            CurrentValue = "",
            PlaceholderText = "text",
            RemoveTextAfterFocusLost = false,
        }
        function v4(arg13)
            local v
            local v7 = arg13 or v
            if not arg13 then
                v7 = ""
            end
            tab2 = tostring(v7)
        end
        tbl.Callback = v4
        isfolder2(v3, tbl)
        function isfolder2()
            local module = require(game:GetService("ReplicatedStorage").Modules.DataService)
            return module:GetData()
        end
        function v3()
            local v7 = isfolder2()
            if not v7.PetsData then
                return nil
            end
            local equippedPets = v7.PetsData.EquippedPets
            if not equippedPets or type(equippedPets) ~= "table" then
                return nil
            end
            local list = {}
            local v8, v9, v10 = ipairs(equippedPets)
            for _, v in v8, v9, v10 do
                table.insert(list, v)
            end
            return list
        end
        local function fn(arg13)
            local v7 = isfolder2()
            if v7.PetsData.PetInventory.Data then
                local v8, v9, v10 = pairs(v7.PetsData.PetInventory.Data)
                for k, v in v8, v9, v10 do
                    if k == arg13 then
                        return v.PetType .. " > " .. v.PetData.Name .. " > " .. string.format("%.2f", v.PetData.BaseWeight * 1.1) .. "kg"
                    end
                end
            end
        end
        v4 = nil
        v5 = nil
        local createButton = tab.CreateButton
        createButton(tab, {
            Name = "Save current team",
            Callback = function()
                if tab2 == "" then
                    callback("Invalid name", "Enter a loadout name", 3)
                    return
                end
                local text = str4 .. "/" .. tab2 .. ".txt"
                local v7 = v3()
                local str3 = ""
                if v7 then
                    local v8, v10, v12 = ipairs(v7)
                    for _, v in v8, v10, v12 do
                        str3 = str3 .. fn(v) .. ">" .. v .. "|\n"
                    end
                end
                if v7 then
                    if 0 < #v7 then
                        writefile(text, str3)
                        callback("Saved " .. tab2, "", 3)
                        refreshLoadouts()
                    end
                else
                    callback("No pets equipped", "", 3)
                end
                v4:Set({Title = "File name", Content = "None"})
                v5:Set({""})
                local env = getgenv()
                env.preloadedCustomLoadoutNames = {}
                local v9, v11, v13 = pairs(getgenv().preloadedCustomLoadouts)
                for k, v in v9, v11, v13 do
                    table.insert(getgenv().preloadedCustomLoadoutNames, k)
                end
                table.sort(getgenv().preloadedCustomLoadoutNames, function(arg13, arg14)
                    return string.lower(arg13) < string.lower(arg14)
                end)
                getgenv().LoadoutsChangedEvent:Fire()
            end,
        })
        local createParagraph = tab.CreateParagraph
        createParagraph(tab, {
            Title = "How to use saved teams/loadouts?",
            Content = "Go to any loadout dropdown selection and they will show up there. Example: Eggs tab auto hatching select Koi loadout, Pets tab auto mutations Leveling loadout, etc.",
        })
        local createDivider = tab.CreateDivider
        createDivider(tab)
        local createSection2 = tab.CreateSection
        createSection2(tab, "Load custom team")
        local createParagraph2 = tab.CreateParagraph
        local v2 = createParagraph2(tab, {Title = "File name", Content = "None"})
        v4 = v2
        local createDropdown = tab.CreateDropdown
        local v16 = createDropdown(tab, {
            Name = "Select",
            Options = {},
            CurrentOption = nil,
            MultipleOptions = false,
            Callback = function(value)
                if not value then
                    return
                end
                local v = typeof(value)
                if v == "table" then
                    value = value[1]
                end
                value2 = value
                local env = getgenv()
                local preloadedCustomLoadouts = env.preloadedCustomLoadouts
                local v6 = preloadedCustomLoadouts[value]
                if v6 and v6 ~= "" then
                    local success, result = pcall(function()
                        v4:Set({Title = value, Content = v6})
                    end)
                    if not success then
                        warn("Paragraph update failed:", result)
                    end
                else
                    v4:Set({Title = value, Content = "Empty loadout"})
                end
            end,
        })
        v5 = v16
        refreshLoadouts = function()
            local getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2 = getgenv2.preloadCustomLoadouts
            if getgenv2 then
                getgenv2 = getgenv
                getgenv2 = getgenv2()
                getgenv2 = getgenv2.preloadCustomLoadouts
                getgenv2()
            else
                getgenv2 = warn
                getgenv2("preloadCustomLoadouts not found in getgenv")
            end
            getgenv2 = getgenv
            getgenv2 = getgenv2()
            getgenv2 = getgenv2.preloadedCustomLoadoutNames
            if not getgenv2 then
                getgenv2 = {}
            end
            local success, result = pcall(function()
                v5:Refresh(getgenv2)
            end)
            if not success then
                warn("Dropdown refresh failed:", result)
            end
            if #getgenv2 == 0 then
                callback("No saved loadouts found", "", 3)
            end
        end
        local createButton2 = tab.CreateButton
        createButton2(tab, {Name = "Refresh List", Callback = refreshLoadouts})
        local refreshLoadouts2 = refreshLoadouts
        refreshLoadouts2()
        local function fn2(arg13)
            local list = {}
            local v = getgenv().preloadedCustomLoadouts[arg13]
            if not v then
                return list
            end
            local v7, v8, v9 = string.gmatch(v, "([^\n]+)")
            for k in v7, v8, v9 do
                local match = string.match(k, "({[%w%-]+})")
                if match then
                    table.insert(list, match)
                end
            end
            return list
        end
        local function fn3()
            local success, result = pcall(function()
                local v = callback2()
                if typeof(v) ~= "CFrame" then
                    return nil
                end
                return v * CFrame.new(0, 0, -5)
            end)
            if success then
                return result
            end
            return nil
        end
        tab:CreateButton({
            Name = "Load",
            Callback = function()
                if not value2 then
                    callback("No loadout selected", "", 3)
                    return
                end
                local v7 = fn2(value2)
                if #v7 == 0 then
                    callback("Empty loadout", "", 3)
                    return
                end
                arg12.isSafeToPickPlace = false
                task.wait(0.5)
                local v8 = v3()
                if v8 then
                    if 0 < #v8 then
                        local v9, v11, v13 = ipairs(v8)
                        for _, v in v9, v11, v13 do
                            game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer("UnequipPet", v)
                            task.wait()
                        end
                    end
                end
                local v10 = fn3()
                local v12, v14, v15 = ipairs(v7)
                for _, v in v12, v14, v15 do
                    game:GetService("ReplicatedStorage"):WaitForChild("GameEvents"):WaitForChild("PetsService"):FireServer("EquipPet", v, v10)
                    task.wait()
                end
                arg12.isSafeToPickPlace = true
                task.wait()
                callback("Loaded " .. value2, "", 3)
            end,
        })
        tab:CreateButton({
            Name = "Delete Loadout",
            Callback = function()
                local callback3 = value2
                if not callback3 then
                    callback3 = callback
                    callback3("No loadout selected", "", 3)
                    return
                end
                callback3 = str4
                callback3 = callback3 .. "/" .. value2 .. ".txt"
                if not isfile(callback3) then
                    callback("File does not exist", "", 3)
                    return
                end
                local success, result = pcall(function()
                    delfile(callback3)
                end)
                if success then
                    callback("Deleted " .. value2, "", 3)
                    value2 = nil
                    v4:Set({Title = "File name", Content = "None"})
                    refreshLoadouts()
                else
                    callback("Failed to delete: " .. tostring(result), "", 3)
                end
                getgenv().LoadoutsChangedEvent:Fire()
            end,
        })
        tab:CreateDivider()
    end,
}
