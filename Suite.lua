-- Antidox Speed Escape Suite v1.0
-- Полный аналог KitagawaHub, но с моими скриптами
-- Вставь этот код в исполнитель и запусти

local function loadAntidoxSuite()
    print("[Antidox] Загрузка Speed Escape Suite...")
    
    -- Основное меню
    local GuiService = game:GetService("GuiService")
    local Players = game:GetService("Players")
    local Player = Players.LocalPlayer
    local RunService = game:GetService("RunService")
    
    -- Создание главного GUI
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AntidoxSuite"
    screenGui.Parent = Player:WaitForChild("PlayerGui")
    
    -- Фоновое окно
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 400, 0, 500)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui
    
    -- Заголовок
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Text = "Antidox Speed Escape v1.0"
    title.TextColor3 = Color3.fromRGB(0, 255, 200)
    title.BackgroundTransparency = 1
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = mainFrame
    
    -- Кнопка закрытия
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 30, 0, 30)
    closeBtn.Position = UDim2.new(1, -35, 0, 5)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    closeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    closeBtn.Parent = mainFrame
    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)
    
    -- Список функций (табы)
    local tabs = {"Автофарм", "Админка", "Телепорт", "Прочее"}
    local currentTab = "Автофарм"
    
    -- Контейнер для кнопок
    local buttonContainer = Instance.new("Frame")
    buttonContainer.Size = UDim2.new(1, -20, 1, -80)
    buttonContainer.Position = UDim2.new(0, 10, 0, 50)
    buttonContainer.BackgroundTransparency = 1
    buttonContainer.Parent = mainFrame
    
    local function createButton(text, position, callback)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 180, 0, 35)
        btn.Position = UDim2.new(0, position, 0, 0)
        btn.Text = text
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Parent = buttonContainer
        btn.MouseButton1Click:Connect(callback)
        return btn
    end
    
    -- Переменные состояния
    local farming = false
    local farmConnection = nil
    
    -- Функция автофарма
    local function startFarm()
        if farming then return end
        farming = true
        
        farmConnection = RunService.Heartbeat:Connect(function()
            -- Эмуляция нажатия W (буст)
            local UserInputService = game:GetService("UserInputService")
            UserInputService:SetKeyDown(Enum.KeyCode.W)
            task.wait(0.02)
            UserInputService:SetKeyUp(Enum.KeyCode.W)
            
            -- Автосбор монет (если есть)
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name == "Coin" and obj:IsA("Part") then
                    local char = Player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        obj.CFrame = char.HumanoidRootPart.CFrame
                    end
                end
            end
        end)
    end
    
    local function stopFarm()
        if farmConnection then
            farmConnection:Disconnect()
            farmConnection = nil
        end
        farming = false
    end
    
    -- Создание кнопок для вкладки "Автофарм"
    local function buildAutoFarmTab()
        -- Очистка контейнера
        for _, child in ipairs(buttonContainer:GetChildren()) do
            child:Destroy()
        end
        
        createButton("▶ Старт фарм", 10, function()
            startFarm()
            print("[Antidox] Фарм запущен")
        end)
        
        createButton("⏹ Стоп фарм", 200, function()
            stopFarm()
            print("[Antidox] Фарм остановлен")
        end)
        
        createButton("💎 Собрать монеты", 10, function()
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name == "Coin" and obj:IsA("Part") then
                    local char = Player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        obj.CFrame = char.HumanoidRootPart.CFrame
                    end
                end
            end
            print("[Antidox] Монеты собраны")
        end)
        
        createButton("🎯 Разблокировать всё", 200, function()
            -- Пытаемся разблокировать уровни
            local success, result = pcall(function()
                local playerStats = Player:FindFirstChild("stats")
                if not playerStats then
                    playerStats = Instance.new("Folder", Player)
                    playerStats.Name = "stats"
                end
                local tracks = {"Forest","Desert","City","Snow","Volcano","Space","Hell"}
                for _, track in ipairs(tracks) do
                    local stat = Instance.new("BoolValue")
                    stat.Name = track .. "_unlocked"
                    stat.Value = true
                    stat.Parent = playerStats
                end
            end)
            if success then
                print("[Antidox] Все дорожки разблокированы")
            else
                print("[Antidox] Ошибка разблокировки")
            end
        end)
    end
    
    -- Вкладка "Админка"
    local function buildAdminTab()
        for _, child in ipairs(buttonContainer:GetChildren()) do
            child:Destroy()
        end
        
        createButton("👤 Телепорт к игроку", 10, function()
            local targetName = Player.Name -- можно добавить выбор
            for _, target in ipairs(Players:GetPlayers()) do
                if target.Name ~= Player.Name then
                    local char = Player.Character
                    local targetChar = target.Character
                    if char and targetChar and targetChar:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = targetChar.HumanoidRootPart.CFrame
                        print("[Antidox] Телепорт к " .. target.Name)
                        break
                    end
                end
            end
        end)
        
        createButton("💀 Убить игрока", 200, function()
            for _, target in ipairs(Players:GetPlayers()) do
                if target.Name ~= Player.Name then
                    local targetChar = target.Character
                    if targetChar and targetChar:FindFirstChild("Humanoid") then
                        targetChar.Humanoid.Health = 0
                        print("[Antidox] " .. target.Name .. " убит")
                        break
                    end
                end
            end
        end)
        
        createButton("⚡ Дать скорость 100", 10, function()
            local char = Player.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.WalkSpeed = 100
                print("[Antidox] Скорость установлена 100")
            end
        end)
        
        createButton("🔄 Сброс скорости", 200, function()
            local char = Player.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid.WalkSpeed = 16
                print("[Antidox] Скорость сброшена")
            end
        end)
    end
    
    -- Вкладка "Телепорт"
    local function buildTeleportTab()
        for _, child in ipairs(buttonContainer:GetChildren()) do
            child:Destroy()
        end
        
        createButton("📍 В спавн", 10, function()
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
                print("[Antidox] Телепорт в спавн")
            end
        end)
        
        createButton("⬆ Вверх 100", 200, function()
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local pos = char.HumanoidRootPart.Position
                char.HumanoidRootPart.CFrame = CFrame.new(pos.X, pos.Y + 100, pos.Z)
                print("[Antidox] Телепорт вверх")
            end
        end)
        
        createButton("⬇ Вниз 50", 10, function()
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local pos = char.HumanoidRootPart.Position
                char.HumanoidRootPart.CFrame = CFrame.new(pos.X, pos.Y - 50, pos.Z)
                print("[Antidox] Телепорт вниз")
            end
        end)
        
        createButton("🏷 Сохранить позицию", 200, function()
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                _G.SavePos = char.HumanoidRootPart.CFrame
                print("[Antidox] Позиция сохранена")
            end
        end)
        
        createButton("↩ Загрузить позицию", 10, function()
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") and _G.SavePos then
                char.HumanoidRootPart.CFrame = _G.SavePos
                print("[Antidox] Позиция загружена")
            end
        end)
    end
    
    -- Вкладка "Прочее"
    local function buildOtherTab()
        for _, child in ipairs(buttonContainer:GetChildren()) do
            child:Destroy()
        end
        
        createButton("📋 Инфо", 10, function()
            print("[Antidox] Speed Escape Suite v1.0")
            print("[Antidox] Автор: Antidox Team")
            print("[Antidox] Telegram: @antidox_promt")
        end)
        
        createButton("🔄 Перезагрузить", 200, function()
            screenGui:Destroy()
            task.wait(0.5)
            loadAntidoxSuite()
        end)
        
        createButton("⏏ Выйти", 10, function()
            screenGui:Destroy()
        end)
    end
    
    -- Переключение табов
    local function switchTab(tabName)
        currentTab = tabName
        if tabName == "Автофарм" then
            buildAutoFarmTab()
        elseif tabName == "Админка" then
            buildAdminTab()
        elseif tabName == "Телепорт" then
            buildTeleportTab()
        elseif tabName == "Прочее" then
            buildOtherTab()
        end
    end
    
    -- Табы-заголовки
    local tabBar = Instance.new("Frame")
    tabBar.Size = UDim2.new(1, 0, 0, 30)
    tabBar.Position = UDim2.new(0, 0, 0, 40)
    tabBar.BackgroundTransparency = 1
    tabBar.Parent = mainFrame
    
    for i, tabName in ipairs(tabs) do
        local tabBtn = Instance.new("TextButton")
        tabBtn.Size = UDim2.new(0, 80, 1, 0)
        tabBtn.Position = UDim2.new(0, (i-1)*80, 0, 0)
        tabBtn.Text = tabName
        tabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        tabBtn.BorderSizePixel = 0
        tabBtn.Parent = tabBar
        tabBtn.MouseButton1Click:Connect(function()
            switchTab(tabName)
        end)
    end
    
    -- Инициализация первой вкладки
    switchTab("Автофарм")
    
    print("[Antidox] Suite загружена! Используй меню для управления.")
end

-- Запуск
pcall(loadAntidoxSuite)
