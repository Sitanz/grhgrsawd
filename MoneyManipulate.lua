local ReplicatedStorage = game:GetService("ReplicatedStorage")
local lp = game:GetService("Players").LocalPlayer

-- 1. LIMITED BYPASS UI
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "LimitedUnlockV71"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 350, 0, 150)
main.Position = UDim2.new(0.35, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(30, 0, 30) -- Ancient Purple
main.Active = true
main.Draggable = true

local btnLimited = Instance.new("TextButton", main)
btnLimited.Size = UDim2.new(0, 310, 0, 100)
btnLimited.Position = UDim2.new(0, 20, 0, 25)
btnLimited.Text = "FORCE BUY LIMITEDS\n(PRICE SPOOF 0 GOLD)"
btnLimited.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
btnLimited.TextColor3 = Color3.new(1, 1, 1)
btnLimited.Font = Enum.Font.GothamBold
btnLimited.TextSize = 18

-- 2. PRECISION REMOTE ATTACK
btnLimited.MouseButton1Click:Connect(function()
    local remote = ReplicatedStorage:FindFirstChild("LimitedShopPurchaseFunction", true)
    
    if remote and remote:IsA("RemoteFunction") then
        -- Nama item dari screenshot Limited Shop kamu
        local targets = {
            "Filament Frostwyrm",
            "The Unchanted Spell",
            "WinterStrom",
            "Atomic Beam",
            "Eye of Mephisto"
        }
        
        for _, itemName in pairs(targets) do
            task.spawn(function()
                -- Mencoba bypass harga dengan mengirim argumen 0 atau nil
                local success, err = pcall(function() 
                    return remote:InvokeServer(itemName, 0) 
                end)
                
                if not success then
                    print("Failed to buy " .. itemName .. ": " .. tostring(err))
                end
            end)
        end
        btnLimited.Text = "ATTACK SENT! CHECK INVENTORY"
    else
        btnLimited.Text = "REMOTE NOT FOUND"
    end
end)