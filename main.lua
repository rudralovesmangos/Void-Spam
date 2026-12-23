-- Void Spam | Free & Open Source

setthreadidentity(8)

local function cS(s)
    local g = cloneref(game)
    return cloneref(g:GetService(s))
end

local g2 = cloneref(game)
local plrs = cS("Players")
local rs = cS("RunService")
local uis = cS("UserInputService")
local cg = cS("CoreGui")
local lp = plrs.LocalPlayer

local vCF = CFrame.new(math.huge, math.huge, math.huge)
local hV = Vector3.new(math.huge, math.huge, math.huge)

local st = {
    void = false,
    csync = true,
    hb = nil,
}

-- gui
local function mkGui()
    local sg = Instance.new("ScreenGui")
    sg.Name = "VoidSpamGui"
    sg.DisplayOrder = math.huge
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = cg

    local fr = Instance.new("Frame")
    fr.Name = "Main"
    fr.Size = UDim2.new(0, 260, 0, 180)
    fr.Position = UDim2.new(0.5, -130, 0.5, -90)
    fr.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    fr.BorderSizePixel = 0
    fr.Active = true
    fr.Parent = sg

    local uc = Instance.new("UICorner")
    uc.CornerRadius = UDim.new(0, 10)
    uc.Parent = fr

    local stk = Instance.new("UIStroke")
    stk.Color = Color3.fromRGB(60, 60, 72)
    stk.Thickness = 1
    stk.Parent = fr

    local tt = Instance.new("TextLabel")
    tt.Size = UDim2.new(1, -20, 0, 34)
    tt.Position = UDim2.new(0, 12, 0, 6)
    tt.BackgroundTransparency = 1
    tt.Text = "Void Spam"
    tt.TextColor3 = Color3.fromRGB(235, 235, 245)
    tt.Font = Enum.Font.GothamBold
    tt.TextSize = 18
    tt.TextXAlignment = Enum.TextXAlignment.Left
    tt.Parent = fr

    local ds = Instance.new("TextLabel")
    ds.Size = UDim2.new(1, -20, 0, 20)
    ds.Position = UDim2.new(0, 12, 0, 34)
    ds.BackgroundTransparency = 1
    ds.Text = "— Free & Open Source"
    ds.TextColor3 = Color3.fromRGB(140, 140, 155)
    ds.Font = Enum.Font.Gotham
    ds.TextSize = 12
    ds.TextXAlignment = Enum.TextXAlignment.Left
    ds.Parent = fr

    local function mkBtn(name, y, txt)
        local b = Instance.new("TextButton")
        b.Name = name
        b.Size = UDim2.new(1, -24, 0, 40)
        b.Position = UDim2.new(0, 12, 0, y)
        b.BackgroundColor3 = Color3.fromRGB(34, 34, 42)
        b.BorderSizePixel = 0
        b.Text = txt
        b.TextColor3 = Color3.fromRGB(235, 235, 245)
        b.Font = Enum.Font.GothamMedium
        b.TextSize = 14
        b.AutoButtonColor = false
        b.Parent = fr
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 8)
        c.Parent = b
        return b
    end

    local vb = mkBtn("VoidBtn", 72, "Void Spam: OFF")
    local cb = mkBtn("CsyncBtn", 120, "CSync: ON")

    return sg, fr, vb, cb
end

local function mkDrag(fr)
    local dr, di, ds, sp
    fr.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dr = true
            ds = i.Position
            sp = fr.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dr = false
                end
            end)
        end
    end)
    fr.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            di = i
        end
    end)
    uis.InputChanged:Connect(function(i)
        if dr and i == di then
            local d = i.Position - ds
            fr.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
        end
    end)
end

local function getHRP()
    local c = lp.Character
    if not c then return nil end
    return c:FindFirstChild("HumanoidRootPart")
end

local function tpWithRestore()
    local hrp = getHRP()
    if not hrp then return end
    local oCF = hrp.CFrame
    local oV = hrp.AssemblyLinearVelocity
    hrp.CFrame = vCF
    hrp.AssemblyLinearVelocity = hV
    rs:BindToRenderStep("restore", 101, function()
        hrp.CFrame = oCF
        hrp.AssemblyLinearVelocity = oV
        rs:UnbindFromRenderStep("restore")
    end)
end

local function tpNoRestore()
    local hrp = getHRP()
    if not hrp then return end
    hrp.CFrame = vCF
    hrp.AssemblyLinearVelocity = hV
end

local function step()
    if st.csync then
        tpWithRestore()
    else
        tpNoRestore()
    end
end

local function setVoid(on, vb)
    st.void = on
    if on then
        vb.Text = "Void Spam: ON"
        vb.BackgroundColor3 = Color3.fromRGB(70, 130, 90)
        st.hb = rs.Heartbeat:Connect(step)
    else
        vb.Text = "Void Spam: OFF"
        vb.BackgroundColor3 = Color3.fromRGB(34, 34, 42)
        if st.hb then
            st.hb:Disconnect()
            st.hb = nil
        end
        rs:UnbindFromRenderStep("restore")
    end
end

local function setCsync(on, cb)
    st.csync = on
    if on then
        cb.Text = "CSync: ON"
        cb.BackgroundColor3 = Color3.fromRGB(70, 130, 90)
    else
        cb.Text = "CSync: OFF"
        cb.BackgroundColor3 = Color3.fromRGB(34, 34, 42)
        rs:UnbindFromRenderStep("restore")
    end
end

local function init()
    local sg, fr, vb, cb = mkGui()
    mkDrag(fr)
    vb.MouseButton1Click:Connect(function()
        setVoid(not st.void, vb)
    end)
    cb.MouseButton1Click:Connect(function()
        setCsync(not st.csync, cb)
    end)
end

init()
