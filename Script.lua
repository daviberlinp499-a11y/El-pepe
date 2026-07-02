-- ====================================================================
-- SCRIPT EXCLUSIVO: G-Finder X (Versão com Trava de Segurança)
-- Desenvolvido com as cores Google e Funções Avançadas de Fruit Hunter
-- ====================================================================

-- TRAVA DE SEGURANÇA: Só roda se o jogo atual for o Blox Fruits (Sea 1, 2 ou 3)
if game.PlaceId ~= 2753915549 and game.PlaceId ~= 4442272125 and game.PlaceId ~= 7401185315 then 
    return 
end

-- Ignora execuções duplicadas
if _G.GFinderCarregado then return end
_G.GFinderCarregado = true

if writefile then writefile("GFinder_AutoConnect.txt", "true") end

-- CONFIGURAÇÕES GLOBAIS
_G.AutoConect = true
_G.FindFruit = false
_G.FruitHop = false
_G.TemaAtual = 1 

local Player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local Temas = {
    [1] = {Nome = "Google Neon", Fundo = Color3.fromRGB(25, 25, 25), Borda = Color3.fromRGB(66, 133, 244), Detalhe = Color3.fromRGB(234, 67, 53)},
    [2] = {Nome = "Cyber Void", Fundo = Color3.fromRGB(15, 10, 25), Borda = Color3.fromRGB(0, 255, 150), Detalhe = Color3.fromRGB(100, 0, 255)},
    [3] = {Nome = "Nebula Dream", Fundo = Color3.fromRGB(20, 20, 30), Borda = Color3.fromRGB(255, 0, 127), Detalhe = Color3.fromRGB(255, 170, 0)}
}

-- INTERFACE VISUAL (GUI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GFinderX_Gui"
ScreenGui.Parent = game.CoreInterface or game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 280)
MainFrame.Position = UDim2.new(0.5, -175, 0.4, -140)
MainFrame.BackgroundColor3 = Temas[_G.TemaAtual].Fundo
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local UIBorder = Instance.new("UIStroke")
UIBorder.Thickness = 2
UIBorder.Color = Temas[_G.TemaAtual].Borda
UIBorder.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIBorder.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 200, 0, 30)
TitleLabel.Position = UDim2.new(0, 15, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "AUTO FIND BY GOOGLE"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

local IALabel = Instance.new("TextLabel")
IALabel.Size = UDim2.new(1, -30, 0, 25)
IALabel.Position = UDim2.new(0, 15, 0, 40)
IALabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
IALabel.Text = "[G-IA]: Sistema online. Pronto para caçar frutas!"
IALabel.TextColor3 = Color3.fromRGB(0, 255, 127)
IALabel.Font = Enum.Font.Gotham
IALabel.TextSize = 11
IALabel.Parent = MainFrame
local IACorner = Instance.new("UICorner")
IACorner.CornerRadius = UDim.new(0, 6)
IACorner.Parent = IALabel

local MinimizarBtn = Instance.new("TextButton")
MinimizarBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizarBtn.Position = UDim2.new(1, -40, 0, 10)
MinimizarBtn.BackgroundColor3 = Color3.fromRGB(234, 67, 53)
MinimizarBtn.Text = "-"
MinimizarBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizarBtn.Font = Enum.Font.GothamBold
MinimizarBtn.TextSize = 18
MinimizarBtn.Parent = MainFrame
local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizarBtn

local SoltoBtn = Instance.new("TextButton")
SoltoBtn.Name = "SoltoBtn"
SoltoBtn.Size = UDim2.new(0, 50, 0, 50)
SoltoBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
SoltoBtn.BackgroundColor3 = Color3.fromRGB(234, 67, 53)
SoltoBtn.Text = "G-X"
SoltoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SoltoBtn.Font = Enum.Font.GothamBold
SoltoBtn.TextSize = 16
SoltoBtn.Visible = false
SoltoBtn.Active = true
SoltoBtn.Draggable = true
SoltoBtn.Parent = ScreenGui
local SoltoCorner = Instance.new("UICorner")
SoltoCorner.CornerRadius = UDim.new(0, 25)
SoltoCorner.Parent = SoltoBtn

local ButtonContainer = Instance.new("Frame")
ButtonContainer.Size = UDim2.new(1, -30, 0, 140)
ButtonContainer.Position = UDim2.new(0, 15, 0, 75)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = MainFrame

local function criarBotaoOpcao(nome, pos, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 35)
    Btn.Position = pos
    Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Btn.Text = nome
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 13
    Btn.Parent = ButtonContainer
    
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 6)
    bCorner.Parent = Btn
    
    local bStroke = Instance.new("UIStroke")
    bStroke.Thickness = 1
    bStroke.Color = Color3.fromRGB(70, 70, 70)
    bStroke.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        Btn.Size = UDim2.new(0, Btn.Size.X.Offset - 10, 0, 30)
        task.wait(0.05)
        Btn.Size = UDim2.new(1, 0, 0, 35)
        callback(Btn, bStroke)
    end)
    return Btn
end

local BtnAutoConect = criarBotaoOpcao("AUTO CONECT: ATIVADO", UDim2.new(0, 0, 0, 0), function(btn, stroke)
    _G.AutoConect = not _G.AutoConect
    if _G.AutoConect then
        btn.Text = "AUTO CONECT: ATIVADO"
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        IALabel.Text = "[G-IA]: Auto-Connect ligado. Salvando preferências."
    else
        btn.Text = "AUTO CONECT: DESATIVADO"
        btn.TextColor3 = Color3.fromRGB(150, 150, 150)
        IALabel.Text = "[G-IA]: Auto-Connect desativado."
    end
end)

local BtnFindFruit = criarBotaoOpcao("FIND FRUIT: DESATIVADO", UDim2.new(0, 0, 0, 45), function(btn, stroke)
    _G.FindFruit = not _G.FindFruit
    if _G.FindFruit then
        btn.Text = "FIND FRUIT: ATIVADO"
        btn.TextColor3 = Color3.fromRGB(0, 255, 127)
        stroke.Color = Color3.fromRGB(0, 255, 127)
        IALabel.Text = "[G-IA]: Escaneando mapa em busca de frutas escondidas..."
    else
        btn.Text = "FIND FRUIT: DESATIVADO"
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        stroke.Color = Color3.fromRGB(70, 70, 70)
        IALabel.Text = "[G-IA]: Busca por frutas pausada."
    end
end)

local BtnFruitHop = criarBotaoOpcao("FRUIT HOP: DESATIVADO", UDim2.new(0, 0, 0, 90), function(btn, stroke)
    _G.FruitHop = not _G.FruitHop
    if _G.FruitHop then
        btn.Text = "FRUIT HOP: ATIVADO"
        btn.TextColor3 = Color3.fromRGB(255, 170, 0)
        stroke.Color = Color3.fromRGB(255, 170, 0)
        IALabel.Text = "[G-IA]: Iniciando caça interestadual de servidores."
    else
        btn.Text = "FRUIT HOP: DESATIVADO"
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        stroke.Color = Color3.fromRGB(70, 70, 70)
        IALabel.Text = "[G-IA]: Troca automática cancelada."
    end
end)

local MudarTemaBtn = Instance.new("TextButton")
MudarTemaBtn.Size = UDim2.new(1, -30, 0, 30)
MudarTemaBtn.Position = UDim2.new(0, 15, 0, 235)
MudarTemaBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
MudarTemaBtn.Text = "MUDAR TEMA: Google Neon"
MudarTemaBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MudarTemaBtn.Font = Enum.Font.GothamBold
MudarTemaBtn.TextSize = 11
MudarTemaBtn.Parent = MainFrame
local ThemeCorner = Instance.new("UICorner")
ThemeCorner.CornerRadius = UDim.new(0, 6)
ThemeCorner.Parent = MudarTemaBtn

MudarTemaBtn.MouseButton1Click:Connect(function()
    _G.TemaAtual = _G.TemaAtual + 1
    if _G.TemaAtual > 3 then _G.TemaAtual = 1 end
    local novoTema = Temas[_G.TemaAtual]
    MudarTemaBtn.Text = "MUDAR TEMA: " .. novoTema.Nome
    TweenService:Create(MainFrame, TweenInfo.new(0.5), {BackgroundColor3 = novoTema.Fundo}):Play()
    TweenService:Create(UIBorder, TweenInfo.new(0.5), {Color = novoTema.Borda}):Play()
    IALabel.Text = "[G-IA]: Tema alterado para " .. novoTema.Nome
end)

MinimizarBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    SoltoBtn.Visible = true
    SoltoBtn.Position = UDim2.new(0, MainFrame.Position.X.Offset + 150, 0, MainFrame.Position.Y.Offset + 100)
end)

SoltoBtn.MouseButton1Click:Connect(function()
    SoltoBtn.Visible = false
    MainFrame.Visible = true
end)

-- LOGICA DO FRUIT HUNTER
local function moverDiscretamenteAte(alvoCFrame)
    local char = Player.Character or Player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not root then return end
    local distancia = (root.Position - alvoCFrame.Position).Magnitude
    local tempoVoo = distancia / 45
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.new(0,0,0)
    bv.Parent = root
    local tween = TweenService:Create(root, TweenInfo.new(tempoVoo, Enum.EasingStyle.Linear), {CFrame = alvoCFrame})
    tween:Play()
    tween.Completed:Wait()
    bv:Destroy()
end

spawn(function()
    task.wait(15)
    IALabel.Text = "[G-IA]: Mapa pronto. Iniciando varredura primária."
    while true do
        task.wait(2)
        if _G.FindFruit then
            local frutaEncontrada = nil
            for _, obj in pairs(workspace:GetChildren()) do
                if obj:IsA("Tool") and (obj.Name:find("Fruit") or obj.Name:find("Fruta")) then
                    frutaEncontrada = obj
                    break
                end
            end
            if frutaEncontrada and frutaEncontrada:FindFirstChild("Handle") then
                IALabel.Text = "[G-IA]: Fruta localizada! Voando discretamente..."
                moverDiscretamenteAte(frutaEncontrada.Handle.CFrame + Vector3.new(0, 2, 0))
                task.wait(0.5)
                Player.Character.Humanoid:EquipTool(frutaEncontrada)
                task.wait(0.5)
-- ====================================================================
-- SCRIPT EXCLUSIVO: G-Finder X (Versão com Trava de Segurança)
-- Desenvolvido com as cores Google e Funções Avançadas de Fruit Hunter
-- ====================================================================

-- TRAVA DE SEGURANÇA: Só roda se o jogo atual for o Blox Fruits (Sea 1, 2 ou 3)
if game.PlaceId ~= 2753915549 and game.PlaceId ~= 4442272125 and game.PlaceId ~= 7401185315 then 
    return 
end

-- Ignora execuções duplicadas
if _G.GFinderCarregado then return end
_G.GFinderCarregado = true

if writefile then writefile("GFinder_AutoConnect.txt", "true") end

-- CONFIGURAÇÕES GLOBAIS
_G.AutoConect = true
_G.FindFruit = false
_G.FruitHop = false
_G.TemaAtual = 1 

local Player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local Temas = {
    [1] = {Nome = "Google Neon", Fundo = Color3.fromRGB(25, 25, 25), Borda = Color3.fromRGB(66, 133, 244), Detalhe = Color3.fromRGB(234, 67, 53)},
    [2] = {Nome = "Cyber Void", Fundo = Color3.fromRGB(15, 10, 25), Borda = Color3.fromRGB(0, 255, 150), Detalhe = Color3.fromRGB(100, 0, 255)},
    [3] = {Nome = "Nebula Dream", Fundo = Color3.fromRGB(20, 20, 30), Borda = Color3.fromRGB(255, 0, 127), Detalhe = Color3.fromRGB(255, 170, 0)}
}

-- INTERFACE VISUAL (GUI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GFinderX_Gui"
ScreenGui.Parent = game.CoreInterface or game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 280)
MainFrame.Position = UDim2.new(0.5, -175, 0.4, -140)
MainFrame.BackgroundColor3 = Temas[_G.TemaAtual].Fundo
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

local UIBorder = Instance.new("UIStroke")
UIBorder.Thickness = 2
UIBorder.Color = Temas[_G.TemaAtual].Borda
UIBorder.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIBorder.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 200, 0, 30)
TitleLabel.Position = UDim2.new(0, 15, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "AUTO FIND BY GOOGLE"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

local IALabel = Instance.new("TextLabel")
IALabel.Size = UDim2.new(1, -30, 0, 25)
IALabel.Position = UDim2.new(0, 15, 0, 40)
IALabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
IALabel.Text = "[G-IA]: Sistema online. Pronto para caçar frutas!"
IALabel.TextColor3 = Color3.fromRGB(0, 255, 127)
IALabel.Font = Enum.Font.Gotham
IALabel.TextSize = 11
IALabel.Parent = MainFrame
local IACorner = Instance.new("UICorner")
IACorner.CornerRadius = UDim.new(0, 6)
IACorner.Parent = IALabel

local MinimizarBtn = Instance.new("TextButton")
MinimizarBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizarBtn.Position = UDim2.new(1, -40, 0, 10)
MinimizarBtn.BackgroundColor3 = Color3.fromRGB(234, 67, 53)
MinimizarBtn.Text = "-"
MinimizarBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizarBtn.Font = Enum.Font.GothamBold
MinimizarBtn.TextSize = 18
MinimizarBtn.Parent = MainFrame
local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizarBtn

local SoltoBtn = Instance.new("TextButton")
SoltoBtn.Name = "SoltoBtn"
SoltoBtn.Size = UDim2.new(0, 50, 0, 50)
SoltoBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
SoltoBtn.BackgroundColor3 = Color3.fromRGB(234, 67, 53)
SoltoBtn.Text = "G-X"
SoltoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SoltoBtn.Font = Enum.Font.GothamBold
SoltoBtn.TextSize = 16
SoltoBtn.Visible = false
SoltoBtn.Active = true
SoltoBtn.Draggable = true
SoltoBtn.Parent = ScreenGui
local SoltoCorner = Instance.new("UICorner")
SoltoCorner.CornerRadius = UDim.new(0, 25)
SoltoCorner.Parent = SoltoBtn

local ButtonContainer = Instance.new("Frame")
ButtonContainer.Size = UDim2.new(1, -30, 0, 140)
ButtonContainer.Position = UDim2.new(0, 15, 0, 75)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = MainFrame

local function criarBotaoOpcao(nome, pos, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 35)
    Btn.Position = pos
    Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Btn.Text = nome
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 13
    Btn.Parent = ButtonContainer
    
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 6)
    bCorner.Parent = Btn
    
    local bStroke = Instance.new("UIStroke")
    bStroke.Thickness = 1
    bStroke.Color = Color3.fromRGB(70, 70, 70)
    bStroke.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        Btn.Size = UDim2.new(0, Btn.Size.X.Offset - 10, 0, 30)
        task.wait(0.05)
        Btn.Size = UDim2.new(1, 0, 0, 35)
        callback(Btn, bStroke)
    end)
    return Btn
end

local BtnAutoConect = criarBotaoOpcao("AUTO CONECT: ATIVADO", UDim2.new(0, 0, 0, 0), function(btn, stroke)
    _G.AutoConect = not _G.AutoConect
    if _G.AutoConect then
        btn.Text = "AUTO CONECT: ATIVADO"
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        IALabel.Text = "[G-IA]: Auto-Connect ligado. Salvando preferências."
    else
        btn.Text = "AUTO CONECT: DESATIVADO"
        btn.TextColor3 = Color3.fromRGB(150, 150, 150)
        IALabel.Text = "[G-IA]: Auto-Connect desativado."
    end
end)

local BtnFindFruit = criarBotaoOpcao("FIND FRUIT: DESATIVADO", UDim2.new(0, 0, 0, 45), function(btn, stroke)
    _G.FindFruit = not _G.FindFruit
    if _G.FindFruit then
        btn.Text = "FIND FRUIT: ATIVADO"
        btn.TextColor3 = Color3.fromRGB(0, 255, 127)
        stroke.Color = Color3.fromRGB(0, 255, 127)
        IALabel.Text = "[G-IA]: Escaneando mapa em busca de frutas escondidas..."
    else
        btn.Text = "FIND FRUIT: DESATIVADO"
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        stroke.Color = Color3.fromRGB(70, 70, 70)
        IALabel.Text = "[G-IA]: Busca por frutas pausada."
    end
end)

local BtnFruitHop = criarBotaoOpcao("FRUIT HOP: DESATIVADO", UDim2.new(0, 0, 0, 90), function(btn, stroke)
    _G.FruitHop = not _G.FruitHop
    if _G.FruitHop then
        btn.Text = "FRUIT HOP: ATIVADO"
        btn.TextColor3 = Color3.fromRGB(255, 170, 0)
        stroke.Color = Color3.fromRGB(255, 170, 0)
        IALabel.Text = "[G-IA]: Iniciando caça interestadual de servidores."
    else
        btn.Text = "FRUIT HOP: DESATIVADO"
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        stroke.Color = Color3.fromRGB(70, 70, 70)
        IALabel.Text = "[G-IA]: Troca automática cancelada."
    end
end)

local MudarTemaBtn = Instance.new("TextButton")
MudarTemaBtn.Size = UDim2.new(1, -30, 0, 30)
MudarTemaBtn.Position = UDim2.new(0, 15, 0, 235)
MudarTemaBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
MudarTemaBtn.Text = "MUDAR TEMA: Google Neon"
MudarTemaBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MudarTemaBtn.Font = Enum.Font.GothamBold
MudarTemaBtn.TextSize = 11
MudarTemaBtn.Parent = MainFrame
local ThemeCorner = Instance.new("UICorner")
ThemeCorner.CornerRadius = UDim.new(0, 6)
ThemeCorner.Parent = MudarTemaBtn

MudarTemaBtn.MouseButton1Click:Connect(function()
    _G.TemaAtual = _G.TemaAtual + 1
    if _G.TemaAtual > 3 then _G.TemaAtual = 1 end
    local novoTema = Temas[_G.TemaAtual]
    MudarTemaBtn.Text = "MUDAR TEMA: " .. novoTema.Nome
    TweenService:Create(MainFrame, TweenInfo.new(0.5), {BackgroundColor3 = novoTema.Fundo}):Play()
    TweenService:Create(UIBorder, TweenInfo.new(0.5), {Color = novoTema.Borda}):Play()
    IALabel.Text = "[G-IA]: Tema alterado para " .. novoTema.Nome
end)

MinimizarBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    SoltoBtn.Visible = true
    SoltoBtn.Position = UDim2.new(0, MainFrame.Position.X.Offset + 150, 0, MainFrame.Position.Y.Offset + 100)
end)

SoltoBtn.MouseButton1Click:Connect(function()
    SoltoBtn.Visible = false
    MainFrame.Visible = true
end)

-- LOGICA DO FRUIT HUNTER
local function moverDiscretamenteAte(alvoCFrame)
    local char = Player.Character or Player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart", 5)
    if not root then return end
    local distancia = (root.Position - alvoCFrame.Position).Magnitude
    local tempoVoo = distancia / 45
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.new(0,0,0)
    bv.Parent = root
    local tween = TweenService:Create(root, TweenInfo.new(tempoVoo, Enum.EasingStyle.Linear), {CFrame = alvoCFrame})
    tween:Play()
    tween.Completed:Wait()
    bv:Destroy()
end

spawn(function()
    task.wait(15)
    IALabel.Text = "[G-IA]: Mapa pronto. Iniciando varredura primária."
    while true do
        task.wait(2)
        if _G.FindFruit then
            local frutaEncontrada = nil
            for _, obj in pairs(workspace:GetChildren()) do
                if obj:IsA("Tool") and (obj.Name:find("Fruit") or obj.Name:find("Fruta")) then
                    frutaEncontrada = obj
                    break
                end
            end
            if frutaEncontrada and frutaEncontrada:FindFirstChild("Handle") then
                IALabel.Text = "[G-IA]: Fruta localizada! Voando discretamente..."
                moverDiscretamenteAte(frutaEncontrada.Handle.CFrame + Vector3.new(0, 2, 0))
                task.wait(0.5)
                Player.Character.Humanoid:EquipTool(frutaEncontrada)
                task.wait(0.5)
