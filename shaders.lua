--[[ ZeroVector Premium Report
  Services: Lighting
  Worth a look:
    Shares globals with other scripts (getgenv)
]]
return {
    init = function(arg, callback, window, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
        local str, v4, v5, flag2, num, tab2, fn, v9, createToggle, instance3
        local createTab = window.CreateTab
        local tab = createTab(window, "Shaders")
        local Lighting = game:GetService("Lighting")
        str = "Default"
        local tbl = {
            ["Midnight (00:00)"] = 0,
            ["Dawn (06:00)"] = 6,
            ["Sunrise (07:00)"] = 7,
            ["Morning (09:00)"] = 9,
            ["Noon (12:00)"] = 12,
            ["Afternoon (15:00)"] = 15,
            ["Sunset (18:30)"] = 18.5,
            ["Dusk (20:00)"] = 20,
        }
        local function fn3()
            if str ~= "Default" then
                if tbl[str] then
                    Lighting.ClockTime = tbl[str]
                end
            end
        end
        local function fn4()
            Lighting.ClockTime = 14
            Lighting.Brightness = 2
            Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
            Lighting.Ambient = Color3.fromRGB(128, 128, 128)
            Lighting.FogEnd = 100000
            Lighting.FogStart = 0
            Lighting.GlobalShadows = true
            Lighting.GeographicLatitude = 41.733
            local v, v11, v17 = ipairs(Lighting:GetChildren())
            for _, instance in v, v11, v17 do
                local v19 = instance:IsA("Sky")
                if v19 or instance:IsA("Atmosphere") or instance:IsA("PostEffect") then
                    instance:Destroy()
                end
            end
            local v10, v16, v18 = ipairs(workspace.Terrain:GetChildren())
            for _, clouds in v10, v16, v18 do
                if clouds:IsA("Clouds") then
                    clouds:Destroy()
                end
            end
        end
        v4 = nil
        v5 = nil
        local tbl3 = {}
        local list = {}
        flag2 = false
        num = 0
        tab2 = tab
        local createSection = tab.CreateSection
        createSection(tab2, "BeastHub Custom Shaders")
        tab2 = tab
        local createParagraph = tab.CreateParagraph
        local tbl4 = {Title = "Current selected shader:", Content = "None"}
        local v2 = createParagraph(tab2, tbl4)
        tab2 = nil
        local function fn5()
            local tbl2 = {Title = "Current selected shader:"}
            local v10 = v4
            if not v10 then
                v10 = "None"
            end
            tbl2.Content = v10
            v2:Set(tbl2)
        end
        local function fn6()
            local v = v5
            if not v or flag2 then
                return
            end
            num = tick()
            local success, result = pcall(v5)
            flag2 = false
            if not success then
                warn("Shader failed: " .. tostring(result))
            end
        end
        local function fn2(arg14, arg15)
            tbl3[arg14] = arg15
            tab:CreateButton({
                Name = arg14,
                Callback = function()
                    v4 = arg14
                    v5 = arg15
                    fn5()
                    fn6()
                    tab2:Set(v4)
                end,
            })
        end
        local function fn7()
            return
        end
        fn = function()
            local v10, v16, v18 = ipairs(list)
            for _, connection in v10, v16, v18 do
                connection:Disconnect()
            end
            table.clear(list)
            local v11, v17, v19 = ipairs({"ClockTime", "Brightness", "OutdoorAmbient", "Ambient"})
            for _, v in v11, v17, v19 do
                table.insert(list, Lighting:GetPropertyChangedSignal(v):Connect(fn7))
            end
            table.insert(list, Lighting.ChildAdded:Connect(fn7))
            table.insert(list, Lighting.ChildRemoved:Connect(fn7))
        end
        fn()
        fn = false
        v9 = nil
        instance3 = tab
        createToggle = tab.CreateToggle
        createToggle(instance3, {
            Name = "Auto Loop Shader",
            CurrentValue = false,
            Flag = "autoLoopShader",
            Callback = function(value)
                fn = value
                if fn then
                    if v9 then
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
                    callback("Auto Loop Shader running", "", 3)
                    local v = task.spawn(function()
                        while true do
                            if not fn then
                                break
                            end
                            fn6()
                            task.wait(3)
                        end
                        v9 = nil
                    end)
                    v9 = v
                else
                    fn = false
                    if v9 then
                        v9 = nil
                    end
                end
            end,
        })
        instance3 = tab
        createToggle = tab.CreateButton
        createToggle(instance3, {
            Name = "Clear Saved Shader on Startup",
            Callback = function()
                local success, result = pcall(function()
                    print("[Shader Debug] Clearing selected shader...")
                    v4 = nil
                    v5 = nil
                    print("[Shader Debug] Updating paragraph...")
                    fn5()
                    print("[Shader Debug] Clearing dropdown...")
                    tab2:Set("")
                    print("[Shader Debug] Clear completed.")
                    str = "Default"
                    fn3()
                end)
                if not success then
                    warn("[Shader Debug] Clear callback failed: " .. tostring(result))
                end
            end,
        })
        instance3 = tab
        createToggle = tab.CreateDropdown
        createToggle(instance3, {
            Name = "Select Time Override",
            Options = {
                "Default",
                "Midnight (00:00)",
                "Dawn (06:00)",
                "Sunrise (07:00)",
                "Morning (09:00)",
                "Noon (12:00)",
                "Afternoon (15:00)",
                "Sunset (18:30)",
                "Dusk (20:00)",
            },
            CurrentOption = {"Default"},
            MultipleOptions = false,
            Flag = "TimeOverrideDropdown",
            Callback = function(value)
                local v = value[1]
                if not v then
                    v = "Default"
                end
                str = v
                fn3()
            end,
        })
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "Default/Custom Requests")
        createToggle = fn2
        createToggle("Clear Weather", function()
            fn4()
            fn3()
        end)
        createToggle = fn2
        createToggle("Cloudy", function()
            fn4()
            Lighting.ClockTime = 17.628889
            Lighting.Brightness = 5.63
            Lighting.Ambient = Color3.fromRGB(0, 0, 0)
            Lighting.OutdoorAmbient = Color3.fromRGB(89, 68, 47)
            Lighting.ColorShift_Top = Color3.fromRGB(207, 114, 0)
            Lighting.EnvironmentDiffuseScale = 0.583
            Lighting.EnvironmentSpecularScale = 1
            Lighting.ExposureCompensation = 0.63
            Lighting.FogColor = Color3.fromRGB(146, 208, 255)
            Lighting.FogStart = 300
            Lighting.FogEnd = 3000
            Lighting.GeographicLatitude = 21.5893
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Enabled = true
            bloomEffect.Intensity = 1
            bloomEffect.Size = 90
            bloomEffect.Threshold = 2
            bloomEffect.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Enabled = true
            colorCorrectionEffect.Brightness = 0.04
            colorCorrectionEffect.Contrast = 0.15
            colorCorrectionEffect.Saturation = 0.2
            colorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)
            colorCorrectionEffect.Parent = Lighting
            local sky = Instance.new("Sky")
            sky.SkyboxBk = "rbxassetid://2177969403"
            sky.SkyboxDn = "rbxassetid://2177972406"
            sky.SkyboxFt = "rbxassetid://2177970251"
            sky.SkyboxLf = "rbxassetid://2177969836"
            sky.SkyboxRt = "rbxassetid://2177968823"
            sky.SkyboxUp = "rbxassetid://2177971305"
            sky.CelestialBodiesShown = true
            sky.StarCount = 500
            sky.SunAngularSize = 3
            sky.MoonAngularSize = 1.5
            sky.Parent = Lighting
            local sunRaysEffect = Instance.new("SunRaysEffect")
            sunRaysEffect.Enabled = true
            sunRaysEffect.Intensity = 0.004
            sunRaysEffect.Spread = 0.167
            sunRaysEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.357
            atmosphere.Offset = 0
            atmosphere.Color = Color3.fromRGB(165, 165, 165)
            atmosphere.Decay = Color3.fromRGB(16, 16, 16)
            atmosphere.Haze = 1.46
            atmosphere.Glare = 0.21
            atmosphere.Parent = Lighting
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v1: Basic Lighting & Atmosphere Fog Adjustments")
        createToggle = fn2
        createToggle("V1 - Golden Hour Sunset", function()
            fn4()
            Lighting.ClockTime = 18.5
            Lighting.Brightness = 1.8
            Lighting.OutdoorAmbient = Color3.fromRGB(100, 80, 110)
            Lighting.Ambient = Color3.fromRGB(180, 100, 60)
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(240, 140, 80)
            atmosphere.Decay = Color3.fromRGB(80, 40, 40)
            atmosphere.Haze = 3
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V1 - Cyberpunk Neon Night", function()
            fn4()
            Lighting.ClockTime = 0
            Lighting.Brightness = 0.5
            Lighting.OutdoorAmbient = Color3.fromRGB(20, 10, 40)
            Lighting.Ambient = Color3.fromRGB(40, 20, 60)
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.35
            atmosphere.Color = Color3.fromRGB(100, 20, 150)
            atmosphere.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Contrast = 0.3
            colorCorrectionEffect.Saturation = 0.5
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 1.5
            bloomEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V1 - Blood Moon Horror", function()
            fn4()
            Lighting.ClockTime = 23
            Lighting.Brightness = 0.8
            Lighting.OutdoorAmbient = Color3.fromRGB(60, 20, 20)
            Lighting.Ambient = Color3.fromRGB(80, 10, 10)
            Lighting.FogEnd = 400
            Lighting.FogColor = Color3.fromRGB(50, 10, 10)
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.55
            atmosphere.Color = Color3.fromRGB(140, 30, 30)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V1 - Arctic Blizzard", function()
            fn4()
            Lighting.ClockTime = 12
            Lighting.Brightness = 1.5
            Lighting.OutdoorAmbient = Color3.fromRGB(180, 200, 220)
            Lighting.Ambient = Color3.fromRGB(200, 210, 230)
            Lighting.FogEnd = 150
            Lighting.FogColor = Color3.fromRGB(220, 230, 240)
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.75
            atmosphere.Color = Color3.fromRGB(230, 240, 250)
            atmosphere.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.95
            clouds.Density = 0.8
            clouds.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V1 - Toxic Wasteland", function()
            fn4()
            Lighting.ClockTime = 15
            Lighting.Brightness = 1.5
            Lighting.OutdoorAmbient = Color3.fromRGB(100, 120, 60)
            Lighting.Ambient = Color3.fromRGB(120, 140, 50)
            Lighting.FogEnd = 300
            Lighting.FogColor = Color3.fromRGB(90, 110, 40)
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.6
            atmosphere.Color = Color3.fromRGB(140, 180, 60)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V1 - Gloomy Rainy Day", function()
            fn4()
            Lighting.ClockTime = 13
            Lighting.Brightness = 1.2
            Lighting.OutdoorAmbient = Color3.fromRGB(90, 100, 110)
            Lighting.Ambient = Color3.fromRGB(100, 110, 120)
            Lighting.FogEnd = 800
            Lighting.FogColor = Color3.fromRGB(100, 110, 120)
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.9
            clouds.Density = 0.6
            clouds.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Saturation = -0.3
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V1 - Deep Space Eclipse", function()
            fn4()
            Lighting.ClockTime = 0
            Lighting.Brightness = 0.2
            Lighting.OutdoorAmbient = Color3.fromRGB(10, 10, 20)
            Lighting.Ambient = Color3.fromRGB(20, 20, 30)
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.1
            atmosphere.Color = Color3.fromRGB(5, 5, 10)
            atmosphere.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.TintColor = Color3.fromRGB(180, 200, 255)
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v2: Custom Sky Service, Space & Celestial Bodies")
        createToggle = fn2
        createToggle("V2 - Deep Space Galaxy", function()
            fn4()
            Lighting.ClockTime = 0
            Lighting.Brightness = 0.2
            Lighting.OutdoorAmbient = Color3.fromRGB(15, 15, 30)
            Lighting.Ambient = Color3.fromRGB(30, 30, 50)
            local sky = Instance.new("Sky")
            sky.StarCount = 5000
            sky.CelestialBodiesShown = true
            sky.MoonAngularSize = 15
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.1
            atmosphere.Color = Color3.fromRGB(10, 10, 25)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V2 - Ethereal Purple Nebula", function()
            fn4()
            Lighting.ClockTime = 23.5
            Lighting.Brightness = 0.5
            Lighting.OutdoorAmbient = Color3.fromRGB(60, 20, 80)
            Lighting.Ambient = Color3.fromRGB(80, 30, 100)
            local sky = Instance.new("Sky")
            sky.StarCount = 4000
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.45
            atmosphere.Color = Color3.fromRGB(160, 50, 220)
            atmosphere.Decay = Color3.fromRGB(40, 10, 70)
            atmosphere.Haze = 3
            atmosphere.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Saturation = 0.4
            colorCorrectionEffect.Contrast = 0.2
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V2 - Midnight Aurora Borealis", function()
            fn4()
            Lighting.ClockTime = 1
            Lighting.Brightness = 0.7
            Lighting.OutdoorAmbient = Color3.fromRGB(10, 50, 40)
            Lighting.Ambient = Color3.fromRGB(20, 80, 60)
            local sky = Instance.new("Sky")
            sky.StarCount = 3000
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.5
            atmosphere.Color = Color3.fromRGB(50, 220, 150)
            atmosphere.Decay = Color3.fromRGB(10, 40, 30)
            atmosphere.Glare = 0.4
            atmosphere.Haze = 4
            atmosphere.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 1.2
            bloomEffect.Size = 30
            bloomEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V2 - Solar Eclipse Corona", function()
            fn4()
            Lighting.ClockTime = 12
            Lighting.Brightness = 0.3
            Lighting.OutdoorAmbient = Color3.fromRGB(40, 40, 50)
            Lighting.Ambient = Color3.fromRGB(50, 50, 60)
            local sky = Instance.new("Sky")
            sky.StarCount = 2000
            sky.CelestialBodiesShown = true
            sky.SunAngularSize = 35
            sky.MoonAngularSize = 38
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.6
            atmosphere.Color = Color3.fromRGB(80, 90, 120)
            atmosphere.Glare = 1
            atmosphere.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Saturation = -0.6
            colorCorrectionEffect.Contrast = 0.4
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V2 - Retro Classic Blue Night", function()
            fn4()
            Lighting.ClockTime = 0
            Lighting.Brightness = 1
            Lighting.OutdoorAmbient = Color3.fromRGB(40, 60, 100)
            Lighting.Ambient = Color3.fromRGB(60, 80, 140)
            local sky = Instance.new("Sky")
            sky.StarCount = 1000
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.2
            atmosphere.Color = Color3.fromRGB(70, 120, 200)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V2 - Blood Moon Apocalypse", function()
            fn4()
            Lighting.ClockTime = 22
            Lighting.Brightness = 0.6
            Lighting.OutdoorAmbient = Color3.fromRGB(80, 20, 20)
            Lighting.Ambient = Color3.fromRGB(100, 30, 30)
            local sky = Instance.new("Sky")
            sky.StarCount = 2500
            sky.CelestialBodiesShown = true
            sky.MoonAngularSize = 25
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.65
            atmosphere.Color = Color3.fromRGB(200, 40, 40)
            atmosphere.Decay = Color3.fromRGB(60, 10, 10)
            atmosphere.Haze = 6
            atmosphere.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v3: Full Environment (Sky + Clouds + Lighting + Bloom)")
        createToggle = fn2
        createToggle("V3 - Golden Hour Sunset Paradise", function()
            fn4()
            Lighting.ClockTime = 18.2
            Lighting.Brightness = 2.2
            Lighting.OutdoorAmbient = Color3.fromRGB(120, 90, 110)
            Lighting.Ambient = Color3.fromRGB(200, 120, 70)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 25
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.4
            clouds.Density = 0.5
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.35
            atmosphere.Color = Color3.fromRGB(255, 150, 90)
            atmosphere.Glare = 0.8
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V3 - Cyberpunk Neon Downpour", function()
            fn4()
            Lighting.ClockTime = 22
            Lighting.Brightness = 1
            Lighting.OutdoorAmbient = Color3.fromRGB(30, 10, 50)
            Lighting.Ambient = Color3.fromRGB(50, 20, 80)
            Lighting.FogEnd = 600
            Lighting.FogColor = Color3.fromRGB(40, 15, 60)
            local sky = Instance.new("Sky")
            sky.StarCount = 1500
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.85
            clouds.Density = 0.7
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.6
            atmosphere.Color = Color3.fromRGB(120, 40, 180)
            atmosphere.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 1.8
            bloomEffect.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Saturation = 0.3
            colorCorrectionEffect.Contrast = 0.2
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V3 - Volcanic Ash Apocalypse", function()
            fn4()
            Lighting.ClockTime = 16
            Lighting.Brightness = 1.2
            Lighting.OutdoorAmbient = Color3.fromRGB(90, 40, 20)
            Lighting.Ambient = Color3.fromRGB(110, 50, 20)
            Lighting.FogEnd = 400
            Lighting.FogColor = Color3.fromRGB(70, 30, 15)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = false
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.95
            clouds.Density = 0.9
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.75
            atmosphere.Color = Color3.fromRGB(180, 70, 30)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V3 - Crystal Clear Tropical Noon", function()
            fn4()
            Lighting.ClockTime = 13
            Lighting.Brightness = 3
            Lighting.OutdoorAmbient = Color3.fromRGB(160, 180, 200)
            Lighting.Ambient = Color3.fromRGB(200, 220, 240)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.25
            clouds.Density = 0.3
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.25
            atmosphere.Color = Color3.fromRGB(130, 180, 240)
            atmosphere.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Saturation = 0.35
            colorCorrectionEffect.Contrast = 0.15
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V3 - Deep Sea Trench Vibe", function()
            fn4()
            Lighting.ClockTime = 12
            Lighting.Brightness = 0.8
            Lighting.OutdoorAmbient = Color3.fromRGB(10, 40, 50)
            Lighting.Ambient = Color3.fromRGB(20, 60, 70)
            Lighting.FogEnd = 250
            Lighting.FogColor = Color3.fromRGB(10, 50, 60)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = false
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.8
            atmosphere.Color = Color3.fromRGB(20, 90, 110)
            atmosphere.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.TintColor = Color3.fromRGB(150, 220, 255)
            colorCorrectionEffect.Saturation = -0.2
            colorCorrectionEffect.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V3 - Mystical Twilight Dream", function()
            fn4()
            Lighting.ClockTime = 19.5
            Lighting.Brightness = 1.4
            Lighting.OutdoorAmbient = Color3.fromRGB(70, 50, 100)
            Lighting.Ambient = Color3.fromRGB(100, 70, 140)
            local sky = Instance.new("Sky")
            sky.StarCount = 2000
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.5
            clouds.Density = 0.4
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.45
            atmosphere.Color = Color3.fromRGB(140, 80, 200)
            atmosphere.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 1.5
            bloomEffect.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v4: Essential Natural Sky & Volumetric Clouds")
        createToggle = fn2
        createToggle("V4 - Clear Sunny Sky", function()
            fn4()
            Lighting.ClockTime = 14
            Lighting.Brightness = 2.5
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 160, 180)
            Lighting.Ambient = Color3.fromRGB(180, 190, 200)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 21
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.15
            clouds.Density = 0.2
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.25
            atmosphere.Color = Color3.fromRGB(160, 200, 240)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Partly Cloudy Afternoon", function()
            fn4()
            Lighting.ClockTime = 15
            Lighting.Brightness = 2.2
            Lighting.OutdoorAmbient = Color3.fromRGB(120, 135, 150)
            Lighting.Ambient = Color3.fromRGB(160, 170, 180)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.45
            clouds.Density = 0.5
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.3
            atmosphere.Color = Color3.fromRGB(150, 185, 220)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Overcast Sky", function()
            fn4()
            Lighting.ClockTime = 13
            Lighting.Brightness = 1.6
            Lighting.OutdoorAmbient = Color3.fromRGB(110, 115, 125)
            Lighting.Ambient = Color3.fromRGB(130, 135, 145)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.8
            clouds.Density = 0.7
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.45
            atmosphere.Color = Color3.fromRGB(170, 180, 195)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Heavy Stormy Sky", function()
            fn4()
            Lighting.ClockTime = 12
            Lighting.Brightness = 1
            Lighting.OutdoorAmbient = Color3.fromRGB(50, 55, 65)
            Lighting.Ambient = Color3.fromRGB(70, 75, 85)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = false
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.95
            clouds.Density = 0.9
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.65
            atmosphere.Color = Color3.fromRGB(80, 90, 105)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Golden Sunrise Sky", function()
            fn4()
            Lighting.ClockTime = 6.3
            Lighting.Brightness = 1.8
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 90, 80)
            Lighting.Ambient = Color3.fromRGB(190, 130, 100)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 25
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.4
            clouds.Density = 0.4
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(255, 160, 100)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Clear Starry Night", function()
            fn4()
            Lighting.ClockTime = 0
            Lighting.Brightness = 0.4
            Lighting.OutdoorAmbient = Color3.fromRGB(20, 30, 50)
            Lighting.Ambient = Color3.fromRGB(30, 45, 70)
            local sky = Instance.new("Sky")
            sky.StarCount = 4500
            sky.MoonAngularSize = 20
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.05
            clouds.Density = 0.1
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.15
            atmosphere.Color = Color3.fromRGB(20, 35, 60)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Cloudy Night Sky", function()
            fn4()
            Lighting.ClockTime = 1
            Lighting.Brightness = 0.3
            Lighting.OutdoorAmbient = Color3.fromRGB(25, 30, 45)
            Lighting.Ambient = Color3.fromRGB(40, 50, 70)
            local sky = Instance.new("Sky")
            sky.StarCount = 1500
            sky.MoonAngularSize = 22
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.75
            clouds.Density = 0.65
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(30, 45, 75)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V4 - Deep Foggy Morning", function()
            fn4()
            Lighting.ClockTime = 7
            Lighting.Brightness = 1.4
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 145, 150)
            Lighting.Ambient = Color3.fromRGB(160, 165, 170)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.6
            clouds.Density = 0.8
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.75
            atmosphere.Color = Color3.fromRGB(200, 210, 220)
            atmosphere.Haze = 7
            atmosphere.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v5: High-Tier Aesthetic & Scaled Celestial Bodies")
        createToggle = fn2
        createToggle("V5 - Crimson Twilight / Burning Sunset", function()
            fn4()
            Lighting.ClockTime = 18.7
            Lighting.Brightness = 1.6
            Lighting.OutdoorAmbient = Color3.fromRGB(120, 40, 50)
            Lighting.Ambient = Color3.fromRGB(180, 70, 50)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 35
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.55
            clouds.Density = 0.6
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.45
            atmosphere.Color = Color3.fromRGB(255, 90, 40)
            atmosphere.Glare = 1.2
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V5 - Supermoon Midnight", function()
            fn4()
            Lighting.ClockTime = 0.2
            Lighting.Brightness = 0.6
            Lighting.OutdoorAmbient = Color3.fromRGB(30, 45, 75)
            Lighting.Ambient = Color3.fromRGB(50, 70, 110)
            local sky = Instance.new("Sky")
            sky.MoonAngularSize = 45
            sky.StarCount = 5000
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.4
            clouds.Density = 0.5
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.3
            atmosphere.Color = Color3.fromRGB(60, 90, 150)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V5 - Radiant Anime Daybreak", function()
            fn4()
            Lighting.ClockTime = 7.5
            Lighting.Brightness = 2.8
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 170, 210)
            Lighting.Ambient = Color3.fromRGB(190, 220, 240)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 28
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.65
            clouds.Density = 0.75
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.28
            atmosphere.Color = Color3.fromRGB(140, 210, 255)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V5 - Pre-Thunderstorm Green Squall", function()
            fn4()
            Lighting.ClockTime = 14.5
            Lighting.Brightness = 0.9
            Lighting.OutdoorAmbient = Color3.fromRGB(45, 60, 50)
            Lighting.Ambient = Color3.fromRGB(60, 80, 65)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = false
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.92
            clouds.Density = 0.95
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.7
            atmosphere.Color = Color3.fromRGB(70, 100, 85)
            atmosphere.Haze = 6
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V5 - Sahara Gold Dust", function()
            fn4()
            Lighting.ClockTime = 16
            Lighting.Brightness = 2
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 110, 60)
            Lighting.Ambient = Color3.fromRGB(180, 140, 70)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 30
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.5
            clouds.Density = 0.4
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.6
            atmosphere.Color = Color3.fromRGB(240, 180, 90)
            atmosphere.Haze = 7
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V5 - Deep Violet Twilight", function()
            fn4()
            Lighting.ClockTime = 19.2
            Lighting.Brightness = 1.1
            Lighting.OutdoorAmbient = Color3.fromRGB(70, 40, 80)
            Lighting.Ambient = Color3.fromRGB(110, 60, 120)
            local sky = Instance.new("Sky")
            sky.StarCount = 2000
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.45
            clouds.Density = 0.5
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(190, 80, 180)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V5 - Polar Ice Dawn", function()
            fn4()
            Lighting.ClockTime = 5.8
            Lighting.Brightness = 1.7
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 160, 190)
            Lighting.Ambient = Color3.fromRGB(170, 200, 230)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 18
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.7
            clouds.Density = 0.6
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.5
            atmosphere.Color = Color3.fromRGB(180, 220, 255)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        instance3 = "V5 - High-Altitude Flight Stratus"
        createToggle(instance3, function()
            fn4()
            Lighting.ClockTime = 13.5
            Lighting.Brightness = 3.2
            Lighting.OutdoorAmbient = Color3.fromRGB(160, 190, 230)
            Lighting.Ambient = Color3.fromRGB(220, 235, 255)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 24
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.88
            clouds.Density = 0.85
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.18
            atmosphere.Color = Color3.fromRGB(120, 180, 255)
            atmosphere.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v6: Advanced Volumetric Cloud Cover & Formations")
        createToggle = fn2
        createToggle("V6 - Cumulonimbus Thunderheads", function()
            fn4()
            Lighting.ClockTime = 15.5
            Lighting.Brightness = 2
            Lighting.OutdoorAmbient = Color3.fromRGB(110, 120, 135)
            Lighting.Ambient = Color3.fromRGB(150, 160, 175)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 24
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.72
            clouds.Density = 0.98
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.35
            atmosphere.Color = Color3.fromRGB(160, 190, 225)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Thin Wispy Cirrus Strands", function()
            fn4()
            Lighting.ClockTime = 13.5
            Lighting.Brightness = 2.7
            Lighting.OutdoorAmbient = Color3.fromRGB(150, 170, 190)
            Lighting.Ambient = Color3.fromRGB(190, 210, 230)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 21
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.35
            clouds.Density = 0.08
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.2
            atmosphere.Color = Color3.fromRGB(140, 190, 250)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Golden Edge Sunset Clouds", function()
            fn4()
            Lighting.ClockTime = 18.3
            Lighting.Brightness = 2.4
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 80, 70)
            Lighting.Ambient = Color3.fromRGB(210, 110, 60)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 32
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.62
            clouds.Density = 0.75
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.42
            atmosphere.Color = Color3.fromRGB(255, 120, 50)
            atmosphere.Glare = 1.1
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Midnight Moonlight Clouds", function()
            fn4()
            Lighting.ClockTime = 0.5
            Lighting.Brightness = 0.5
            Lighting.OutdoorAmbient = Color3.fromRGB(20, 35, 60)
            Lighting.Ambient = Color3.fromRGB(35, 55, 90)
            local sky = Instance.new("Sky")
            sky.StarCount = 4000
            sky.MoonAngularSize = 28
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.52
            clouds.Density = 0.65
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.25
            atmosphere.Color = Color3.fromRGB(40, 70, 120)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Blanket Sea of Clouds", function()
            fn4()
            Lighting.ClockTime = 12.5
            Lighting.Brightness = 1.4
            Lighting.OutdoorAmbient = Color3.fromRGB(100, 110, 120)
            Lighting.Ambient = Color3.fromRGB(130, 140, 150)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.88
            clouds.Density = 0.82
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.5
            atmosphere.Color = Color3.fromRGB(180, 190, 205)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Mackerel / Altocumulus Sky", function()
            fn4()
            Lighting.ClockTime = 16.5
            Lighting.Brightness = 2.1
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 120, 140)
            Lighting.Ambient = Color3.fromRGB(170, 150, 170)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 22
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.48
            clouds.Density = 0.85
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.32
            atmosphere.Color = Color3.fromRGB(200, 160, 210)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Soft Pastel Morning Puffs", function()
            fn4()
            Lighting.ClockTime = 6.6
            Lighting.Brightness = 1.9
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 110, 130)
            Lighting.Ambient = Color3.fromRGB(200, 150, 160)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 26
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.42
            clouds.Density = 0.35
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.38
            atmosphere.Color = Color3.fromRGB(255, 180, 160)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V6 - Deep Foggy Stratus Layer", function()
            fn4()
            Lighting.ClockTime = 8
            Lighting.Brightness = 1.3
            Lighting.OutdoorAmbient = Color3.fromRGB(120, 130, 140)
            Lighting.Ambient = Color3.fromRGB(150, 160, 170)
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.95
            clouds.Density = 0.6
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.68
            atmosphere.Color = Color3.fromRGB(190, 205, 220)
            atmosphere.Haze = 6.5
            atmosphere.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v7: Saturated & Dual-Tone Colorful Cloudscapes")
        createToggle = fn2
        createToggle("V7 - Cotton Candy Pink Clouds", function()
            fn4()
            Lighting.ClockTime = 18.1
            Lighting.Brightness = 2
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 80, 120)
            Lighting.Ambient = Color3.fromRGB(190, 120, 170)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 25
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.58
            clouds.Density = 0.65
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(255, 130, 180)
            atmosphere.Decay = Color3.fromRGB(80, 50, 120)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Electric Cyber Cyan Clouds", function()
            fn4()
            Lighting.ClockTime = 17.5
            Lighting.Brightness = 2.2
            Lighting.OutdoorAmbient = Color3.fromRGB(40, 120, 130)
            Lighting.Ambient = Color3.fromRGB(70, 180, 190)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 30
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.65
            clouds.Density = 0.75
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.45
            atmosphere.Color = Color3.fromRGB(0, 230, 255)
            atmosphere.Decay = Color3.fromRGB(10, 60, 90)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Molten Gold & Fire Clouds", function()
            fn4()
            Lighting.ClockTime = 18.4
            Lighting.Brightness = 2.5
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 70, 30)
            Lighting.Ambient = Color3.fromRGB(220, 110, 20)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 38
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.62
            clouds.Density = 0.85
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.5
            atmosphere.Color = Color3.fromRGB(255, 140, 0)
            atmosphere.Decay = Color3.fromRGB(120, 30, 10)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Emerald Aurora Clouds", function()
            fn4()
            Lighting.ClockTime = 0.1
            Lighting.Brightness = 0.6
            Lighting.OutdoorAmbient = Color3.fromRGB(20, 60, 45)
            Lighting.Ambient = Color3.fromRGB(35, 100, 75)
            local sky = Instance.new("Sky")
            sky.StarCount = 4500
            sky.MoonAngularSize = 25
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.52
            clouds.Density = 0.6
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.38
            atmosphere.Color = Color3.fromRGB(50, 245, 140)
            atmosphere.Decay = Color3.fromRGB(10, 40, 30)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Synthwave Purple Clouds", function()
            fn4()
            Lighting.ClockTime = 18.8
            Lighting.Brightness = 1.8
            Lighting.OutdoorAmbient = Color3.fromRGB(90, 40, 100)
            Lighting.Ambient = Color3.fromRGB(150, 60, 160)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 32
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.55
            clouds.Density = 0.7
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.42
            atmosphere.Color = Color3.fromRGB(180, 70, 240)
            atmosphere.Decay = Color3.fromRGB(60, 15, 80)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Indigo Night Clouds", function()
            fn4()
            Lighting.ClockTime = 20.5
            Lighting.Brightness = 0.8
            Lighting.OutdoorAmbient = Color3.fromRGB(30, 35, 75)
            Lighting.Ambient = Color3.fromRGB(50, 60, 120)
            local sky = Instance.new("Sky")
            sky.StarCount = 3500
            sky.MoonAngularSize = 22
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.48
            clouds.Density = 0.55
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.32
            atmosphere.Color = Color3.fromRGB(80, 100, 220)
            atmosphere.Decay = Color3.fromRGB(15, 20, 60)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Coral Peach Clouds", function()
            fn4()
            Lighting.ClockTime = 6.4
            Lighting.Brightness = 2.1
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 90, 90)
            Lighting.Ambient = Color3.fromRGB(210, 130, 120)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 28
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.5
            clouds.Density = 0.5
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.36
            atmosphere.Color = Color3.fromRGB(255, 140, 120)
            atmosphere.Decay = Color3.fromRGB(110, 50, 60)
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V7 - Solar Flare Yellow Clouds", function()
            fn4()
            Lighting.ClockTime = 16.8
            Lighting.Brightness = 3
            Lighting.OutdoorAmbient = Color3.fromRGB(150, 130, 50)
            Lighting.Ambient = Color3.fromRGB(230, 190, 60)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 34
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local clouds = Instance.new("Clouds")
            clouds.Cover = 0.6
            clouds.Density = 0.8
            clouds.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(255, 215, 0)
            atmosphere.Decay = Color3.fromRGB(130, 90, 20)
            atmosphere.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "v8: Vibrant Morning Sky Canvases & Clear Ground")
        createToggle = fn2
        createToggle("V8 - Neon Pink Morning Sky", function()
            fn4()
            Lighting.ClockTime = 6.8
            Lighting.Brightness = 2.2
            Lighting.OutdoorAmbient = Color3.fromRGB(150, 140, 150)
            Lighting.Ambient = Color3.fromRGB(180, 170, 180)
            local sky = Instance.new("Sky")
            sky.SkyboxBk = "rbxassetid://271042516"
            sky.SkyboxDn = "rbxassetid://271041206"
            sky.SkyboxFt = "rbxassetid://271042556"
            sky.SkyboxLf = "rbxassetid://271041741"
            sky.SkyboxRt = "rbxassetid://271042467"
            sky.SkyboxUp = "rbxassetid://271042321"
            sky.SunAngularSize = 25
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.12
            atmosphere.Color = Color3.fromRGB(255, 105, 180)
            atmosphere.Decay = Color3.fromRGB(180, 50, 120)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Electric Cyan Morning Sky", function()
            fn4()
            Lighting.ClockTime = 7
            Lighting.Brightness = 2.5
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 160, 170)
            Lighting.Ambient = Color3.fromRGB(170, 190, 200)
            local sky = Instance.new("Sky")
            sky.SkyboxBk = "rbxassetid://159454299"
            sky.SkyboxDn = "rbxassetid://159454296"
            sky.SkyboxFt = "rbxassetid://159454293"
            sky.SkyboxLf = "rbxassetid://159454298"
            sky.SkyboxRt = "rbxassetid://159454300"
            sky.SkyboxUp = "rbxassetid://159454288"
            sky.SunAngularSize = 22
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.1
            atmosphere.Color = Color3.fromRGB(0, 220, 255)
            atmosphere.Decay = Color3.fromRGB(20, 100, 150)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Sunset Purple Morning Sky", function()
            fn4()
            Lighting.ClockTime = 6.2
            Lighting.Brightness = 2
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 130, 150)
            Lighting.Ambient = Color3.fromRGB(160, 150, 170)
            local sky = Instance.new("Sky")
            sky.SkyboxBk = "rbxassetid://271042516"
            sky.SkyboxDn = "rbxassetid://271041206"
            sky.SkyboxFt = "rbxassetid://271042556"
            sky.SkyboxLf = "rbxassetid://271041741"
            sky.SkyboxRt = "rbxassetid://271042467"
            sky.SkyboxUp = "rbxassetid://271042321"
            sky.SunAngularSize = 30
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.15
            atmosphere.Color = Color3.fromRGB(180, 80, 240)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Cosmic Violet Dawn Sky", function()
            fn4()
            Lighting.ClockTime = 5.8
            Lighting.Brightness = 1.8
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 120, 150)
            Lighting.Ambient = Color3.fromRGB(150, 140, 170)
            local sky = Instance.new("Sky")
            sky.StarCount = 1500
            sky.SunAngularSize = 24
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.14
            atmosphere.Color = Color3.fromRGB(138, 43, 226)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Apricot Peach Sunrise Sky", function()
            fn4()
            Lighting.ClockTime = 6.5
            Lighting.Brightness = 2.4
            Lighting.OutdoorAmbient = Color3.fromRGB(160, 145, 135)
            Lighting.Ambient = Color3.fromRGB(190, 170, 155)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 32
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.12
            atmosphere.Color = Color3.fromRGB(255, 160, 100)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Emerald Green Dawn Sky", function()
            fn4()
            Lighting.ClockTime = 6.4
            Lighting.Brightness = 2.1
            Lighting.OutdoorAmbient = Color3.fromRGB(130, 150, 140)
            Lighting.Ambient = Color3.fromRGB(150, 180, 160)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 26
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.13
            atmosphere.Color = Color3.fromRGB(40, 230, 140)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Solar Gold Morning Sky", function()
            fn4()
            Lighting.ClockTime = 7.2
            Lighting.Brightness = 2.8
            Lighting.OutdoorAmbient = Color3.fromRGB(160, 155, 130)
            Lighting.Ambient = Color3.fromRGB(190, 180, 140)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 35
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.11
            atmosphere.Color = Color3.fromRGB(255, 215, 0)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        createToggle = fn2
        createToggle("V8 - Royal Sapphire Blue Morning Sky", function()
            fn4()
            Lighting.ClockTime = 7.5
            Lighting.Brightness = 2.6
            Lighting.OutdoorAmbient = Color3.fromRGB(140, 150, 170)
            Lighting.Ambient = Color3.fromRGB(160, 180, 210)
            local sky = Instance.new("Sky")
            sky.SunAngularSize = 22
            sky.CelestialBodiesShown = true
            sky.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.08
            atmosphere.Color = Color3.fromRGB(30, 100, 255)
            atmosphere.Haze = 0
            atmosphere.Parent = Lighting
            fn3()
        end)
        instance3 = tab
        createToggle = tab.CreateSection
        createToggle(instance3, "V9: Cloudy Weather Collection")
        createToggle = fn2
        createToggle("V9 - Crimson Overcast", function()
            fn4()
            Lighting.ClockTime = 17.85
            Lighting.Brightness = 3.8
            Lighting.Ambient = Color3.fromRGB(45, 20, 25)
            Lighting.OutdoorAmbient = Color3.fromRGB(105, 55, 60)
            Lighting.ColorShift_Top = Color3.fromRGB(180, 45, 35)
            Lighting.ExposureCompensation = 0.35
            Lighting.EnvironmentDiffuseScale = 0.5
            Lighting.EnvironmentSpecularScale = 0.7
            Lighting.FogColor = Color3.fromRGB(125, 65, 75)
            Lighting.FogStart = 100
            Lighting.FogEnd = 2200
            Lighting.GeographicLatitude = 18
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.StarCount = 300
            sky.SunAngularSize = 2
            sky.MoonAngularSize = 1.5
            sky.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.03
            colorCorrectionEffect.Contrast = 0.22
            colorCorrectionEffect.Saturation = -0.15
            colorCorrectionEffect.TintColor = Color3.fromRGB(255, 185, 175)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.45
            bloomEffect.Size = 48
            bloomEffect.Threshold = 1.5
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.42
            atmosphere.Color = Color3.fromRGB(180, 115, 120)
            atmosphere.Decay = Color3.fromRGB(65, 25, 35)
            atmosphere.Haze = 3
            atmosphere.Glare = 0.15
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Arctic Overcast", function()
            fn4()
            Lighting.ClockTime = 14.5
            Lighting.Brightness = 3.2
            Lighting.Ambient = Color3.fromRGB(55, 65, 85)
            Lighting.OutdoorAmbient = Color3.fromRGB(115, 135, 155)
            Lighting.ColorShift_Top = Color3.fromRGB(130, 175, 210)
            Lighting.ExposureCompensation = 0.2
            Lighting.EnvironmentDiffuseScale = 0.65
            Lighting.EnvironmentSpecularScale = 0.8
            Lighting.FogColor = Color3.fromRGB(165, 205, 225)
            Lighting.FogStart = 50
            Lighting.FogEnd = 1800
            Lighting.GeographicLatitude = 30
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = 0.02
            colorCorrectionEffect.Contrast = 0.12
            colorCorrectionEffect.Saturation = -0.25
            colorCorrectionEffect.TintColor = Color3.fromRGB(205, 230, 255)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.3
            bloomEffect.Size = 65
            bloomEffect.Threshold = 1.8
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.48
            atmosphere.Color = Color3.fromRGB(175, 205, 225)
            atmosphere.Decay = Color3.fromRGB(55, 75, 105)
            atmosphere.Haze = 2.5
            atmosphere.Glare = 0
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Violet Dusk", function()
            fn4()
            Lighting.ClockTime = 18.7
            Lighting.Brightness = 2.6
            Lighting.Ambient = Color3.fromRGB(35, 25, 65)
            Lighting.OutdoorAmbient = Color3.fromRGB(85, 65, 120)
            Lighting.ColorShift_Top = Color3.fromRGB(110, 65, 175)
            Lighting.ExposureCompensation = 0.25
            Lighting.EnvironmentDiffuseScale = 0.45
            Lighting.EnvironmentSpecularScale = 0.85
            Lighting.FogColor = Color3.fromRGB(105, 80, 155)
            Lighting.FogStart = 0
            Lighting.FogEnd = 2500
            Lighting.GeographicLatitude = 15
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.02
            colorCorrectionEffect.Contrast = 0.2
            colorCorrectionEffect.Saturation = 0.05
            colorCorrectionEffect.TintColor = Color3.fromRGB(205, 175, 255)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.55
            bloomEffect.Size = 70
            bloomEffect.Threshold = 1.5
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.4
            atmosphere.Color = Color3.fromRGB(155, 125, 200)
            atmosphere.Decay = Color3.fromRGB(45, 30, 85)
            atmosphere.Haze = 3.5
            atmosphere.Glare = 0.1
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Midnight Storm", function()
            fn4()
            Lighting.ClockTime = 0.35
            Lighting.Brightness = 1.2
            Lighting.Ambient = Color3.fromRGB(10, 15, 30)
            Lighting.OutdoorAmbient = Color3.fromRGB(30, 40, 65)
            Lighting.ColorShift_Top = Color3.fromRGB(25, 40, 75)
            Lighting.ExposureCompensation = -0.35
            Lighting.EnvironmentDiffuseScale = 0.3
            Lighting.EnvironmentSpecularScale = 0.5
            Lighting.FogColor = Color3.fromRGB(35, 50, 80)
            Lighting.FogStart = 0
            Lighting.FogEnd = 1100
            Lighting.GeographicLatitude = 25
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.08
            colorCorrectionEffect.Contrast = 0.3
            colorCorrectionEffect.Saturation = -0.3
            colorCorrectionEffect.TintColor = Color3.fromRGB(155, 175, 220)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.25
            bloomEffect.Size = 55
            bloomEffect.Threshold = 1.5
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.55
            atmosphere.Color = Color3.fromRGB(90, 110, 145)
            atmosphere.Decay = Color3.fromRGB(15, 20, 40)
            atmosphere.Haze = 4
            atmosphere.Glare = 0
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Golden Cloudbreak", function()
            fn4()
            Lighting.ClockTime = 16.8
            Lighting.Brightness = 4.5
            Lighting.Ambient = Color3.fromRGB(85, 60, 40)
            Lighting.OutdoorAmbient = Color3.fromRGB(155, 120, 85)
            Lighting.ColorShift_Top = Color3.fromRGB(255, 175, 75)
            Lighting.ExposureCompensation = 0.45
            Lighting.EnvironmentDiffuseScale = 0.75
            Lighting.EnvironmentSpecularScale = 1
            Lighting.FogColor = Color3.fromRGB(230, 170, 115)
            Lighting.FogStart = 150
            Lighting.FogEnd = 3000
            Lighting.GeographicLatitude = 20
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = 0.04
            colorCorrectionEffect.Contrast = 0.18
            colorCorrectionEffect.Saturation = 0.2
            colorCorrectionEffect.TintColor = Color3.fromRGB(255, 215, 175)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.8
            bloomEffect.Size = 80
            bloomEffect.Threshold = 1.7
            bloomEffect.Parent = Lighting
            local sunRaysEffect = Instance.new("SunRaysEffect")
            sunRaysEffect.Intensity = 0.035
            sunRaysEffect.Spread = 0.35
            sunRaysEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.35
            atmosphere.Color = Color3.fromRGB(235, 180, 130)
            atmosphere.Decay = Color3.fromRGB(100, 55, 30)
            atmosphere.Haze = 2.8
            atmosphere.Glare = 0.3
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Silver Moonlight", function()
            fn4()
            Lighting.ClockTime = 1.1
            Lighting.Brightness = 1.8
            Lighting.Ambient = Color3.fromRGB(35, 40, 60)
            Lighting.OutdoorAmbient = Color3.fromRGB(75, 85, 115)
            Lighting.ColorShift_Top = Color3.fromRGB(90, 115, 165)
            Lighting.ExposureCompensation = -0.1
            Lighting.EnvironmentDiffuseScale = 0.4
            Lighting.EnvironmentSpecularScale = 0.9
            Lighting.FogColor = Color3.fromRGB(85, 105, 145)
            Lighting.FogStart = 0
            Lighting.FogEnd = 2200
            Lighting.GeographicLatitude = 35
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.StarCount = 5000
            sky.MoonAngularSize = 11
            sky.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.04
            colorCorrectionEffect.Contrast = 0.16
            colorCorrectionEffect.Saturation = -0.2
            colorCorrectionEffect.TintColor = Color3.fromRGB(185, 205, 255)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.4
            bloomEffect.Size = 60
            bloomEffect.Threshold = 1.5
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.42
            atmosphere.Color = Color3.fromRGB(155, 175, 220)
            atmosphere.Decay = Color3.fromRGB(35, 45, 80)
            atmosphere.Haze = 2
            atmosphere.Glare = 0
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Emerald Overcast", function()
            fn4()
            Lighting.ClockTime = 15.5
            Lighting.Brightness = 3
            Lighting.Ambient = Color3.fromRGB(25, 55, 40)
            Lighting.OutdoorAmbient = Color3.fromRGB(75, 115, 85)
            Lighting.ColorShift_Top = Color3.fromRGB(80, 155, 105)
            Lighting.ExposureCompensation = 0.15
            Lighting.EnvironmentDiffuseScale = 0.55
            Lighting.EnvironmentSpecularScale = 0.65
            Lighting.FogColor = Color3.fromRGB(105, 155, 120)
            Lighting.FogStart = 50
            Lighting.FogEnd = 1700
            Lighting.GeographicLatitude = 25
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.02
            colorCorrectionEffect.Contrast = 0.2
            colorCorrectionEffect.Saturation = -0.25
            colorCorrectionEffect.TintColor = Color3.fromRGB(185, 225, 190)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.3
            bloomEffect.Size = 65
            bloomEffect.Threshold = 1.8
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.5
            atmosphere.Color = Color3.fromRGB(145, 190, 155)
            atmosphere.Decay = Color3.fromRGB(30, 65, 45)
            atmosphere.Haze = 3.5
            atmosphere.Glare = 0.05
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Ashen Skies", function()
            fn4()
            Lighting.ClockTime = 13.5
            Lighting.Brightness = 2.2
            Lighting.Ambient = Color3.fromRGB(35, 35, 40)
            Lighting.OutdoorAmbient = Color3.fromRGB(90, 90, 95)
            Lighting.ColorShift_Top = Color3.fromRGB(105, 105, 115)
            Lighting.ExposureCompensation = -0.2
            Lighting.EnvironmentDiffuseScale = 0.35
            Lighting.EnvironmentSpecularScale = 0.4
            Lighting.FogColor = Color3.fromRGB(115, 115, 125)
            Lighting.FogStart = 0
            Lighting.FogEnd = 950
            Lighting.GeographicLatitude = 20
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.06
            colorCorrectionEffect.Contrast = 0.28
            colorCorrectionEffect.Saturation = -0.65
            colorCorrectionEffect.TintColor = Color3.fromRGB(205, 205, 215)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.2
            bloomEffect.Size = 45
            bloomEffect.Threshold = 2
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.6
            atmosphere.Color = Color3.fromRGB(155, 155, 165)
            atmosphere.Decay = Color3.fromRGB(35, 35, 45)
            atmosphere.Haze = 4.5
            atmosphere.Glare = 0
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Rose Horizon", function()
            fn4()
            Lighting.ClockTime = 18.1
            Lighting.Brightness = 3.5
            Lighting.Ambient = Color3.fromRGB(70, 35, 55)
            Lighting.OutdoorAmbient = Color3.fromRGB(145, 85, 110)
            Lighting.ColorShift_Top = Color3.fromRGB(255, 125, 165)
            Lighting.ExposureCompensation = 0.3
            Lighting.EnvironmentDiffuseScale = 0.65
            Lighting.EnvironmentSpecularScale = 0.8
            Lighting.FogColor = Color3.fromRGB(220, 130, 170)
            Lighting.FogStart = 100
            Lighting.FogEnd = 2400
            Lighting.GeographicLatitude = 12
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = 0.02
            colorCorrectionEffect.Contrast = 0.17
            colorCorrectionEffect.Saturation = 0.15
            colorCorrectionEffect.TintColor = Color3.fromRGB(255, 190, 210)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.65
            bloomEffect.Size = 75
            bloomEffect.Threshold = 1.6
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.38
            atmosphere.Color = Color3.fromRGB(230, 155, 185)
            atmosphere.Decay = Color3.fromRGB(85, 35, 65)
            atmosphere.Haze = 3.2
            atmosphere.Glare = 0.2
            atmosphere.Parent = Lighting
        end)
        createToggle = fn2
        createToggle("V9 - Deep Indigo Storm", function()
            fn4()
            Lighting.ClockTime = 20.4
            Lighting.Brightness = 1.4
            Lighting.Ambient = Color3.fromRGB(20, 15, 45)
            Lighting.OutdoorAmbient = Color3.fromRGB(50, 40, 90)
            Lighting.ColorShift_Top = Color3.fromRGB(65, 45, 135)
            Lighting.ExposureCompensation = -0.3
            Lighting.EnvironmentDiffuseScale = 0.3
            Lighting.EnvironmentSpecularScale = 0.75
            Lighting.FogColor = Color3.fromRGB(65, 55, 125)
            Lighting.FogStart = 0
            Lighting.FogEnd = 1300
            Lighting.GeographicLatitude = 28
            local sky = Instance.new("Sky")
            sky.CelestialBodiesShown = true
            sky.StarCount = 2500
            sky.MoonAngularSize = 8
            sky.Parent = Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            colorCorrectionEffect.Brightness = -0.08
            colorCorrectionEffect.Contrast = 0.3
            colorCorrectionEffect.Saturation = -0.3
            colorCorrectionEffect.TintColor = Color3.fromRGB(170, 155, 255)
            colorCorrectionEffect.Parent = Lighting
            local bloomEffect = Instance.new("BloomEffect")
            bloomEffect.Intensity = 0.5
            bloomEffect.Size = 65
            bloomEffect.Threshold = 1.5
            bloomEffect.Parent = Lighting
            local atmosphere = Instance.new("Atmosphere")
            atmosphere.Density = 0.52
            atmosphere.Color = Color3.fromRGB(115, 100, 180)
            atmosphere.Decay = Color3.fromRGB(25, 15, 65)
            atmosphere.Haze = 4
            atmosphere.Glare = 0
            atmosphere.Parent = Lighting
        end)
        createToggle = {}
        instance3 = pairs
        local v12, v15
        instance3, v12, v15 = instance3(tbl3)
        for k in instance3, v12, v15 do
            table.insert(createToggle, k)
        end
        instance3 = table
        instance3 = instance3.sort
        instance3(createToggle)
        instance3 = tab.CreateDropdown
        instance3 = instance3(tab, {
            Name = "Saved / Startup Shader",
            Options = createToggle,
            CurrentOption = {},
            MultipleOptions = false,
            Flag = "selectedShaderName",
            Callback = function(value)
                local isMatch = typeof(value) == "table" and value[1] or value
                if not isMatch or not tbl3[isMatch] then
                    return
                end
                v4 = isMatch
                v5 = tbl3[isMatch]
                fn5()
                fn6()
            end,
        })
        tab2 = instance3
        instance3 = tab.CreateDivider
        instance3(tab)
    end,
}
