elseif UniverseID == 10200395747 then
    -- === MÈO HUB PREMIUM FOR GROW A GARDEN 2 ===
    spawn(function()
        repeat task.wait() until game:IsLoaded()
        
        -- CÁC BIẾN CẤU HÌNH TRẠNG THÁI (GLOBAL SETTINGS)
        local _G = getgenv() and getgenv() or shared
        _G.SelectedSeed = "Common Seed"
        _G.MethodPlant = "Random In Garden"
        _G.AutoPlantSeed = false
        _G.AutoPlantAllSeed = false
        _G.AutoCollectFruits = false
        _G.AutoCollectDropped = false 
        _G.AutoStealFruits = false
        _G.AutoCollectSpecialSeeds = false 
        _G.AutoSellFruits = false
        _G.SellDelay = 2
        
        -- Biến cấu hình trang Setting & Giảm Lag
        _G.ReduceLag = false
        _G.RemoveOtherGarden = false
        _G.BlackWhiteScreen = false
        _G.CurrentFont = Enum.Font.GothamBold

        -- TÔNG MÀU CON MÈO NGÁO (Màu hồng phớt của mũi và lưỡi)
        local CatMuzzleColor = Color3.fromRGB(241, 160, 185) 

        -- LẤY THÔNG TIN ACCOUNT
        local Player = game:GetService("Players").LocalPlayer
        local AccountAge = Player.AccountAge

        -- KHỞI TẠO SCREEN GUI CHÍNH
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Parent = game:GetService("CoreGui")
        ScreenGui.ResetOnSpawn = false

        -- =========================================================
        -- TẠO GIAO DIỆN MENU CHÍNH (HIỆN THẲNG LUÔN KHÔNG CHỜ ĐỢI)
        -- =========================================================
        local MainFrame = Instance.new("Frame")
        local TopBar = Instance.new("Frame")
        local Title = Instance.new("TextLabel")
        local SubTitle = Instance.new("TextLabel") 
        local Sidebar = Instance.new("Frame")
        local PageContainer = Instance.new("Frame")
        local UICorner_Main = Instance.new("UICorner")

        MainFrame.Name = "MeoHub_MobileVIP"
        MainFrame.Parent = ScreenGui
        MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 22) 
        MainFrame.Position = UDim2.new(0.5, -250, 0.5, -160) 
        MainFrame.Size = UDim2.new(0, 520, 0, 330) 
        MainFrame.Active = true
        MainFrame.Draggable = true 
        MainFrame.Visible = true -- MỞ THẲNG LUÔN!
        UICorner_Main.CornerRadius = UDim.new(0, 10); UICorner_Main.Parent = MainFrame

        -- NÚT BẤM MÈO LÈ LƯỠI MOBILE (HIỆN SẴN LUÔN)
        local MobileToggleButton = Instance.new("ImageButton")
        MobileToggleButton.Name = "CatToggleBtn"
        MobileToggleButton.Parent = ScreenGui
        MobileToggleButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        MobileToggleButton.Position = UDim2.new(0.1, 0, 0.2, 0) 
        MobileToggleButton.Size = UDim2.new(0, 55, 0, 55) 
        MobileToggleButton.Image = "rbxassetid://c629a9ed" 
        MobileToggleButton.Active = true
        MobileToggleButton.Draggable = true 
        MobileToggleButton.Visible = true -- Hiện sẵn để bật/tắt menu
        local UICorner_Btn = Instance.new("UICorner", MobileToggleButton); UICorner_Btn.CornerRadius = UDim.new(1, 0)

        MobileToggleButton.MouseButton1Click:Connect(function()
            MainFrame.Visible = not MainFrame.Visible
        end)

        -- THANH TOPBAR PHÍA TRÊN - THƯƠNG HIỆU MÈO HUB XỊN MỊN
        TopBar.Parent = MainFrame
        TopBar.BackgroundColor3 = Color3.fromRGB(26, 26, 28)
        TopBar.Size = UDim2.new(1, 0, 0, 38)
        local UICorner_Bar = Instance.new("UICorner", TopBar); UICorner_Bar.CornerRadius = UDim.new(0, 10)
        
        Title.Parent = TopBar
        Title.BackgroundTransparency = 1
        Title.Position = UDim2.new(0, 12, 0, 2)
        Title.Size = UDim2.new(1, -50, 0, 20)
        Title.Font = _G.CurrentFont
        Title.Text = "Mèo Hub 🐱 | " .. Player.Name .. " [" .. tostring(AccountAge) .. " Days] | DC: Hg (o_0hglon)"
        Title.TextColor3 = CatMuzzleColor 
        Title.TextSize = 11
        Title.TextXAlignment = Enum.TextXAlignment.Left

        SubTitle.Parent = TopBar
        SubTitle.BackgroundTransparency = 1
        SubTitle.Position = UDim2.new(0, 12, 0, 18)
        SubTitle.Size = UDim2.new(1, -50, 0, 16)
        SubTitle.Font = Enum.Font.GothamItalic
        SubTitle.Text = "(có j khó khăn hay bất trắc đìu j thì nhớ bảo ai chớ tui chịu)"
        SubTitle.TextColor3 = Color3.fromRGB(150, 150, 155)
        SubTitle.TextSize = 9 
        SubTitle.TextXAlignment = Enum.TextXAlignment.Left

        local CloseBtn = Instance.new("TextButton", TopBar)
        CloseBtn.Size = UDim2.new(0, 30, 0, 30); CloseBtn.Position = UDim2.new(1, -35, 0.1, 0); CloseBtn.BackgroundTransparency = 1; CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.Text = "✕"; CloseBtn.TextColor3 = Color3.fromRGB(200, 50, 50); CloseBtn.TextSize = 14
        CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

        -- THANH SIDEBAR (BÊN TRÁI)
        Sidebar.Parent = MainFrame
        Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 17)
        Sidebar.Position = UDim2.new(0, 0, 0, 38)
        Sidebar.Size = UDim2.new(0, 125, 1, -38)
        local SBList = Instance.new("UIListLayout", Sidebar); SBList.Padding = UDim.new(0, 1)

        -- VÙNG CHỨA TRANG (BÊN PHẢI)
        PageContainer.Parent = MainFrame
        PageContainer.BackgroundTransparency = 1
        PageContainer.Position = UDim2.new(0, 130, 0, 45)
        PageContainer.Size = UDim2.new(1, -135, 1, -52)

        local allTabs, allPages = {}, {}
        local function CreatePage(name, icon, isDefault)
            local Btn = Instance.new("TextButton", Sidebar)
            Btn.Size = UDim2.new(1, 0, 0, 34); Btn.BackgroundTransparency = 1; Btn.Font = _G.CurrentFont; Btn.Text = " " .. icon .. " " .. name; Btn.TextSize = 10; Btn.TextXAlignment = Enum.TextXAlignment.Left
            
            local Indicator = Instance.new("Frame", Btn)
            Indicator.Size = UDim2.new(0, 3, 0, 16); Indicator.Position = UDim2.new(0, 2, 0.28, 0); Indicator.BackgroundColor3 = CatMuzzleColor; Indicator.Visible = isDefault
            Btn.TextColor3 = isDefault and CatMuzzleColor or Color3.fromRGB(140, 140, 145)

            local ScrollPage = Instance.new("ScrollingFrame", PageContainer)
            ScrollPage.Size = UDim2.new(1, 0, 1, 0); ScrollPage.BackgroundTransparency = 1; ScrollPage.Visible = isDefault; ScrollPage.CanvasSize = UDim2.new(0, 0, 0, 600); ScrollPage.ScrollBarThickness = 2
            local PageList = Instance.new("UIListLayout", ScrollPage); PageList.Padding = UDim.new(0, 6)

            table.insert(allTabs, {btn = Btn, ind = Indicator}); table.insert(allPages, ScrollPage)
            
            Btn.MouseButton1Click:Connect(function()
                for i, v in pairs(allPages) do v.Visible = (v == ScrollPage) end
                for i, v in pairs(allTabs) do 
                    v.btn.TextColor3 = (v.btn == Btn) and CatMuzzleColor or Color3.fromRGB(140, 140, 145)
                    v.ind.Visible = (v.btn == Btn)
                end
            end)
            return ScrollPage
        end

        local function CreateCollapsibleSection(parent, title)
            local Header = Instance.new("TextButton", parent)
            Header.Size = UDim2.new(1, -5, 0, 30); Header.BackgroundColor3 = Color3.fromRGB(26, 26, 28); Header.Font = _G.CurrentFont; Header.Text = "  " .. title; Header.TextColor3 = Color3.fromRGB(240, 240, 245); Header.TextSize = 11; Header.TextXAlignment = Enum.TextXAlignment.Left
            local Corner = Instance.new("UICorner", Header); Corner.CornerRadius = UDim.new(0, 4)
            local Arrow = Instance.new("TextLabel", Header)
            Arrow.Size = UDim2.new(0, 30, 1, 0); Arrow.Position = UDim2.new(1, -30, 0, 0); Arrow.BackgroundTransparency = 1; Arrow.Font = Enum.Font.GothamBold; Arrow.Text = "▼"; Arrow.TextColor3 = CatMuzzleColor; Arrow.TextSize = 11
            
            local ContentFrame = Instance.new("Frame", parent)
            ContentFrame.Size = UDim2.new(1, -5, 0, 0); ContentFrame.BackgroundTransparency = 1; ContentFrame.ClipsDescendants = true
            local ContentList = Instance.new("UIListLayout", ContentFrame); ContentList.Padding = UDim.new(0, 4)
            
            local expanded = true
            ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                if expanded then ContentFrame.Size = UDim2.new(1, -5, 0, ContentList.AbsoluteContentSize.Y) end
            end)
            Header.MouseButton1Click:Connect(function()
                expanded = not expanded
                Arrow.Text = expanded and "▼" or "▶"
                ContentFrame.Size = expanded and UDim2.new(1, -5, 0, ContentList.AbsoluteContentSize.Y) or UDim2.new(1, -5, 0, 0)
            end)
            return ContentFrame
        end

        local function AddToggle(parent, text, defaultState, callback)
            local F = Instance.new("Frame", parent); F.Size = UDim2.new(1, 0, 0, 32); F.BackgroundColor3 = Color3.fromRGB(24, 24, 26); Instance.new("UICorner", F).CornerRadius = UDim.new(0, 4)
            local L = Instance.new("TextLabel", F); L.Size = UDim2.new(0.7, 0, 1, 0); L.Position = UDim2.new(0, 10, 0, 0); L.BackgroundTransparency = 1; L.Font = Enum.Font.Gotham; L.Text = text; L.TextColor3 = Color3.fromRGB(210, 210, 215); L.TextSize = 11; L.TextXAlignment = Enum.TextXAlignment.Left
            local T = Instance.new("TextButton", F); T.Size = UDim2.new(0, 32, 0, 16); T.Position = UDim2.new(1, -42, 0.25, 0); T.BackgroundColor3 = defaultState and CatMuzzleColor or Color3.fromRGB(60, 60, 65); T.Text = ""; Instance.new("UICorner", T).CornerRadius = UDim.new(0, 8)
            local C = Instance.new("Frame", T); C.Size = UDim2.new(0, 12, 0, 12); C.Position = defaultState and UDim2.new(1, -14, 0, 2) or UDim2.new(0, 2, 0, 2); C.BackgroundColor3 = Color3.fromRGB(255, 255, 255); Instance.new("UICorner", C).CornerRadius = UDim.new(0, 6)
            
            local s = defaultState
            T.MouseButton1Click:Connect(function()
                s = not s
                T.BackgroundColor3 = s and CatMuzzleColor or Color3.fromRGB(60, 60, 65)
                C.Position = s and UDim2.new(1, -14, 0, 2) or UDim2.new(0, 2, 0, 2)
                callback(s)
            end)
        end

        local function AddDropdown(parent, text, options, callback)
            local F = Instance.new("Frame", parent); F.Size = UDim2.new(1, 0, 0, 32); F.BackgroundColor3 = Color3.fromRGB(24, 24, 26); Instance.new("UICorner", F).CornerRadius = UDim.new(0, 4)
            local L = Instance.new("TextLabel", F); L.Size = UDim2.new(0.5, 0, 1, 0); L.Position = UDim2.new(0, 10, 0, 0); L.BackgroundTransparency = 1; L.Font = Enum.Font.Gotham; L.Text = text; L.TextColor3 = Color3.fromRGB(210, 210, 215); L.TextSize = 11; L.TextXAlignment = Enum.TextXAlignment.Left
            local B = Instance.new("TextButton", F); B.Size = UDim2.new(0, 110, 0, 22); B.Position = UDim2.new(1, -120, 0.15, 0); B.BackgroundColor3 = Color3.fromRGB(34, 34, 38); B.Font = Enum.Font.Gotham; B.Text = options[1] .. " ▼"; B.TextColor3 = Color3.fromRGB(200, 200, 205); B.TextSize = 10; Instance.new("UICorner", B).CornerRadius = UDim.new(0, 4)
            local idx = 1
            B.MouseButton1Click:Connect(function()
                idx = idx + 1; if idx > #options then idx = 1 end
                B.Text = options[idx] .. " ▼"
                callback(options[idx])
            end)
        end

        -- CÁC TRANG CHỨC NĂNG CUSTOM ICON
        local HomeTab     = CreatePage("Home",    "[◈]",  true)
        local ForecastTab = CreatePage("Forecast", "‹⏰›", false)
        local GardenTab   = CreatePage("Garden",   "⟨☘⟩",  false)
        local ToolTab     = CreatePage("Tool",     "〔🛠〕", false)
        local PetTab      = CreatePage("Pet",      "⦅🐾⦆", false)
        local ShopTab     = CreatePage("Shop",     "【🛒】", false) 
        local HopTab      = CreatePage("Hop Find", "«🌐»", false)
        local SettingTab  = CreatePage("Setting",  "⚙—",   false) 

        -- --- TRANG HOME ---
        local WLbl = Instance.new("TextLabel", HomeTab); WLbl.Size = UDim2.new(1, 0, 0, 25); WLbl.BackgroundTransparency = 1; WLbl.Font = Enum.Font.GothamMedium; WLbl.Text = "⛅ Weather: Checking..."; WLbl.TextColor3 = Color3.fromRGB(255, 255, 255); WLbl.TextSize = 12; WLbl.TextXAlignment = Enum.TextXAlignment.Left
        local SLbl = Instance.new("TextLabel", HomeTab); SLbl.Size = UDim2.new(1, 0, 0, 25); SLbl.BackgroundTransparency = 1; SLbl.Font = Enum.Font.GothamMedium; SLbl.Text = "📦 Next Seed: Checking..."; SLbl.TextColor3 = CatMuzzleColor; SLbl.TextSize = 12; SLbl.TextXAlignment = Enum.TextXAlignment.Left

        -- --- TRANG FORECAST ---
        local SecFBCard = CreateCollapsibleSection(ForecastTab, "Live Weather & Seed Timer")
        local FC_Weather = Instance.new("TextLabel", SecFBCard); FC_Weather.Size = UDim2.new(1, 0, 0, 25); FC_Weather.BackgroundTransparency = 1; FC_Weather.Font = Enum.Font.GothamBold; FC_Weather.Text = "⛅ Current Weather: Scanning..."; FC_Weather.TextColor3 = Color3.fromRGB(255, 255, 255); FC_Weather.TextSize = 11; FC_Weather.TextXAlignment = Enum.TextXAlignment.Left
        local FC_WTime   = Instance.new("TextLabel", SecFBCard); FC_WTime.Size = UDim2.new(1, 0, 0, 25); FC_WTime.BackgroundTransparency = 1; FC_WTime.Font = Enum.Font.GothamMedium; FC_WTime.Text = "⏱️ Time Left for Weather: Dò tìm..."; FC_WTime.TextColor3 = Color3.fromRGB(150, 220, 255); FC_WTime.TextSize = 11; FC_WTime.TextXAlignment = Enum.TextXAlignment.Left
        local FC_Seed    = Instance.new("TextLabel", SecFBCard); FC_Seed.Size = UDim2.new(1, 0, 0, 25); FC_Seed.BackgroundTransparency = 1; FC_Seed.Font = Enum.Font.GothamBold; FC_Seed.Text = "📦 Spawn Next Seed: Scanning..."; FC_Seed.TextColor3 = CatMuzzleColor; FC_Seed.TextSize = 11; FC_Seed.TextXAlignment = Enum.TextXAlignment.Left
        local FC_STime   = Instance.new("TextLabel", SecFBCard); FC_STime.Size = UDim2.new(1, 0, 0, 25); FC_STime.BackgroundTransparency = 1; FC_STime.Font = Enum.Font.GothamMedium; FC_STime.Text = "⏱️ Time Left for Seed: Dò tìm..."; FC_STime.TextColor3 = Color3.fromRGB(255, 230, 150); FC_STime.TextSize = 11; FC_STime.TextXAlignment = Enum.TextXAlignment.Left

        -- --- TRANG GARDEN ---
        local SecPlant = CreateCollapsibleSection(GardenTab, "Plant")
        AddDropdown(SecPlant, "Select Seed Plant", {"Common Seed", "Gold Seed", "Rainbow Seed", "Blood Seed"}, function(v) _G.SelectedSeed = v end)
        AddDropdown(SecPlant, "Method Plant Seed", {"Random In Garden", "Line By Line"}, function(v) _G.MethodPlant = v end)
        AddToggle(SecPlant, "Auto Plant Seed", false, function(s) _G.AutoPlantSeed = s end)
        AddToggle(SecPlant, "Auto Plant All Seed", false, function(s) _G.AutoPlantAllSeed = s end)

        local SecCollect = CreateCollapsibleSection(GardenTab, "Collect Fruits")
        AddToggle(SecCollect, "Auto Collect Fruits", false, function(s) _G.AutoCollectFruits = s end)
        AddToggle(SecCollect, "Auto Collect When Dropped Seed", false, function(s) _G.AutoCollectDropped = s end)

        local SecSteal = CreateCollapsibleSection(GardenTab, "Steal Fruits")
        AddToggle(SecSteal, "Auto Steal Fruits", false, function(s) _G.AutoStealFruits = s end)

        local SecSpecial = CreateCollapsibleSection(GardenTab, "Collect Seed")
        AddToggle(SecSpecial, "Auto Collect Gold & Rainbow Seed [ Fast ]", false, function(s) _G.AutoCollectSpecialSeeds = s end)

        local SecSell = CreateCollapsibleSection(GardenTab, "Sell Fruits")
        AddToggle(SecSell, "Auto Sell Fruits", false, function(s) _G.AutoSellFruits = s end)

        -- --- TRANG SETTING ---
        local SecLag = CreateCollapsibleSection(SettingTab, "Optimization & Anti-Lag")
        AddToggle(SecLag, "Reduce Lag", false, function(s) _G.ReduceLag = s end)
        AddToggle(SecLag, "Remove Other Garden", false, function(s) _G.RemoveOtherGarden = s end)
        AddToggle(SecLag, "Black + White Screen", false, function(s) _G.BlackWhiteScreen = s end)


        -- =========================================================
        -- ĐOẠN CORE LOGIC CANH TÁC CHẠY NGẦM
        -- =========================================================

        -- DÒ THỜI TIẾT + COOLDOWN GIÂY
        task.spawn(function()
            while task.wait(1) do
                pcall(function()
                    local RS = game:GetService("ReplicatedStorage")
                    for _, v in pairs(RS:GetDescendants()) do
                        if string.find(string.lower(v.Name), "weather") and v:IsA("ValueBase") then 
                            WLbl.Text = "⛅ Weather: " .. tostring(v.Value)
                            FC_Weather.Text = "⛅ Current Weather: " .. tostring(v.Value)
                        end
                        if string.find(string.lower(v.Name), "seed") and v:IsA("ValueBase") then 
                            SLbl.Text = "📦 Next Seed: " .. tostring(v.Value)
                            FC_Seed.Text = "📦 Spawn Next Seed: " .. tostring(v.Value)
                        end
                        if (string.find(string.lower(v.Name), "time") or string.find(string.lower(v.Name), "timer") or string.find(string.lower(v.Name), "duration")) and v:IsA("ValueBase") then
                            if string.find(string.lower(v.Parent.Name), "weather") or string.find(string.lower(v.Name), "weather") then
                                FC_WTime.Text = "⏱️ Time Left for Weather: " .. tostring(v.Value) .. "s"
                            elseif string.find(string.lower(v.Parent.Name), "seed") or string.find(string.lower(v.Name), "seed") then
                                FC_STime.Text = "⏱️ Time Left for Seed: " .. tostring(v.Value) .. "s"
                            end
                        end
                    end
                end)
            end
        end)

        -- AUTO COLLECT HẠT VIP (GOLD & RAINBOW)
        task.spawn(function()
            while task.wait(0.01) do
                if _G.AutoCollectSpecialSeeds then
                    pcall(function()
                        local HRP = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                        if HRP then
                            for _, obj in pairs(game:Workspace():GetDescendants()) do
                                if (string.find(string.lower(obj.Name), "gold") or string.find(string.lower(obj.Name), "rainbow")) and string.find(string.lower(obj.Name), "seed") then
                                    local prompt = obj:FindFirstChildOfClass("ProximityPrompt") or obj.Parent:FindFirstChildOfClass("ProximityPrompt")
                                    if prompt then
                                        prompt.HoldDuration = 0
                                        local targetCFrame = obj:IsA("BasePart") and obj.CFrame or obj.Parent:GetModelCFrame()
                                        HRP.CFrame = targetCFrame * CFrame.new(0, 2, 0)
                                        task.wait(0.05)
                                        fireproximityprompt(prompt, 0)
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end)

        -- AUTO TRỒNG, THU HOẠCH, HÚT QUẢ RƠI
        task.spawn(function()
            while task.wait(0.2) do
                pcall(function()
                    local Plots = game:Workspace():FindFirstChild("Plots") or game:Workspace():FindFirstChild("Tycoons")
                    local HRP = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                    
                    if _G.AutoCollectDropped then
                        for _, item in pairs(game:Workspace():GetChildren()) do
                            if string.find(string.lower(item.Name), "seed") or string.find(string.lower(item.Name), "dropped") then
                                local prompt = item:FindFirstChildOfClass("ProximityPrompt")
                                if prompt then 
                                    prompt.HoldDuration = 0
                                    fireproximityprompt(prompt, 0) 
                                elseif item:IsA("BasePart") and HRP then
                                    item.CFrame = HRP.CFrame
                                end
                            end
                        end
                    end

                    if Plots then
                        for _, p in pairs(Plots:GetDescendants()) do
                            if p:IsA("ProximityPrompt") then
                                p.HoldDuration = 0
                                if _G.AutoCollectFruits and string.find(string.lower(p.ActionText), "harvest") then fireproximityprompt(p, 0) end
                                if (_G.AutoPlantSeed or _G.AutoPlantAllSeed) and string.find(string.lower(p.ActionText), "plant") then fireproximityprompt(p, 0) end
                                if _G.AutoStealFruits and string.find(string.lower(p.Parent.Name), "steal") then fireproximityprompt(p, 0) end
                            end
                        end
                    end
                end)
            end
        end)

        -- ANTI-LAG & HIỆU ỨNG MÀN HÌNH
        task.spawn(function()
            while task.wait(3) do
                pcall(function()
                    if _G.ReduceLag then
                        game:GetService("Lighting").GlobalShadows = false
                        for _, v in pairs(game:Workspace():GetDescendants()) do
                            if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end
                        end
                    end

                    local ColorCorrection = game:GetService("Lighting"):FindFirstChild("BWEffect")
                    if _G.BlackWhiteScreen then
                        if not ColorCorrection then
                            ColorCorrection = Instance.new("ColorCorrectionEffect", game:GetService("Lighting"))
                            ColorCorrection.Name = "BWEffect"
                        end
                        ColorCorrection.Saturation = -1
                    else
                        if ColorCorrection then ColorCorrection:Destroy() end
                    end
                end)
            end
        end)

    end)
end
