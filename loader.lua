-- Création du ScreenGui
local gui = Instance.new("ScreenGui")
gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Message "Loading..."
local loadingLabel = Instance.new("TextLabel")
loadingLabel.Size = UDim2.new(0, 200, 0, 50)
loadingLabel.Position = UDim2.new(0.5, -100, 0.5, -25)
loadingLabel.Text = "Loading..."
loadingLabel.TextScaled = true
loadingLabel.BackgroundTransparency = 1
loadingLabel.TextColor3 = Color3.new(1,1,1)
loadingLabel.Parent = gui

-- Attendre 2 secondes puis remplacer par la barre
task.wait(2)
loadingLabel:Destroy()

-- Création du Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 100)
frame.Position = UDim2.new(0.5, -150, 0.5, -50)
frame.Parent = gui

-- TextBox pour entrer le lien
local textbox = Instance.new("TextBox")
textbox.Size = UDim2.new(0, 280, 0, 40)
textbox.Position = UDim2.new(0, 10, 0, 10)
textbox.PlaceholderText = "Entre le lien du script..."
textbox.Parent = frame

-- Bouton "Lancer"
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 280, 0, 30)
button.Position = UDim2.new(0, 10, 0, 60)
button.Text = "Lancer"
button.Parent = frame

-- Action quand on clique
button.MouseButton1Click:Connect(function()
    local url = textbox.Text
    if url ~= "" then
        local success, result = pcall(function()
            return loadstring(game:HttpGet(url))()
        end)
        if success then
            print("Script chargé depuis : " .. url)
        else
            warn("Erreur lors du chargement : " .. result)
        end
    else
        warn("Aucun lien entré.")
    end
end)
