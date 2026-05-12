-- ======================================================
-- ASTRAL HUB — Script utilisant la librairie EchoLabs
-- ======================================================

-- Charge la librairie (colle le code de ta librairie ici ou loadstring)
-- local Library = loadstring(game:HttpGet("LIEN_DE_TA_LIB"))()
-- Pour l'instant on suppose que "library" est déjà défini plus haut.

local Window = library:CreateWindow("Astral Hub | Nom Du Jeux", Vector2.new(705, 433), Enum.KeyCode.RightShift)

-- ======================================================
--  BOUTON UI (coin gauche) — toggle visible / invisible
-- ======================================================
local ScreenGui = Window.Main
local ButtonUI = Instance.new("ImageButton")
ButtonUI.Name = "ButtoUi"
ButtonUI.Parent = ScreenGui
ButtonUI.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ButtonUI.BorderSizePixel = 0
ButtonUI.Position = UDim2.new(0, 0, 0.26872772, 0)
ButtonUI.Size = UDim2.new(0, 62, 0, 50)
ButtonUI.Image = "rbxassetid://72488127242884"
Instance.new("UICorner", ButtonUI)

ButtonUI.MouseButton1Click:Connect(function()
    Window.Frame.Visible = not Window.Frame.Visible
end)

-- ======================================================
--  TAB 1 : Auto Farm & More
-- ======================================================
local Tab1 = Window:CreateTab("Auto Farm")

-- SECTION GAUCHE — Farm principal
local FarmSection = Tab1:CreateSector("Mob Farm", "left")

FarmSection:AddLabel("Active les options de farm automatique.", Color3.fromRGB(180, 180, 180))
FarmSection:AddSeperator("Général")

FarmSection:AddToggle("Auto Farm", false, function(v)
    print("Auto Farm:", v)
end)

FarmSection:AddToggle("Auto Collect Drops", false, function(v)
    print("Auto Collect:", v)
end)

FarmSection:AddSlider("Walk Speed", 16, 50, 200, 1, function(v)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v
end)

FarmSection:AddSlider("Jump Power", 50, 80, 300, 1, function(v)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = v
end)

FarmSection:AddDropdown("Mob cible", {"Zombie", "Skeleton", "Boss", "Tous"}, "Tous", false, function(v)
    print("Mob sélectionné:", v)
end)

-- SECTION DROITE — Sea Beasts / Options
local SeaSection = Tab1:CreateSector("Sea Beasts", "right")

SeaSection:AddLabel("Options pour les Sea Beasts.", Color3.fromRGB(180, 180, 180))
SeaSection:AddSeperator("Combat")

SeaSection:AddToggle("Auto Sea Beast", false, function(v)
    print("Auto Sea Beast:", v)
end)

SeaSection:AddToggle("Teleport to Beast", false, function(v)
    print("Teleport Beast:", v)
end)

SeaSection:AddSlider("Attaque Range", 10, 40, 200, 1, function(v)
    print("Range:", v)
end)

local SeaToggle = SeaSection:AddToggle("Keybind Sea Beast", false, function(v)
    print("Sea Beast toggled:", v)
end)
SeaToggle:AddKeybind(Enum.KeyCode.F, "SeaBeastKey")

-- ======================================================
--  TAB 2 : Combat & Téléports
-- ======================================================
local Tab2 = Window:CreateTab("Combat")

local CombatSection = Tab2:CreateSector("Combat Options", "left")

CombatSection:AddLabel("Paramètres de combat avancés.", Color3.fromRGB(180, 180, 180))
CombatSection:AddSeperator("Aimbot")

CombatSection:AddToggle("Silent Aim", false, function(v)
    print("Silent Aim:", v)
end)

CombatSection:AddSlider("FOV Circle", 0, 120, 500, 1, function(v)
    print("FOV:", v)
end)

local AimToggle = CombatSection:AddToggle("Color FOV", false, function(v) end)
AimToggle:AddColorpicker(Color3.fromRGB(255, 0, 0), function(c)
    print("FOV Color:", c)
end)

CombatSection:AddDropdown("Hit Part", {"Head", "HumanoidRootPart", "Torso", "Random"}, "Head", false, function(v)
    print("Hit Part:", v)
end)

CombatSection:AddSeperator("Teleports")

local TeleportSection = Tab2:CreateSector("Téléports", "right")

TeleportSection:AddLabel("Téléporte-toi rapidement.", Color3.fromRGB(180, 180, 180))

TeleportSection:AddButton("Téléport Spawn", function()
    print("Téléport vers spawn")
end)

TeleportSection:AddButton("Téléport Boss", function()
    print("Téléport vers Boss")
end)

TeleportSection:AddToggle("Auto Tp Boss", false, function(v)
    print("Auto Tp Boss:", v)
end)

TeleportSection:AddTextbox("Nom du joueur", nil, function(v)
    print("Téléport vers:", v)
end)

-- ======================================================
--  TAB 3 : Shop & Fruits
-- ======================================================
local Tab3 = Window:CreateTab("Shop & Fruits")

local ShopSection = Tab3:CreateSector("Auto Shop", "left")

ShopSection:AddLabel("Gestion automatique du shop.", Color3.fromRGB(180, 180, 180))

ShopSection:AddToggle("Auto Buy Fruit", false, function(v)
    print("Auto Buy:", v)
end)

ShopSection:AddDropdown("Fruit ciblé", {
    "Flame", "Ice", "Sand", "Dark", "Light", "Gravity", "Dragon", "Leopard"
}, "Dragon", false, function(v)
    print("Fruit:", v)
end)

ShopSection:AddSlider("Budget max (Beli)", 0, 500000, 2000000, 1000, function(v)
    print("Budget:", v)
end)

ShopSection:AddButton("Acheter maintenant", function()
    print("Achat lancé")
end)

local FruitSection = Tab3:CreateSector("Fruits Stockés", "right")

FruitSection:AddLabel("Tes fruits actuellement en stock.", Color3.fromRGB(180, 180, 180))

FruitSection:AddDropdown("Équiper Fruit", {
    "Flame", "Ice", "Dragon"
}, "Flame", false, function(v)
    print("Équipé:", v)
end)

FruitSection:AddButton("Manger le fruit", function()
    print("Fruit mangé")
end)

FruitSection:AddToggle("Notif nouveau fruit", true, function(v)
    print("Notif:", v)
end)

-- ======================================================
--  TAB 4 : Misc & Movement
-- ======================================================
local Tab4 = Window:CreateTab("Misc")

local MiscSection = Tab4:CreateSector("Divers", "left")

MiscSection:AddLabel("Options diverses du jeu.", Color3.fromRGB(180, 180, 180))
MiscSection:AddSeperator("Visuels")

MiscSection:AddToggle("No Clip", false, function(v)
    print("NoClip:", v)
end)

MiscSection:AddToggle("Infinite Stamina", false, function(v)
    print("Inf Stamina:", v)
end)

MiscSection:AddToggle("God Mode", false, function(v)
    print("God Mode:", v)
end)

MiscSection:AddSlider("Gravité", 0, 196, 400, 1, function(v)
    game.Workspace.Gravity = v
end)

local MiscSection2 = Tab4:CreateSector("Raccourcis", "right")

MiscSection2:AddLabel("Keybinds personnalisés.", Color3.fromRGB(180, 180, 180))

MiscSection2:AddKeybind("Toggle NoClip", Enum.KeyCode.N,
    function(key) print("Nouveau key NoClip:", key) end,
    function() print("NoClip activé par keybind") end
)

MiscSection2:AddKeybind("Toggle GodMode", Enum.KeyCode.G,
    function(key) print("Nouveau key God:", key) end,
    function() print("GodMode activé par keybind") end
)

MiscSection2:AddTextbox("Valeur custom", nil, function(v)
    print("Custom value:", v)
end)

-- ======================================================
--  TAB 5 : Paramètres (config system)
-- ======================================================
local Tab5 = Window:CreateTab("Settings")
Tab5:CreateConfigSystem("right")

local InfoSection = Tab5:CreateSector("Infos", "left")
InfoSection:AddLabel("Astral Hub — version 1.0", Color3.fromRGB(255, 255, 255), true)
InfoSection:AddLabel("Développé avec EchoLabs", Color3.fromRGB(130, 130, 255), true)
InfoSection:AddSeperator("Discord")
InfoSection:AddLabel(".gg/AstralHub", Color3.fromRGB(180, 180, 180), true)

-- ======================================================
--  NOTIFICATION DE CHARGEMENT
-- ======================================================
library:Notify("Astral Hub", "Script chargé avec succès !", 5)
