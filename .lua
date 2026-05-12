-- ══════════════════════════════════════════════════
-- ASTRAL HUB — Tout en un seul fichier
-- ══════════════════════════════════════════════════

-- [COLLE ICI TOUT LE CODE DE TA LIBRAIRIE ECHOLAB]
-- ...
-- à la toute fin de la lib, juste avant "return library", ajoute :
getgenv().Library = library
-- return library  ← déjà présent

-- ══════════════════════════════════════════════════
-- TON SCRIPT GUI EN DESSOUS
-- ══════════════════════════════════════════════════

local Library = getgenv().Library

local Window = Library:CreateWindow("Astral Hub | Nom Du Jeux", Vector2.new(705, 433), Enum.KeyCode.RightShift)

-- Bouton UI (ouvre/ferme le GUI)
local ButtonUI = Instance.new("ImageButton")
ButtonUI.Name = "ButtoUi"
ButtonUI.Parent = Window.Main
ButtonUI.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
ButtonUI.BorderSizePixel = 0
ButtonUI.Position = UDim2.new(0, 0, 0.26872772, 0)
ButtonUI.Size = UDim2.new(0, 62, 0, 50)
ButtonUI.Image = "rbxassetid://72488127242884"
ButtonUI.ZIndex = 20
Instance.new("UICorner", ButtonUI).CornerRadius = UDim.new(0, 6)

ButtonUI.MouseButton1Click:Connect(function()
    Window.Frame.Visible = not Window.Frame.Visible
end)

-- ══════════════════════════
-- TAB 1 : Auto Farm
-- ══════════════════════════
local Tab1 = Window:CreateTab("Auto Farm")

local FarmLeft = Tab1:CreateSector("Mob Farm", "left")
FarmLeft:AddLabel("Configure ton auto farm ici.", Color3.fromRGB(160, 160, 255))
FarmLeft:AddSeperator("General")
FarmLeft:AddToggle("Auto Farm", false, function(v)
    print("Auto Farm:", v)
    if v then Library:Notify("Auto Farm", "Auto Farm activé !", 4) end
end)
FarmLeft:AddToggle("Auto Collect", false, function(v)
    print("Auto Collect:", v)
end)
FarmLeft:AddSlider("Walk Speed", 16, 50, 500, 1, function(v)
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = v
    end
end)
FarmLeft:AddSlider("Jump Power", 50, 80, 500, 1, function(v)
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.JumpPower = v
    end
end)
FarmLeft:AddDropdown("Mob Cible", {
    "Zombie", "Skeleton", "Pirate", "Marine", "Boss", "Tous"
}, "Tous", false, function(v)
    print("Mob:", v)
end)

local FarmRight = Tab1:CreateSector("Sea Beasts", "right")
FarmRight:AddLabel("Options Sea Beasts.", Color3.fromRGB(160, 160, 255))
FarmRight:AddSeperator("Options")
FarmRight:AddToggle("Auto Sea Beast", false, function(v)
    if v then Library:Notify("Sea Beast", "Recherche en cours...", 5) end
end)
FarmRight:AddSlider("Farm Range", 10, 50, 300, 1, function(v)
    print("Range:", v)
end)
local SeaBind = FarmRight:AddToggle("Keybind Sea Beast", false, function(v) end)
SeaBind:AddKeybind(Enum.KeyCode.F)
FarmRight:AddDropdown("Île cible", {
    "Starter Island", "Marine Base", "Jungle", "Desert", "Snow"
}, "Marine Base", false, function(v)
    print("Île:", v)
end)

-- ══════════════════════════
-- TAB 2 : Combat
-- ══════════════════════════
local Tab2 = Window:CreateTab("Combat")

local CombatLeft = Tab2:CreateSector("Aimbot", "left")
CombatLeft:AddLabel("Paramètres de combat.", Color3.fromRGB(255, 160, 160))
CombatLeft:AddSeperator("Silent Aim")
CombatLeft:AddToggle("Silent Aim", false, function(v)
    if v then Library:Notify("Silent Aim", "Silent Aim activé !", 4) end
end)
CombatLeft:AddSlider("FOV Size", 0, 120, 600, 1, function(v)
    print("FOV:", v)
end)
CombatLeft:AddSlider("Smooth Aim", 1, 5, 20, 1, function(v)
    print("Smooth:", v)
end)
local FovToggle = CombatLeft:AddToggle("Couleur FOV", false, function(v) end)
FovToggle:AddColorpicker(Color3.fromRGB(255, 50, 50), function(c)
    print("FOV Color:", c)
end)
CombatLeft:AddDropdown("Hit Part", {
    "Head", "HumanoidRootPart", "Torso", "Random"
}, "Head", false, function(v)
    print("Hit Part:", v)
end)

local CombatRight = Tab2:CreateSector("Téléports", "right")
CombatRight:AddLabel("Téléportation rapide.", Color3.fromRGB(255, 160, 160))
CombatRight:AddSeperator("Lieux")
CombatRight:AddButton("TP Spawn", function()
    Library:Notify("Téléport", "TP vers le spawn...", 3)
end)
CombatRight:AddButton("TP Boss", function()
    Library:Notify("Téléport", "TP vers le Boss...", 3)
end)
CombatRight:AddButton("TP Raid", function()
    Library:Notify("Téléport", "TP vers le Raid...", 3)
end)
CombatRight:AddSeperator("Joueur")
CombatRight:AddTextbox("Nom du joueur", nil, function(v)
    if v ~= "" then
        Library:Notify("Téléport", "TP vers " .. v, 3)
    end
end)

-- ══════════════════════════
-- TAB 3 : Shop & Fruits
-- ══════════════════════════
local Tab3 = Window:CreateTab("Shop & Fruits")

local ShopLeft = Tab3:CreateSector("Auto Shop", "left")
ShopLeft:AddLabel("Achat automatique de fruits.", Color3.fromRGB(255, 200, 100))
ShopLeft:AddSeperator("Fruits")
ShopLeft:AddToggle("Auto Buy Fruit", false, function(v)
    if v then Library:Notify("Shop", "Auto Buy activé !", 4) end
end)
ShopLeft:AddDropdown("Fruit ciblé", {
    "Flame", "Ice", "Sand", "Dark", "Light",
    "Gravity", "Dragon", "Leopard", "Venom", "Soul"
}, "Dragon", false, function(v)
    print("Fruit:", v)
end)
ShopLeft:AddSlider("Budget max", 0, 500000, 5000000, 1000, function(v)
    print("Budget:", v)
end)
ShopLeft:AddButton("Acheter Maintenant", function()
    Library:Notify("Shop", "Achat en cours...", 4)
end)

local ShopRight = Tab3:CreateSector("Stats", "right")
ShopRight:AddLabel("Répartition des stats.", Color3.fromRGB(255, 200, 100))
ShopRight:AddSeperator("Points")
ShopRight:AddSlider("Melee", 0, 100, 5000, 1, function(v) print("Melee:", v) end)
ShopRight:AddSlider("Fruit Stats", 0, 100, 5000, 1, function(v) print("Fruit:", v) end)
ShopRight:AddSlider("Sword", 0, 100, 5000, 1, function(v) print("Sword:", v) end)
ShopRight:AddSlider("Gun", 0, 100, 5000, 1, function(v) print("Gun:", v) end)
ShopRight:AddButton("Appliquer Stats", function()
    Library:Notify("Stats", "Stats appliquées !", 3)
end)

-- ══════════════════════════
-- TAB 4 : Misc
-- ══════════════════════════
local Tab4 = Window:CreateTab("Misc")

local MiscLeft = Tab4:CreateSector("Mouvement", "left")
MiscLeft:AddLabel("Options de déplacement.", Color3.fromRGB(100, 255, 180))
MiscLeft:AddSeperator("Physique")
MiscLeft:AddToggle("No Clip", false, function(v)
    if v then Library:Notify("Misc", "NoClip activé !", 3) end
end)
MiscLeft:AddToggle("Fly", false, function(v)
    if v then Library:Notify("Misc", "Fly activé !", 3) end
end)
MiscLeft:AddToggle("Infinite Jump", false, function(v)
    print("InfJump:", v)
end)
MiscLeft:AddSlider("Fly Speed", 1, 50, 300, 1, function(v)
    print("Fly speed:", v)
end)
MiscLeft:AddSlider("Gravité", 0, 196, 400, 1, function(v)
    game.Workspace.Gravity = v
end)
MiscLeft:AddKeybind("Toggle Fly", Enum.KeyCode.G,
    function(key) print("Nouvelle touche:", key) end,
    function() print("Fly toggle") end
)

local MiscRight = Tab4:CreateSector("Visuels", "right")
MiscRight:AddLabel("Options visuelles et ESP.", Color3.fromRGB(100, 255, 180))
MiscRight:AddSeperator("ESP")
MiscRight:AddToggle("ESP Joueurs", false, function(v)
    if v then Library:Notify("ESP", "ESP activé !", 3) end
end)
MiscRight:AddToggle("ESP Fruits", false, function(v)
    print("ESP Fruits:", v)
end)
MiscRight:AddToggle("God Mode", false, function(v)
    if v then Library:Notify("God Mode", "God Mode activé !", 3) end
end)
local EspColor = MiscRight:AddToggle("Couleur ESP", false, function(v) end)
EspColor:AddColorpicker(Color3.fromRGB(255, 255, 0), function(c)
    print("ESP color:", c)
end)
MiscRight:AddSlider("M1 Range", 5, 10, 100, 1, function(v)
    print("Reach:", v)
end)

-- ══════════════════════════
-- TAB 5 : Settings
-- ══════════════════════════
local Tab5 = Window:CreateTab("Settings")

local InfoSection = Tab5:CreateSector("Infos", "left")
InfoSection:AddLabel("Astral Hub — Version 1.0", Color3.fromRGB(255, 255, 255), true)
InfoSection:AddLabel("Fait avec EchoLabs Library", Color3.fromRGB(130, 130, 255), true)
InfoSection:AddSeperator("Liens")
InfoSection:AddLabel("Discord : .gg/AstralHub", Color3.fromRGB(180, 180, 180), true)
InfoSection:AddSeperator("Keybind")
InfoSection:AddKeybind("Toggle GUI",
    Enum.KeyCode.RightShift,
    function(key)
        if key ~= "None" then Window.hidekey = key end
    end,
    function() end
)

Tab5:CreateConfigSystem("right")

-- ══════════════════════════
-- NOTIFICATION DÉMARRAGE
-- ══════════════════════════
Library:Notify("Astral Hub", "Script chargé avec succès !", 6)
