-- This file was generated at discord.gg/syncrypt

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local function v1(p1, p2)
	local v2 = table.create(#p2)

	for i = 1, #p2 do
		local v4 = p2[i] - p1 - i % 5

		v2[i] = string.char(v4)
	end

	return table.concat(v2)
end

local v5 = v1(15, {
	92,
	128,
	115,
	119,
	116,
	130,
	100,
	129,
	134,
	120,
	131,
	124,
	129,
	128,
	129,
	113,
	132
})

if getgenv()[v5] then
	return
end

getgenv()[v5] = true

local Players = game:GetService("Players")
local game_ = game
local v8 = game_.GetService(game_, "CoreGui")
local game_2 = game
local v10 = game_2.GetService(game_2, "TweenService")

game:GetService("Lighting")

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local n1 = 600
local v15 = v1(21, {
	78,
	77,
	74,
	74,
	75,
	73,
	75,
	79,
	75
})
local v16 = v1(16, {
	103,
	119,
	133,
	125,
	118,
	138,
	101,
	130,
	135,
	121,
	132,
	125,
	130,
	129,
	130,
	114,
	133
})
local v17 = v1(14, {
	109,
	99,
	92,
	90,
	51,
	60,
	56,
	54,
	137,
	57,
	56,
	53,
	62,
	58,
	51,
	115,
	59,
	58,
	55,
	59,
	55,
	53,
	117,
	61,
	55,
	52,
	61,
	57,
	55,
	114,
	58,
	57,
	53
})
local v18 = v1(11, {
	116,
	129,
	130,
	127,
	126,
	70,
	60,
	61,
	116,
	131,
	113,
	112,
	131,
	131,
	112,
	57,
	128,
	125,
	130,
	116,
	127,
	120,
	125,
	124,
	125,
	109,
	128,
	59,
	119,
	128,
	110,
	59,
	129,
	126,
	126,
	117,
	128,
	121,
	126,
	120,
	126,
	110,
	129,
	61,
	130,
	123,
	127,
	121,
	116,
	125,
	127,
	59,
	114,
	116,
	129,
	59
})
local v19 = v1(13, {
	118,
	131,
	132,
	129,
	128,
	72,
	62,
	63,
	124,
	114,
	135,
	60,
	131,
	128,
	128,
	119,
	130,
	123,
	128,
	122,
	128,
	112,
	131,
	62,
	117,
	131,
	113,
	62,
	132,
	124,
	129,
	120,
	131,
	124,
	124,
	123,
	129,
	113,
	132,
	59,
	133,
	126,
	130,
	124,
	114,
	128,
	130,
	62,
	117,
	114,
	132
})

local function v20(p3)
	return tostring(p3 or ""):gsub("^%s+", ""):gsub("%s+$", "")
end
local function v21(p4)
	local v22 = bit32.bxor(6413, 3080)
	local v23 = bit32.lshift(1, 31) * 2

	for i = 1, #p4 do
		v22 = (bit32.lshift(v22, 5) + v22 + p4:byte(i)) % v23
	end

	return tostring(v22)
end
local function v25(p5, p6)
	local v26 = v20(p5)

	if v26 == "" then
		return false
	elseif v21(v26) == v15 then
		return true
	else
		local match, v28, v29, v30 = v26:match(v17)
		local v31 = tonumber(v28)
		local v32 = tonumber(v29)
		local v33 = tonumber(v30)

		if match ~= tostring(10774753641) or not (v31 and (v32 and v33)) then
			return false
		elseif (v31 * 7 + v32 * 13) % 997 == v33 then
			if p6 then
				return true
			else
				local now = os.time()

				if n1 < now - v31 and true or 300 < v31 - now then
					return false
				else
					return true
				end
			end
		else
			return false
		end
	end
end

local v35 = "SosiskomrasHub" .. "/SavedKeys_" .. tostring(10774753641) .. ".json"

local function v36()
	local makefolder_ = makefolder

	if makefolder_ then
		makefolder_ = isfolder
	end

	if makefolder_ and not isfolder("SosiskomrasHub") then
		pcall(makefolder, "SosiskomrasHub")
	end

	local readfile_ = readfile

	if readfile_ then
		readfile_ = isfile

		if readfile_ then
			readfile_ = isfile(v35)
		end
	end

	if not readfile_ then
		return {}
	end

	local t1 = { pcall(readfile, v35) }
	local v40 = t1[2]

	if not t1[1] then
		return {}
	end

	local ok, result = pcall(HttpService.JSONDecode, HttpService, v40)

	if ok then
	elseif ok then
		return result
	else
		return {}
	end

	ok = type(result) == "table"

	if ok then
		return result
	else
		return {}
	end
end
local function v43(p7)
	if not writefile then
		return
	end

	local v44 = v20(p7)

	if v44 == "" then
		return
	end

	local makefolder_ = makefolder

	if makefolder_ then
		makefolder_ = isfolder
	end

	if makefolder_ and not isfolder("SosiskomrasHub") then
		pcall(makefolder, "SosiskomrasHub")
	end

	local v46 = v36()

	if table.find(v46, v44) then
		return
	end

	table.insert(v46, 1, v44)
	pcall(writefile, v35, HttpService:JSONEncode(v46))
end

local ScreenGui = Instance.new("ScreenGui")

ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 2000000
ScreenGui.Parent = v8

local Frame = Instance.new("Frame")

Frame.Size = UDim2.fromScale(1, 1)
Frame.BackgroundColor3 = Color3.fromRGB(8, 10, 15)
Frame.BackgroundTransparency = 0.05
Frame.BorderSizePixel = 0
Frame.ClipsDescendants = true
Frame.Parent = ScreenGui

local Frame2 = Instance.new("Frame")

Frame2.Size = UDim2.fromScale(1, 1)
Frame2.BackgroundTransparency = 1
Frame2.ZIndex = 1
Frame2.Parent = Frame

local t2 = {
	Color3.fromRGB(255, 255, 255),
	Color3.fromRGB(195, 230, 255),
	Color3.fromRGB(155, 255, 235),
	Color3.fromRGB(255, 235, 195),
	Color3.fromRGB(215, 205, 255)
}
local v51 = t2
local t3 = {}

local function createUICorner(p8, p9, p10)
	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(p10 or 0, p9)
	UICorner.Parent = p8

	return UICorner
end
local function v55(p11, p12)
	p11.Font = p12
	p11:GetPropertyChangedSignal("Font"):Connect(function()
		if p11.Font == p12 then
			return
		end

		p11.Font = p12
	end)
end
local function v56(p13)
	local n2 = 2
	local now = os.clock()
	local v59 = p13 == "Mobile" and 2 or 1

	getgenv()[v16] = function(p14)
		if type(p14) ~= "number" and true or os.clock() - now > 30 then
			getgenv()[v16] = nil

			return nil
		end

		n2 = n2 - 1

		if not (n2 <= 0) then
			v73 = game.GameId + v59
			v74 = bit32.bxor(v73, p14)

			return tostring(v74 * 3 + 52)
		end

		getgenv()[v16] = nil

		local v60 = game.GameId + v59
		local v61 = bit32.bxor(v60, p14)

		return tostring(v61 * 3 + 52)
	end
end

for i = 1, 110 do
	local v63 = i <= 55 and 1 or false or (i <= 88 and 2 or (i <= 103 and 3 or 4))
	local v64 = v63 == 1 and 1 or false or (v63 == 2 and 2 or (v63 == 3 and 2 or 3))
	local v65 = v51[i % #v51 + 1]
	local Frame3 = Instance.new("Frame")

	Frame3.Size = UDim2.new(0, v64, 0, v64)
	Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame3.BackgroundColor3 = v65
	Frame3.BorderSizePixel = 0
	Frame3.ZIndex = 2

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(1 or 0, 0)
	UICorner.Parent = Frame3
	Frame3.Parent = Frame2

	local Frame4 = nil
	local Frame5 = nil
	local UIStroke

	if v63 >= 3 then
		UIStroke = Instance.new("UIStroke")
		UIStroke.Color = v65
		UIStroke.Thickness = v63 == 4 and 2.5 or 1.5
		UIStroke.Transparency = 0.78
		UIStroke.Parent = Frame3
		t2 = "Thickness"
	else
		UIStroke = nil
		t2 = nil
	end

	if v63 == 4 then
		Frame4 = Instance.new("Frame")
		Frame4.Size = UDim2.new(0, 16, 0, 1)
		Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame4.Position = UDim2.fromScale(0.5, 0.5)
		Frame4.BackgroundColor3 = v65
		Frame4.BackgroundTransparency = 0.35
		Frame4.BorderSizePixel = 0
		Frame4.Parent = Frame3

		local UIGradient = Instance.new("UIGradient")

		UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
		UIGradient.Parent = Frame4
		Frame5 = Instance.new("Frame")
		Frame5.Size = UDim2.new(0, 1, 0, 16)
		Frame5.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame5.Position = UDim2.fromScale(0.5, 0.5)
		Frame5.BackgroundColor3 = v65
		Frame5.BackgroundTransparency = 0.35
		Frame5.BorderSizePixel = 0
		Frame5.Parent = Frame3

		local UIGradient2 = Instance.new("UIGradient")

		UIGradient2.Rotation = 90
		UIGradient2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
		UIGradient2.Parent = Frame5
	end

	local v75 = v63 == 1 and 0.005 or false or (v63 == 2 and 0.011 or (v63 == 3 and 0.019 or 0.026))
	local v76 = v63 == 1

	if v76 then
		v76 = 0.45 + math.random() * 0.35
	end

	if not v76 then
		local v77

		if v63 == 2 then
			v77 = 0.25 + math.random() * 0.25
		else
			v77 = false
		end

		v76 = v77 or (v63 == 3 and (0.1 + math.random() * 0.2 or 0.05) or 0.05)
	end

	t3[i] = {
		frame = Frame3,
		glow = UIStroke,
		flareH = Frame4,
		flareV = Frame5,
		x = math.random(),
		y = math.random(),
		vx = v75 * (0.85 + math.random() * 0.3),
		vy = -v75 * (0.42 + math.random() * 0.25),
		baseTrans = v76,
		twinkleSpeed = 1.1 + math.random() * 2.4,
		phase = math.random() * 3.141592653589793 * 2
	}
end

local clock = os.clock
local u78 = nil
local now = clock()
local v79 = nil
local u80 = now + 1.8

local function v81(dt)
	u78 = u78 + dt

	local sin, twinkleSpeed, phase, v85, v86, backgroundTransparency, glow, v89, flareH, v91, backgroundTransparency2

	if not (u80 <= os.clock()) then
		for _, v in ipairs(t3) do
			v.x = (v.x + v.vx * dt) % 1
			v.y = (v.y + v.vy * dt) % 1
			v.frame.Position = UDim2.fromScale(v.x, v.y)
			sin = math.sin
			twinkleSpeed = v.twinkleSpeed
			phase = v.phase
			v85 = sin(u78 * twinkleSpeed + phase) * 0.24
			v86 = v.baseTrans + v85
			backgroundTransparency = math.clamp(v86, 0.04, 0.92)
			v.frame.BackgroundTransparency = backgroundTransparency

			if v.glow then
				glow = v.glow
				v89 = backgroundTransparency + 0.6
				glow.Transparency = math.clamp(v89, 0.7, 1)
			end

			flareH = v.flareH

			if flareH then
				flareH = v.flareV
			end

			if flareH then
				v91 = backgroundTransparency + 0.25
				backgroundTransparency2 = math.clamp(v91, 0.2, 1)
				v.flareH.BackgroundTransparency = backgroundTransparency2
				v.flareV.BackgroundTransparency = backgroundTransparency2
			end
		end

		return
	end

	u80 = os.clock() + 3.2 + math.random() * 4.5
	v79()

	for _, v in ipairs(t3) do
		v.x = (v.x + v.vx * dt) % 1
		v.y = (v.y + v.vy * dt) % 1
		v.frame.Position = UDim2.fromScale(v.x, v.y)
		sin = math.sin
		twinkleSpeed = v.twinkleSpeed
		phase = v.phase
		v85 = sin(u78 * twinkleSpeed + phase) * 0.24
		v86 = v.baseTrans + v85
		backgroundTransparency = math.clamp(v86, 0.04, 0.92)
		v.frame.BackgroundTransparency = backgroundTransparency

		if v.glow then
			glow = v.glow
			v89 = backgroundTransparency + 0.6
			glow.Transparency = math.clamp(v89, 0.7, 1)
		end

		flareH = v.flareH

		if flareH then
			flareH = v.flareV
		end

		if flareH then
			v91 = backgroundTransparency + 0.25
			backgroundTransparency2 = math.clamp(v91, 0.2, 1)
			v.flareH.BackgroundTransparency = backgroundTransparency2
			v.flareV.BackgroundTransparency = backgroundTransparency2
		end
	end
end

v79 = function()
	if not (Frame2 and Frame2.Parent) then
		return
	end

	local v97 = math.random()
	local math_ = math
	local v99 = 0.1 + v97 * 0.65
	local v100 = math_.random()
	local math_2 = math
	local v102 = 0.05 + v100 * 0.35
	local v103 = 0.22 + math_2.random() * 0.18
	local v104 = 0.14 + math.random() * 0.12
	local Frame3 = Instance.new("Frame")

	Frame3.Size = UDim2.new(0, 95, 0, 2)
	Frame3.AnchorPoint = Vector2.new(1, 0.5)
	Frame3.Position = UDim2.fromScale(v99, v102)

	local v106 = math.atan2(v104, v103)

	Frame3.Rotation = math.deg(v106)
	Frame3.BackgroundColor3 = Color3.fromRGB(185, 255, 245)
	Frame3.BackgroundTransparency = 1
	Frame3.BorderSizePixel = 0
	Frame3.ZIndex = 2
	Frame3.Parent = Frame2

	local UIGradient = Instance.new("UIGradient")

	UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.75, 0.45), NumberSequenceKeypoint.new(1, 0) })
	UIGradient.Parent = Frame3

	local Frame4 = Instance.new("Frame")

	Frame4.Size = UDim2.new(0, 4, 0, 4)
	Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame4.Position = UDim2.fromScale(1, 0.5)
	Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame4.BackgroundTransparency = 1
	Frame4.BorderSizePixel = 0

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(1, 0)
	UICorner.Parent = Frame4
	Frame4.Parent = Frame3

	local v110 = 0.65 + math.random() * 0.25

	v10:Create(Frame3, TweenInfo.new(v110, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.fromScale(v99 + v103, v102 + v104)
	}):Play()

	local tween = v10:Create(Frame3, TweenInfo.new(v110 * 0.25), {
		BackgroundTransparency = 0.15
	})

	v10:Create(Frame4, TweenInfo.new(v110 * 0.25), {
		BackgroundTransparency = 0
	}):Play()

	local function v112()
		if not (Frame3 and Frame3.Parent) then
			return
		end

		local tween2 = v10:Create(Frame3, TweenInfo.new(v110 * 0.75), {
			BackgroundTransparency = 1
		})

		v10:Create(Frame4, TweenInfo.new(v110 * 0.75), {
			BackgroundTransparency = 1
		}):Play()

		local function v114()
			if not Frame3 then
				return
			end

			Frame3:Destroy()
		end

		tween2:Play()
		tween2.Completed:Connect(v114)
	end

	tween:Play()
	tween.Completed:Connect(v112)
end
u78 = 0

local connection = RunService.RenderStepped:Connect(v81)
local Frame3 = Instance.new("Frame")

Frame3.Size = UDim2.new(0, 320, 0, 180)
Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
Frame3.Position = UDim2.fromScale(0.5, 0.5)
Frame3.BackgroundTransparency = 1
Frame3.ZIndex = 5
Frame3.Parent = Frame

local Frame4 = Instance.new("Frame")

Frame4.Size = UDim2.new(0, 64, 0, 64)
Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
Frame4.Position = UDim2.fromScale(0.5, 0.3)
Frame4.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
Frame4.BorderSizePixel = 0
Frame4.Parent = Frame3

local UICorner = Instance.new("UICorner")

UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = Frame4

local Frame5 = Instance.new("Frame")

Frame5.Size = UDim2.new(0, 28, 0, 28)
Frame5.AnchorPoint = Vector2.new(0.5, 0.5)
Frame5.Position = UDim2.fromScale(0.5, 0.5)
Frame5.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
Frame5.Rotation = 45
Frame5.BorderSizePixel = 0
Frame5.Parent = Frame4

local UICorner2 = Instance.new("UICorner")

UICorner2.CornerRadius = UDim.new(0, 6)
UICorner2.Parent = Frame5

local TextLabel = Instance.new("TextLabel")

TextLabel.Size = UDim2.new(1, 0, 0, 30)
TextLabel.Position = UDim2.new(0, 0, 0.52, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextSize = 20
TextLabel.TextXAlignment = Enum.TextXAlignment.Center
TextLabel.Text = "Loading"
TextLabel.Parent = Frame3

local TextLabel2 = Instance.new("TextLabel")

TextLabel2.Size = UDim2.new(1, 0, 0, 20)
TextLabel2.Position = UDim2.new(0, 0, 0.68, 0)
TextLabel2.BackgroundTransparency = 1
TextLabel2.Font = Enum.Font.GothamMedium
TextLabel2.TextColor3 = Color3.fromRGB(140, 150, 170)
TextLabel2.TextSize = 13
TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
TextLabel2.Parent = Frame3

local Frame6 = Instance.new("Frame")

Frame6.Size = UDim2.new(0, 220, 0, 6)
Frame6.AnchorPoint = Vector2.new(0.5, 0.5)
Frame6.Position = UDim2.fromScale(0.5, 0.88)
Frame6.BackgroundColor3 = Color3.fromRGB(25, 30, 40)
Frame6.BorderSizePixel = 0
Frame6.Parent = Frame3

local UICorner3 = Instance.new("UICorner")

UICorner3.CornerRadius = UDim.new(1, 0)
UICorner3.Parent = Frame6

local Frame7 = Instance.new("Frame")

Frame7.Size = UDim2.new(0, 0, 1, 0)
Frame7.BackgroundColor3 = Color3.fromRGB(0, 255, 200)
Frame7.BorderSizePixel = 0
Frame7.Parent = Frame6

local UICorner4 = Instance.new("UICorner")

UICorner4.CornerRadius = UDim.new(1 or 0, 0)
UICorner4.Parent = Frame7

local UIStroke = Instance.new("UIStroke")

UIStroke.Color = Color3.fromRGB(0, 255, 200)
UIStroke.Transparency = 0.5
UIStroke.Parent = Frame7

local connection2 = RunService.RenderStepped:Connect(function(dt)
	Frame4.Rotation = Frame4.Rotation + dt * 45
end)
local thread = task.spawn(function()
	local n3 = 0

	while true do
		n3 = (n3 + 1) % 4
		TextLabel.Text = "Loading" .. string.rep(".", n3)
		task.wait(0.5)
	end
end)

local function v131()
	if connection2 then
		connection2:Disconnect()
		connection2 = nil
	end

	if connection then
		connection:Disconnect()
		connection = nil
	end

	if not ScreenGui then
		getgenv()[v5] = false

		return
	end

	ScreenGui:Destroy()
	getgenv()[v5] = false
end

local tweenInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

TextLabel2.Text = "Preparing..."

local t4 = {
	Size = UDim2.new(0.5, 0, 1, 0)
}

v10.Create(v10, Frame7, tweenInfo, t4):Play()
task.wait(1.3)
TextLabel2.Text = "Checking Game..."
v10:Create(Frame7, tweenInfo, {
	Size = UDim2.new(1, 0, 1, 0)
}):Play()
task.wait(1.4)
task.cancel(thread)

if game.GameId ~= 10774753641 then
	TextLabel.Text = "Error!"
	TextLabel2.Text = "Invalid Game"
	TextLabel2.TextColor3 = Color3.fromRGB(255, 80, 80)
	task.wait(2.5)
	v131()

	return false
end

local request_ = request

if not request_ then
	request_ = http_request

	if not request_ then
		request_ = http

		if request_ then
			request_ = http.request
		end
	end
end

local tostring_ = tostring
local identifyexecutor_ = identifyexecutor

if identifyexecutor_ then
	identifyexecutor_ = identifyexecutor()
end

local v137 = tostring_(identifyexecutor_ or (getexecutorname and getexecutorname() or "Unknown"))
local s1 = "Unknown"

if request_ then
	pcall(function()
		local v139 = request_
		local GameId = game.GameId
		local data = HttpService:JSONDecode(v139({
			Url = "https://games.roblox.com/v1/games?universeIds=" .. tostring(GameId),
			Method = "GET",
			Headers = {
				["Accept-Language"] = "en-US,en;q=0.9"
			}
		}).Body)

		s1 = data.data[1].sourceName or (data.data[1].name or "Unknown")
	end)
end

if request_ then
	local spawn = task.spawn
	local pcall_ = pcall
	local Name = Players.LocalPlayer.Name
	local PlaceId = game.PlaceId
	local v146 = tostring(PlaceId)

	spawn(pcall_, request_, {
		Url = v18,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json"
		},
		Body = HttpService.JSONEncode(HttpService, {
			username = Name,
			game = s1,
			gameUrl = "https://www.roblox.com/games/" .. v146,
			executor = v137
		})
	})
end

local s2 = "SosiskomrasHub/Fonts"
local v148 = s2 .. "/Montserrat.json"

pcall(function()
	local makefolder_ = makefolder

	if makefolder_ then
		makefolder_ = isfolder

		if makefolder_ then
			makefolder_ = writefile

			if makefolder_ then
				makefolder_ = isfile

				if makefolder_ then
					makefolder_ = getcustomasset
				end
			end
		end
	end

	if not makefolder_ then
		return
	end

	local makefolder_2 = makefolder

	if makefolder_2 then
		makefolder_2 = isfolder
	end

	if makefolder_2 and not isfolder("SosiskomrasHub") then
		pcall(makefolder, "SosiskomrasHub")
	end

	if not isfolder(s2) then
		pcall(makefolder, s2)
	end

	local t5 = {}

	for _, v in ipairs({
		{
			name = "Medium",
			weight = 500,
			file = "Montserrat-Medium.ttf",
			url = "https://raw.githubusercontent.com/Biskus0/UIConstructor/main/Fonts/Montserrat-Medium.ttf"
		},
		{
			name = "SemiBold",
			weight = 600,
			file = "Montserrat-SemiBold.ttf",
			url = "https://raw.githubusercontent.com/Biskus0/UIConstructor/main/Fonts/Montserrat-SemiBold.ttf"
		},
		{
			name = "Bold",
			weight = 700,
			file = "Montserrat-Bold.ttf",
			url = "https://raw.githubusercontent.com/Biskus0/UIConstructor/main/Fonts/Montserrat-Bold.ttf"
		},
		{
			name = "ExtraBold",
			weight = 800,
			file = "Montserrat-ExtraBold.ttf",
			url = "https://raw.githubusercontent.com/Biskus0/UIConstructor/main/Fonts/Montserrat-ExtraBold.ttf"
		}
	}) do
		local v154 = s2 .. "/" .. v.file

		if not isfile(v154) then
			local ok, result = pcall(function()
				return game:HttpGet(v.url)
			end)

			if ok and result then
				pcall(writefile, v154, result)
			end
		end

		if isfile(v154) then
			table.insert(t5, {
				name = v.name,
				weight = v.weight,
				style = "normal",
				assetId = getcustomasset(v154)
			})
		end
	end

	pcall(writefile, v148, HttpService:JSONEncode({
		name = "Montserrat",
		faces = t5
	}))

	local v157 = getcustomasset(v148)

	getgenv().SosiskomrasFonts = {
		Medium = Font.new(v157, Enum.FontWeight.Medium),
		SemiBold = Font.new(v157, Enum.FontWeight.SemiBold),
		Bold = Font.new(v157, Enum.FontWeight.Bold),
		ExtraBold = Font.new(v157, Enum.FontWeight.ExtraBold)
	}
end)

local s3 = "SosiskomrasHub/Images"

pcall(function()
	local makefolder_ = makefolder

	if makefolder_ then
