local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local PathfindingService = game:GetService("PathfindingService")
local TeleportService = game:GetService("TeleportService")
local StarterGui = game:GetService("StarterGui")
local lp = Players.LocalPlayer
local genv = getgenv()

if genv.__LUAU_VANGUARD_STOP then pcall(genv.__LUAU_VANGUARD_STOP) end

local ADMIN_USER = "odioafede4"
local VALID_KEYS = {
	["KEY-OWNER"] = true,
	["KEY-WAA"] = true,
	["KEY-PRO"] = true,
}
local KEY_FILE = "LuauVanguard_Auth.dat"
local WL_FILE = "LuauVanguard_Whitelist.dat"
local function _nk(s) return (tostring(s or ""):gsub("%s+", ""):upper()) end
local function _nn(s) return (tostring(s or ""):gsub("%s+", ""):lower()) end

-- Whitelist de usuarios Roblox (sin key)
local WHITELIST = {
	-- ejemplos: ["usuario"] = true,
}
local function loadWhitelist()
	local ok, data = pcall(function()
		if isfile and isfile(WL_FILE) then return readfile(WL_FILE) end
	end)
	if ok and type(data) == "string" and #data > 0 then
		for line in data:gmatch("[^\r\n]+") do
			local u = _nn(line)
			if u ~= "" and not u:find("^#") then
				WHITELIST[u] = true
			end
		end
	end
end
local function saveWhitelist()
	local lines = {}
	for u in pairs(WHITELIST) do
		if WHITELIST[u] then lines[#lines + 1] = u end
	end
	table.sort(lines)
	pcall(function()
		if writefile then writefile(WL_FILE, table.concat(lines, "\n")) end
	end)
end
local function isWhitelistedUser()
	local n = _nn(lp.Name)
	local d = _nn(lp.DisplayName)
	if n == _nn(ADMIN_USER) or d == _nn(ADMIN_USER) then return true end
	return WHITELIST[n] == true or WHITELIST[d] == true
end
loadWhitelist()

local function _ok()
	if isWhitelistedUser() then return true end
	local ok, data = pcall(function()
		if isfile and isfile(KEY_FILE) then return readfile(KEY_FILE) end
	end)
	return ok and data and VALID_KEYS[_nk(data)] == true
end
local function _save(key)
	pcall(function() if writefile then writefile(KEY_FILE, _nk(key)) end end)
end

if not _ok() then
	local gate = Instance.new("ScreenGui")
	gate.Name = "LV_Auth"
	gate.IgnoreGuiInset = true
	gate.ResetOnSpawn = false
	gate.DisplayOrder = 1e5
	pcall(function()
		if gethui then gate.Parent = gethui() else gate.Parent = CoreGui end
	end)
	if not gate.Parent then gate.Parent = lp:WaitForChild("PlayerGui") end

	local dim = Instance.new("Frame")
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.new(0, 0, 0)
	dim.BackgroundTransparency = 0.4
	dim.BorderSizePixel = 0
	dim.Parent = gate

	local box = Instance.new("Frame")
	box.Size = UDim2.fromOffset(320, 190)
	box.Position = UDim2.new(0.5, -160, 0.5, -95)
	box.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
	box.BorderSizePixel = 0
	box.Parent = gate
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 12)
	local st = Instance.new("UIStroke", box)
	st.Color = Color3.fromRGB(100, 90, 255)
	st.Thickness = 1.2

	local t1 = Instance.new("TextLabel")
	t1.Size = UDim2.new(1, -24, 0, 26)
	t1.Position = UDim2.fromOffset(14, 14)
	t1.BackgroundTransparency = 1
	t1.Text = "Luau Vanguard"
	t1.Font = Enum.Font.GothamBold
	t1.TextSize = 17
	t1.TextColor3 = Color3.fromRGB(245, 247, 255)
	t1.TextXAlignment = Enum.TextXAlignment.Left
	t1.Parent = box

	local t2 = Instance.new("TextLabel")
	t2.Size = UDim2.new(1, -24, 0, 16)
	t2.Position = UDim2.fromOffset(14, 42)
	t2.BackgroundTransparency = 1
	t2.Text = "Licencia · se guarda automaticamente"
	t2.Font = Enum.Font.Gotham
	t2.TextSize = 12
	t2.TextColor3 = Color3.fromRGB(130, 140, 160)
	t2.TextXAlignment = Enum.TextXAlignment.Left
	t2.Parent = box

	local input = Instance.new("TextBox")
	input.Size = UDim2.new(1, -28, 0, 40)
	input.Position = UDim2.fromOffset(14, 70)
	input.BackgroundColor3 = Color3.fromRGB(24, 28, 38)
	input.PlaceholderText = "Ingresa tu licencia..."
	input.Text = ""
	input.Font = Enum.Font.Gotham
	input.TextSize = 14
	input.TextColor3 = Color3.new(1, 1, 1)
	input.ClearTextOnFocus = false
	input.Parent = box
	Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

	local err = Instance.new("TextLabel")
	err.Size = UDim2.new(1, -28, 0, 14)
	err.Position = UDim2.fromOffset(14, 116)
	err.BackgroundTransparency = 1
	err.Text = ""
	err.Font = Enum.Font.Gotham
	err.TextSize = 11
	err.TextColor3 = Color3.fromRGB(255, 100, 120)
	err.TextXAlignment = Enum.TextXAlignment.Left
	err.Parent = box

	local go = Instance.new("TextButton")
	go.Size = UDim2.new(1, -28, 0, 38)
	go.Position = UDim2.fromOffset(14, 136)
	go.BackgroundColor3 = Color3.fromRGB(90, 80, 220)
	go.Text = "Desbloquear"
	go.Font = Enum.Font.GothamBold
	go.TextSize = 14
	go.TextColor3 = Color3.new(1, 1, 1)
	go.AutoButtonColor = false
	go.Parent = box
	Instance.new("UICorner", go).CornerRadius = UDim.new(0, 8)

	local passed, bind = false, Instance.new("BindableEvent")
	local function try()
		local k = _nk(input.Text)
		if VALID_KEYS[k] then
			_save(k)
			passed = true
			err.Text = "OK"
			err.TextColor3 = Color3.fromRGB(80, 220, 140)
			task.wait(0.15)
			gate:Destroy()
			bind:Fire()
		else
			err.Text = "Licencia invalida"
			err.TextColor3 = Color3.fromRGB(255, 100, 120)
		end
	end
	go.MouseButton1Click:Connect(try)
	input.FocusLost:Connect(function(enter)
		if enter then try() end
	end)
	bind.Event:Wait()
	if not passed then return end
end

local LOGS = { lines = {}, max = 80 }
local function log(msg)
	local line = os.date("%H:%M:%S") .. " · " .. tostring(msg)
	LOGS.lines[#LOGS.lines + 1] = line
	if #LOGS.lines > LOGS.max then
		table.remove(LOGS.lines, 1)
	end
	print("[LV]", msg)
end

-- Contador de usos del script (solo quien ejecuta el hub)
local USER_STATS = { total = 0, session = os.clock(), pinged = false }
task.spawn(function()
	task.wait(1.5)
	local ok, body = pcall(function()
		return game:HttpGet("https://api.countapi.xyz/hit/luau-vanguard/hub-v123")
	end)
	if ok and type(body) == "string" then
		local n = tonumber(body:match('"value"%s*:%s*(%d+)'))
		if n then
			USER_STATS.total = n
			USER_STATS.pinged = true
			if log then log("script users (total hits)=" .. tostring(n)) end
		end
	end
end)
local function refreshUserCount()
	local ok, body = pcall(function()
		return game:HttpGet("https://api.countapi.xyz/get/luau-vanguard/hub-v123")
	end)
	if ok and type(body) == "string" then
		local n = tonumber(body:match('"value"%s*:%s*(%d+)'))
		if n then USER_STATS.total = n; USER_STATS.pinged = true; return n end
	end
	return USER_STATS.total
end


local conns = {}
local function C(sig, fn)
	local ok, c = pcall(function() return sig:Connect(fn) end)
	if ok and c then conns[#conns + 1] = c end
	return c
end

local function safeParent(inst)
	pcall(function()
		if gethui then inst.Parent = gethui() else inst.Parent = CoreGui end
	end)
	if not inst.Parent then inst.Parent = lp:WaitForChild("PlayerGui") end
end

local ESP = { hl = false, box = false, pulse = true, name = false, color = Color3.fromRGB(120, 180, 255), streamer = true, range = 500 }
local TRIGGER = { on = false, delay = 0, last = 0, aim = true, macroTool1 = false, autoMouse = false, mouseSmooth = 0.35, wallcheck = true }
local MOVE = { speed = false, speedVal = 28, infJump = false, noclip = false, jump = false, jumpVal = 50, fly = false, flySpeed = 60, silent = true, baseSpeed = 16 }
local VIS = { fullbright = false, fov = 70, nofog = false }
local UTIL = { antiafk = false, autores = false }
local KILLALL = { running = false, tweenTime = 5, clicks = 10, clickDelay = 0.08 }
local AUTOPATH = {
	on = false,
	last = 0,
	interval = 0.4,
	lastPath = 0,
	waypoints = {},
	wpIndex = 1,
	camp = {}, -- [player] = { pos, t, still }
	coverCF = nil,
	mode = "chase", -- chase | cover
	stuckT = 0,
	lastPos = nil,
}
local QUEUE = {
	on = false,
	mode = "2v2", -- 1v1 | 2v2 | 3v3 | 4v4 | 5v5 | any
	last = 0,
	interval = 0.55,
	waypoints = {},
	wpIndex = 1,
	lastPath = 0,
	stuckT = 0,
	lastPos = nil,
}

local savedLight = {}
local LOCK_T1, LOCK_T2 = nil, nil

local enemyIds, enemyNames, allyIds, allyNames = {}, {}, {}, {}
local haveTeams = false

local function norm(e)
	local t = typeof(e)
	if t == "number" then return e end
	if t == "string" then return tonumber(e), e end
	if t == "Instance" then
		if e:IsA("Player") then return e.UserId, e.Name end
		return nil, e.Name
	end
	if t == "table" then
		local id = e.UserId or e.userId or e.Id or e.id
		local nm = e.Name or e.name or e.Username
		if type(id) == "string" then id = tonumber(id) end
		return id, nm
	end
end

local function collect(list, ids, names)
	if type(list) ~= "table" then return end
	for k, v in pairs(list) do
		local id, nm = v == true and norm(k) or norm(v)
		if type(id) == "number" then ids[id] = true end
		if type(nm) == "string" then names[nm] = true end
	end
end

local function onDuelState(kind, data)
	if kind ~= "Match" or type(data) ~= "table" then return end
	local my, teams = data.YourTeam, data.Teams
	if not my or type(teams) ~= "table" then return end
	table.clear(enemyIds); table.clear(enemyNames)
	table.clear(allyIds); table.clear(allyNames)
	for key, team in pairs(teams) do
		if type(team) == "table" then
			if key == my then collect(team.Players, allyIds, allyNames)
			else collect(team.Players, enemyIds, enemyNames) end
		end
	end
	haveTeams = false
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and (enemyIds[plr.UserId] or enemyNames[plr.Name] or allyIds[plr.UserId] or allyNames[plr.Name]) then
			haveTeams = true
			break
		end
	end
end

task.spawn(function()
	local net = RS:WaitForChild("DuelNet", 12)
	local ev = net and net:WaitForChild("DuelState", 12)
	if ev then C(ev.OnClientEvent, function(kind, data) pcall(onDuelState, kind, data) end) end
end)

local function isEnemy(plr)
	if not plr or plr == lp then return false end
	if enemyIds[plr.UserId] or enemyNames[plr.Name] then return true end
	if allyIds[plr.UserId] or allyNames[plr.Name] then return false end
	if haveTeams then return false end
	local mid = lp:GetAttribute("DuelMatchId")
	return mid ~= nil and mid ~= "" and plr:GetAttribute("DuelMatchId") == mid
end

local function enPartida()
	return lp:GetAttribute("DuelStatus") == "IN_MATCH"
end

local function getEnemies()
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and isEnemy(plr) then
			local ch = plr.Character
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and hrp then list[#list + 1] = plr end
		end
	end
	return list
end

local function getTools()
	local list, seen = {}, {}
	local function add(c)
		if not c then return end
		for _, t in ipairs(c:GetChildren()) do
			if t:IsA("Tool") and not seen[t] then
				seen[t] = true
				list[#list + 1] = t
			end
		end
	end
	add(lp:FindFirstChild("Backpack"))
	if lp.Character then add(lp.Character) end
	table.sort(list, function(a, b) return a.Name:lower() < b.Name:lower() end)
	return list
end

local function lockSlots()
	if LOCK_T1 and LOCK_T2 then return end
	local tools = getTools()
	if #tools >= 2 then
		LOCK_T1, LOCK_T2 = tools[1].Name, tools[2].Name
		log("Tools T1=" .. tostring(LOCK_T1) .. " T2=" .. tostring(LOCK_T2))
	elseif #tools == 1 and not LOCK_T1 then
		LOCK_T1 = tools[1].Name
	end
end

local function getEquipped()
	local ch = lp.Character
	if not ch then return nil end
	for _, c in ipairs(ch:GetChildren()) do
		if c:IsA("Tool") then return c end
	end
end

local function canCombat()
	lockSlots()
	local eq = getEquipped()
	if not eq or not LOCK_T2 then return false end
	if LOCK_T1 and eq.Name == LOCK_T1 then return false end
	return eq.Name == LOCK_T2
end

local holder = Instance.new("Folder")
holder.Name = "VG_ESP"
safeParent(holder)

local boxGui = Instance.new("ScreenGui")
boxGui.Name = "VG_Boxes"
boxGui.IgnoreGuiInset = true
boxGui.ResetOnSpawn = false
boxGui.DisplayOrder = 998
safeParent(boxGui)

local objs, drawings = {}, {}

local function clearDraw(plr)
	local d = drawings[plr]
	if not d then return end
	for _, x in pairs(d) do pcall(function() if x.Remove then x:Remove() else x.Visible = false end end) end
	drawings[plr] = nil
end

local function getDraw(plr)
	if drawings[plr] then return drawings[plr] end
	if not (Drawing and Drawing.new) then return nil end
	local d = {}
	pcall(function()
		d.box = Drawing.new("Square")
		d.box.Thickness = 1.5
		d.box.Filled = false
		d.box.Visible = false
		d.text = Drawing.new("Text")
		d.text.Size = 13
		d.text.Center = true
		d.text.Outline = true
		d.text.Visible = false
	end)
	drawings[plr] = d
	return d
end

local function getObj(plr)
	if objs[plr] then return objs[plr] end
	local hl = Instance.new("Highlight")
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Enabled = false
	hl.Parent = holder
	local box = Instance.new("Frame")
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.Visible = false
	box.Parent = boxGui
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.5
	stroke.Parent = box
	local bill = Instance.new("BillboardGui")
	bill.AlwaysOnTop = true
	bill.Size = UDim2.fromOffset(140, 20)
	bill.StudsOffset = Vector3.new(0, 3.2, 0)
	bill.Enabled = false
	bill.Parent = holder
	local nameL = Instance.new("TextLabel")
	nameL.Size = UDim2.fromScale(1, 1)
	nameL.BackgroundTransparency = 1
	nameL.Font = Enum.Font.GothamBold
	nameL.TextSize = 12
	nameL.TextColor3 = Color3.new(1, 1, 1)
	nameL.TextStrokeTransparency = 0.4
	nameL.Parent = bill
	objs[plr] = { hl = hl, box = box, stroke = stroke, bill = bill, nameL = nameL }
	return objs[plr]
end

C(Players.PlayerRemoving, function(plr)
	local o = objs[plr]
	if o then
		pcall(function() o.hl:Destroy() end)
		pcall(function() o.box:Destroy() end)
		pcall(function() o.bill:Destroy() end)
		objs[plr] = nil
	end
	clearDraw(plr)
end)

local function boxBounds(cam, ch)
	local ok, cf, size = pcall(function() return ch:GetBoundingBox() end)
	if not ok or not cf then return end
	local hx, hy, hz = size.X / 2, size.Y / 2, size.Z / 2
	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local any = false
	for _, sx in ipairs({ -1, 1 }) do
		for _, sy in ipairs({ -1, 1 }) do
			for _, sz in ipairs({ -1, 1 }) do
				local p = cam:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(hx * sx, hy * sy, hz * sz)))
				if p.Z > 0 then
					any = true
					minX = math.min(minX, p.X); minY = math.min(minY, p.Y)
					maxX = math.max(maxX, p.X); maxY = math.max(maxY, p.Y)
				end
			end
		end
	end
	if any then return minX, minY, maxX, maxY end
end

local t = 0
C(RunService.RenderStepped, function(dt)
	t += dt
	local cam = workspace.CurrentCamera
	if not cam or not (ESP.hl or ESP.box or ESP.name) or not enPartida() then
		for _, o in pairs(objs) do o.hl.Enabled = false; o.box.Visible = false; o.bill.Enabled = false end
		for plr in pairs(drawings) do
			local d = drawings[plr]
			if d then if d.box then d.box.Visible = false end if d.text then d.text.Visible = false end end
		end
		return
	end
	local useDrawing = ESP.streamer and Drawing and Drawing.new
	boxGui.Enabled = not useDrawing
	local seen = {}
	local myHRP = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	local pulse = (math.sin(t * 3) + 1) / 2
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and isEnemy(plr) then
			local ch = plr.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			local head = ch and ch:FindFirstChild("Head")
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				seen[plr] = true
				local o = getObj(plr)
				local x1, y1, x2, y2 = boxBounds(cam, ch)
				local dist = myHRP and math.floor((hrp.Position - myHRP.Position).Magnitude) or 0
				if useDrawing then
					o.hl.Enabled = false; o.box.Visible = false; o.bill.Enabled = false
					local d = getDraw(plr)
					if d then
						if (ESP.box or ESP.hl) and x1 and d.box then
							d.box.Visible = true
							d.box.Position = Vector2.new(x1, y1)
							d.box.Size = Vector2.new(x2 - x1, y2 - y1)
							d.box.Color = ESP.color
							d.box.Transparency = ESP.pulse and (0.1 + pulse * 0.25) or 0
						elseif d.box then d.box.Visible = false end
						if ESP.name and x1 and d.text then
							d.text.Visible = true
							d.text.Position = Vector2.new((x1 + x2) / 2, y1 - 14)
							d.text.Text = plr.Name .. " · " .. dist .. "m"
							d.text.Color = ESP.color
						elseif d.text then d.text.Visible = false end
					end
				else
					clearDraw(plr)
					if ESP.hl then
						o.hl.Adornee = ch
						o.hl.FillColor = ESP.color
						o.hl.OutlineColor = ESP.color
						o.hl.FillTransparency = 0.55
						o.hl.OutlineTransparency = ESP.pulse and (0.1 + pulse * 0.2) or 0
						o.hl.Enabled = true
					else o.hl.Enabled = false end
					if ESP.box and x1 then
						o.box.Position = UDim2.fromOffset(x1, y1)
						o.box.Size = UDim2.fromOffset(x2 - x1, y2 - y1)
						o.stroke.Color = ESP.color
						o.box.Visible = true
					else o.box.Visible = false end
					if ESP.name and head then
						o.bill.Adornee = head
						o.bill.Enabled = true
						o.nameL.Text = plr.Name .. " · " .. dist .. "m"
						o.nameL.TextColor3 = ESP.color
					else o.bill.Enabled = false end
				end
			end
		end
	end
	for plr, o in pairs(objs) do
		if not seen[plr] then
			o.hl.Enabled = false; o.box.Visible = false; o.bill.Enabled = false
			local d = drawings[plr]
			if d then if d.box then d.box.Visible = false end if d.text then d.text.Visible = false end end
		end
	end
end)

local PARTS = {
	"Head", "UpperTorso", "LowerTorso", "Torso", "HumanoidRootPart",
	"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
	"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
}

local function closestPart(ch)
	if not ch then return end
	local cam = workspace.CurrentCamera
	if not cam then return end
	local origin = cam.CFrame.Position
	local best, bestD = nil, math.huge
	for _, n in ipairs(PARTS) do
		local p = ch:FindFirstChild(n)
		if p and p:IsA("BasePart") then
			local d = (p.Position - origin).Magnitude
			if d < bestD then best, bestD = p, d end
		end
	end
	return best or ch:FindFirstChildWhichIsA("BasePart", true)
end

local function canSee(part)
	if not part then return false end
	if not TRIGGER.wallcheck then return true end
	local cam = workspace.CurrentCamera
	if not cam then return false end
	local origin = cam.CFrame.Position
	local dir = part.Position - origin
	local dist = dir.Magnitude
	if dist < 0.1 then return true end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local model = part:FindFirstAncestorOfClass("Model")
	params.FilterDescendantsInstances = { lp.Character, cam, model }
	params.IgnoreWater = true
	local hit = workspace:Raycast(origin, dir.Unit * dist, params)
	if not hit then return true end
	local hm = hit.Instance:FindFirstAncestorOfClass("Model")
	return hm and model and hm == model
end

local function playerFromPart(part)
	if not part then return end
	local m = part:FindFirstAncestorOfClass("Model")
	return m and Players:GetPlayerFromCharacter(m)
end

local function hardAim(part)
	local cam = workspace.CurrentCamera
	if cam and part then
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position)
	end
end

local function closestEnemyPart()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local center = cam.ViewportSize / 2
	local bestPlr, bestPart, bestD = nil, nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= lp and isEnemy(plr) then
			local ch = plr.Character
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local part = closestPart(ch)
				if part and canSee(part) then
					local sp, on = cam:WorldToViewportPoint(part.Position)
					if on and sp.Z > 0 then
						local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
						if d < bestD then bestD, bestPlr, bestPart = d, plr, part end
					end
				end
			end
		end
	end
	return bestPlr, bestPart
end

local function cursorEnemy()
	local mouse = lp:GetMouse()
	if mouse.Target then
		local plr = playerFromPart(mouse.Target)
		if plr and isEnemy(plr) then
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local part = closestPart(plr.Character) or mouse.Target
				if canSee(part) then return plr, part end
			end
		end
	end
	local cam = workspace.CurrentCamera
	if not cam then return end
	local pos = UIS:GetMouseLocation()
	local ray = cam:ViewportPointToRay(pos.X, pos.Y)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { lp.Character }
	local hit = workspace:Raycast(ray.Origin, ray.Direction * 1e4, params)
	if hit then
		local plr = playerFromPart(hit.Instance)
		if plr and isEnemy(plr) then
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local part = closestPart(plr.Character) or hit.Instance
				if canSee(part) then return plr, part end
			end
		end
	end
end

local function moveMouseTo(part)
	local cam = workspace.CurrentCamera
	if not cam or not part then return end
	local sp, on = cam:WorldToViewportPoint(part.Position)
	if not on or sp.Z <= 0 then return end
	local m = UIS:GetMouseLocation()
	local delta = (Vector2.new(sp.X, sp.Y) - m) * math.clamp(TRIGGER.mouseSmooth, 0.05, 1)
	pcall(function()
		if mousemoverel then mousemoverel(delta.X, delta.Y)
		elseif mousemoveabs then mousemoveabs(m.X + delta.X, m.Y + delta.Y) end
	end)
end

local function click()
	pcall(function()
		if mouse1click then mouse1click() return end
		if mouse1press and mouse1release then
			mouse1press(); task.wait(0.012); mouse1release(); return
		end
		local m = UIS:GetMouseLocation()
		VIM:SendMouseButtonEvent(m.X, m.Y, 0, true, game, 1)
		task.wait(0.012)
		VIM:SendMouseButtonEvent(m.X, m.Y, 0, false, game, 1)
	end)
end

local function equipByName(name)
	if not name then return end
	local tool
	for _, t in ipairs(getTools()) do
		if t.Name == name then tool = t break end
	end
	if not tool then return end
	local ch = lp.Character
	if not ch then return end
	if tool.Parent == ch then return end
	local hum = ch:FindFirstChildOfClass("Humanoid")
	if hum then pcall(function() hum:EquipTool(tool) end)
	else pcall(function() tool.Parent = ch end) end
end

local function equipTool1()
	lockSlots()
	equipByName(LOCK_T1)
	if not LOCK_T1 then
		local tools = getTools()
		if tools[1] then equipByName(tools[1].Name) end
	end
end

local function equipTool2()
	lockSlots()
	equipByName(LOCK_T2)
	if not LOCK_T2 then
		local tools = getTools()
		if tools[2] then equipByName(tools[2].Name)
		elseif tools[1] then equipByName(tools[1].Name) end
	end
end

C(RunService.RenderStepped, function()
	if KILLALL.running or not enPartida() then return end
	if not canCombat() then return end

	if TRIGGER.autoMouse then
		local _, part = closestEnemyPart()
		if part then moveMouseTo(part) end
	end

	if not TRIGGER.on then return end
	local now = os.clock()
	if now - TRIGGER.last < TRIGGER.delay then return end

	local enemy, part = cursorEnemy()
	if not enemy or not part then return end

	TRIGGER.last = now
	if TRIGGER.macroTool1 then equipTool1() end
	if TRIGGER.aim and not TRIGGER.autoMouse then hardAim(part) end
	click()
end)

-- Auto path avanzado: pathfinding, esquiva paredes, anti-camp
local function apRay(from, to, ignore)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = ignore or { lp.Character }
	params.IgnoreWater = true
	local dir = to - from
	local dist = dir.Magnitude
	if dist < 0.05 then return nil end
	return workspace:Raycast(from, dir.Unit * dist, params)
end

local function apHasLOS(a, b)
	local hit = apRay(a + Vector3.new(0, 2, 0), b + Vector3.new(0, 2, 0), { lp.Character })
	return hit == nil
end

local function apUpdateCamp(plr, hrp)
	local now = os.clock()
	local c = AUTOPATH.camp[plr]
	if not c then
		AUTOPATH.camp[plr] = { pos = hrp.Position, t = now, still = 0 }
		return false
	end
	local moved = (hrp.Position - c.pos).Magnitude
	if moved < 3.5 then
		c.still = c.still + (now - c.t)
	else
		c.still = 0
		c.pos = hrp.Position
	end
	c.t = now
	return c.still >= 2.2 -- campeando ~2.2s quieto
end

local function apFindCover(myPos, enemyPos)
	-- busca muro entre yo y el enemigo / lateral para peeker
	local away = (myPos - enemyPos)
	if away.Magnitude < 1 then away = Vector3.new(1, 0, 0) else away = away.Unit end
	local right = Vector3.new(-away.Z, 0, away.X)
	local candidates = {}
	for _, side in ipairs({ right, -right, away, (away + right).Unit, (away - right).Unit }) do
		for dist = 6, 18, 4 do
			local probe = enemyPos + side * dist + Vector3.new(0, 2, 0)
			local hit = apRay(enemyPos + Vector3.new(0, 2, 0), probe, { lp.Character })
			if hit and hit.Normal then
				-- punto detras del muro (lado contrario al enemigo)
				local cover = hit.Position + hit.Normal * 3.2
				cover = Vector3.new(cover.X, myPos.Y, cover.Z)
				-- validar que desde cover NO hay LOS al enemigo
				if not apHasLOS(cover, enemyPos) then
					local md = (cover - myPos).Magnitude
					candidates[#candidates + 1] = { pos = cover, score = md }
				end
			end
		end
	end
	table.sort(candidates, function(a, b) return a.score < b.score end)
	return candidates[1] and candidates[1].pos or nil
end

local function apComputePath(from, to)
	local path = PathfindingService:CreatePath({
		AgentRadius = 2,
		AgentHeight = 5,
		AgentCanJump = true,
		WaypointSpacing = 4,
		Costs = { Water = 20 },
	})
	local ok = pcall(function()
		path:ComputeAsync(from, to)
	end)
	if not ok or path.Status ~= Enum.PathStatus.Success then
		return nil
	end
	return path:GetWaypoints()
end

C(RunService.Heartbeat, function()
	if not AUTOPATH.on or KILLALL.running then return end
	if not enPartida() then return end

	local now = os.clock()
	local ch = lp.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local myHRP = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hum or not myHRP or hum.Health <= 0 then return end

	-- stuck detection (sin tocar velocidad)
	if AUTOPATH.lastPos then
		if (myHRP.Position - AUTOPATH.lastPos).Magnitude < 0.6 then
			AUTOPATH.stuckT = AUTOPATH.stuckT + 0.03
		else
			AUTOPATH.stuckT = 0
		end
	end
	AUTOPATH.lastPos = myHRP.Position

	-- elegir enemigo
	local bestPlr, bestHRP, bestD = nil, nil, math.huge
	for _, plr in ipairs(getEnemies()) do
		local eHRP = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
		local eHum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		if eHRP and eHum and eHum.Health > 0 then
			local d = (eHRP.Position - myHRP.Position).Magnitude
			if d < bestD then bestD, bestPlr, bestHRP = d, plr, eHRP end
		end
	end
	if not bestHRP then return end

	local camping = apUpdateCamp(bestPlr, bestHRP)
	local goal = bestHRP.Position

	-- si el enemigo campea y me puede ver / estoy cerca -> cubrirme
	if camping and bestD < 55 then
		local los = apHasLOS(myHRP.Position, bestHRP.Position)
		if los or AUTOPATH.mode == "cover" then
			AUTOPATH.mode = "cover"
			if not AUTOPATH.coverCF or (now - AUTOPATH.lastPath) > 1.8 then
				local cover = apFindCover(myHRP.Position, bestHRP.Position)
				if cover then
					AUTOPATH.coverCF = cover
					goal = cover
				else
					-- fallback: lateral al enemigo
					local away = (myHRP.Position - bestHRP.Position)
					local right = Vector3.new(-away.Z, 0, away.X)
					if right.Magnitude > 0.1 then right = right.Unit end
					goal = bestHRP.Position + right * 10
					AUTOPATH.coverCF = goal
				end
			else
				goal = AUTOPATH.coverCF
			end
			-- si ya estoy en cover y el enemigo se mueve mucho, volver a chase
			if (myHRP.Position - goal).Magnitude < 4 and not apHasLOS(myHRP.Position, bestHRP.Position) then
				-- hold cover: micro peek no necesario, quedarse
				if camping then
					pcall(function() hum:MoveTo(myHRP.Position) end)
					return
				end
			end
		end
	else
		AUTOPATH.mode = "chase"
		AUTOPATH.coverCF = nil
		goal = bestHRP.Position
	end

	-- seguir waypoints o recalcular path
	local needPath = (#AUTOPATH.waypoints == 0)
		or (now - AUTOPATH.lastPath > 1.2)
		or AUTOPATH.stuckT > 1.1
		or AUTOPATH.wpIndex > #AUTOPATH.waypoints

	if needPath and (now - AUTOPATH.last >= AUTOPATH.interval) then
		AUTOPATH.last = now
		AUTOPATH.lastPath = now
		AUTOPATH.stuckT = 0
		local wps = apComputePath(myHRP.Position, goal)
		if wps and #wps > 0 then
			AUTOPATH.waypoints = wps
			AUTOPATH.wpIndex = 2 -- 1 es start
		else
			AUTOPATH.waypoints = {}
			-- fallback directo si path falla (sin cambiar speed)
			pcall(function() hum:MoveTo(goal) end)
			return
		end
	end

	-- Tool logic: lejos/persecucion = Tool 2 · muy cerca = Tool 1 + click
	local distEnemy = (bestHRP.Position - myHRP.Position).Magnitude
	if distEnemy <= 8 then
		equipTool1()
		if TRIGGER.aim then
			local part = closestPart(bestPlr.Character)
			if part then hardAim(part) end
		end
		click()
	else
		equipTool2()
	end

	local wp = AUTOPATH.waypoints[AUTOPATH.wpIndex]
	if wp then
		if wp.Action == Enum.PathWaypointAction.Jump then
			pcall(function() hum.Jump = true end)
		end
		pcall(function() hum:MoveTo(wp.Position) end)
		if (myHRP.Position - wp.Position).Magnitude < 3.5 then
			AUTOPATH.wpIndex = AUTOPATH.wpIndex + 1
		end
	end
end)

local function doKillAll()
	if KILLALL.running or not enPartida() then return end
	KILLALL.running = true
	log("KillAll start")
	task.spawn(function()
		for _, plr in ipairs(getEnemies()) do
			if not KILLALL.running or not enPartida() then break end
			local eHRP = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			local eHum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			local myHRP = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
			local myHum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			if eHRP and eHum and eHum.Health > 0 and myHRP and myHum and myHum.Health > 0 then
				local tw = TweenService:Create(myHRP, TweenInfo.new(KILLALL.tweenTime, Enum.EasingStyle.Linear), {
					CFrame = eHRP.CFrame * CFrame.new(0, 0, 2.5)
				})
				tw:Play(); tw.Completed:Wait()
				if not KILLALL.running then break end
				equipTool1()
				task.wait(0.12)
				for _ = 1, KILLALL.clicks do
					if not KILLALL.running then break end
					local still = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
					if not still or still.Health <= 0 then break end
					local eh = plr.Character:FindFirstChild("HumanoidRootPart")
					if eh and myHRP then pcall(function() myHRP.CFrame = eh.CFrame * CFrame.new(0, 0, 2) end) end
					local part = closestPart(plr.Character)
					if part and TRIGGER.aim then hardAim(part) end
					equipTool1()
					click()
					task.wait(KILLALL.clickDelay)
				end
				task.wait(0.15)
			end
		end
		KILLALL.running = false
	end)
end

UIS.JumpRequest:Connect(function()
	if not MOVE.infJump then return end
	local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

local flyBV, flyBG, speedBV
local function destroyBV()
	if flyBV then pcall(function() flyBV:Destroy() end) flyBV = nil end
	if flyBG then pcall(function() flyBG:Destroy() end) flyBG = nil end
	if speedBV then pcall(function() speedBV:Destroy() end) speedBV = nil end
end

local function setFly(on)
	MOVE.fly = on
	if flyBV then pcall(function() flyBV:Destroy() end) flyBV = nil end
	if flyBG then pcall(function() flyBG:Destroy() end) flyBG = nil end
	local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
	if not on or not hrp then
		-- no tocar PlatformStand agresivo al apagar si silent
		return
	end
	-- fly silencioso: BodyVelocity, sin PlatformStand (menos flag)
	flyBV = Instance.new("BodyVelocity")
	flyBV.Name = "LV_F"
	flyBV.MaxForce = Vector3.new(6e4, 6e4, 6e4)
	flyBV.Velocity = Vector3.zero
	flyBV.Parent = hrp
	flyBG = Instance.new("BodyGyro")
	flyBG.Name = "LV_G"
	flyBG.MaxTorque = Vector3.new(4e4, 4e4, 4e4)
	flyBG.P = 3e3
	flyBG.Parent = hrp
end

C(RunService.Heartbeat, function()
	local ch = lp.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end

	-- SPEED silencioso: empuje con BodyVelocity, NO escribe WalkSpeed
	if MOVE.speed and MOVE.silent then
		if not speedBV or speedBV.Parent ~= hrp then
			if speedBV then pcall(function() speedBV:Destroy() end) end
			speedBV = Instance.new("BodyVelocity")
			speedBV.Name = "LV_S"
			speedBV.MaxForce = Vector3.new(4e4, 0, 4e4)
			speedBV.Parent = hrp
		end
		local move = hum.MoveDirection
		if move.Magnitude > 0.05 then
			local boost = math.max(MOVE.speedVal - (MOVE.baseSpeed or 16), 0)
			speedBV.Velocity = Vector3.new(move.Unit.X * boost * 1.15, 0, move.Unit.Z * boost * 1.15)
		else
			speedBV.Velocity = Vector3.zero
		end
	else
		if speedBV then pcall(function() speedBV:Destroy() end) speedBV = nil end
		-- fallback no silent solo si el usuario desactiva silent (no recomendado)
		if MOVE.speed and not MOVE.silent then
			hum.WalkSpeed = MOVE.speedVal
		end
	end

	if MOVE.jump and not MOVE.silent then
		hum.UseJumpPower = true
		hum.JumpPower = MOVE.jumpVal
	end

	if MOVE.noclip then
		for _, part in ipairs(ch:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end

	if MOVE.fly and flyBV and flyBV.Parent then
		local cam = workspace.CurrentCamera
		local dir = Vector3.zero
		local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir += look end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= look end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= right end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir += right end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
		flyBV.Velocity = dir.Magnitude > 0 and dir.Unit * MOVE.flySpeed or Vector3.zero
		if flyBG then flyBG.CFrame = cam.CFrame end
	end
end)

local function setFullbright(on)
	VIS.fullbright = on
	if on then
		savedLight.Brightness = Lighting.Brightness
		savedLight.ClockTime = Lighting.ClockTime
		savedLight.FogEnd = Lighting.FogEnd
		savedLight.GlobalShadows = Lighting.GlobalShadows
		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.FogEnd = 1e6
		Lighting.GlobalShadows = false
	else
		if savedLight.Brightness then Lighting.Brightness = savedLight.Brightness end
		if savedLight.ClockTime then Lighting.ClockTime = savedLight.ClockTime end
		if savedLight.FogEnd then Lighting.FogEnd = savedLight.FogEnd end
		if savedLight.GlobalShadows ~= nil then Lighting.GlobalShadows = savedLight.GlobalShadows end
	end
end


-- ===== QUEUE / LOBBY AUTO PATH (TeleportZones) =====
local QCACHE = { pads = {}, t = 0 }

local function qModeSize()
	local m = (QUEUE.mode or "2v2"):lower()
	local n = tonumber(m:match("^(%d+)v"))
	return n -- 1,2,3,4,5 or nil for any
end

local function qRefreshPads()
	local now = os.clock()
	if now - QCACHE.t < 2.5 and #QCACHE.pads > 0 then
		return QCACHE.pads
	end
	QCACHE.t = now
	local pads = {}

	local root = workspace:FindFirstChild("TeleportZones")
	if root then
		for _, zone in ipairs(root:GetChildren()) do
			-- ZonePart directo o dentro de Zone1 / subcarpetas
			local function consider(container, label)
				local zp = container:FindFirstChild("ZonePart")
					or container:FindFirstChildWhichIsA("BasePart")
				if not zp or not zp:IsA("BasePart") then
					for _, d in ipairs(container:GetDescendants()) do
						if d.Name == "ZonePart" and d:IsA("BasePart") then
							zp = d
							break
						end
					end
				end
				if zp and zp:IsA("BasePart") then
					local maxPlayers = nil
					-- PlayersInZone folder size / IntValue hints
					local piv = container:FindFirstChild("PlayersInZone")
					local maxV = container:FindFirstChild("MaxPlayers")
						or container:FindFirstChild("Capacity")
						or (piv and piv:FindFirstChild("Max"))
					if maxV and maxV:IsA("ValueBase") then
						maxPlayers = tonumber(maxV.Value)
					end
					-- nombre MainZone2 / Zone1 → pista debil
					local nameL = (label or container.Name):lower()
					local num = tonumber(nameL:match("(%d+)"))
					pads[#pads + 1] = {
						part = zp,
						name = label or container.Name,
						max = maxPlayers or num,
						prompt = container:FindFirstChildWhichIsA("ProximityPrompt", true),
					}
				end
			end

			consider(zone, zone.Name)
			for _, sub in ipairs(zone:GetChildren()) do
				if sub:IsA("Folder") or sub:IsA("Model") then
					if sub:FindFirstChild("ZonePart") or sub.Name:lower():find("zone") then
						consider(sub, zone.Name .. "/" .. sub.Name)
					end
				end
			end
		end
	end

	-- fallback nombres sueltos
	if #pads == 0 then
		for _, key in ipairs({ "CirculoDuelo", "1v1", "2v2", "3v3", "4v4", "5v5" }) do
			local obj = workspace:FindFirstChild(key, true)
			if obj then
				local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true)
				if part then
					pads[#pads + 1] = { part = part, name = obj.Name, max = tonumber(key:match("(%d+)")) }
				end
			end
		end
	end

	QCACHE.pads = pads
	return pads
end

local function qPickPad(hrp)
	local pads = qRefreshPads()
	if #pads == 0 then return nil end
	local want = qModeSize() -- nil = any
	local best, bestScore = nil, -1e9
	for _, pad in ipairs(pads) do
		local score = 0
		if want and pad.max then
			if pad.max == want then score = score + 100
			elseif math.abs(pad.max - want) == 0 then score = score + 100
			else score = score - math.abs(pad.max - want) * 8
			end
		elseif want and not pad.max then
			score = score + 5
		else
			score = score + 10
		end
		local d = (pad.part.Position - hrp.Position).Magnitude
		score = score - d * 0.04
		if score > bestScore then
			bestScore = score
			best = pad
		end
	end
	return best
end

local function qClickMode()
	local pg = lp:FindFirstChild("PlayerGui")
	if not pg then return end
	local want = (QUEUE.mode or "any"):lower()
	for _, gui in ipairs(pg:GetDescendants()) do
		if gui:IsA("TextButton") or gui:IsA("ImageButton") then
			if gui.Visible then
				local txt = ""
				pcall(function() txt = (gui.Text or ""):lower() end)
				local name = gui.Name:lower()
				local hit = false
				if want == "any" then
					hit = txt:find("%dv%d") ~= nil or name:find("%dv%d") ~= nil
				else
					hit = txt:find(want, 1, true) ~= nil or name:find(want, 1, true) ~= nil
				end
				if hit then
					pcall(function() if firesignal then firesignal(gui.MouseButton1Click) end end)
					pcall(function() gui.MouseButton1Click:Fire() end)
				end
			end
		end
	end
end

C(RunService.Heartbeat, function()
	if not QUEUE.on then return end
	if enPartida() then return end
	if KILLALL.running then return end

	local now = os.clock()
	if now - QUEUE.last < 0.4 then return end
	QUEUE.last = now

	local ch = lp.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp or hum.Health <= 0 then return end

	local pad = qPickPad(hrp)
	if not pad or not pad.part then
		qClickMode()
		return
	end

	local dest = pad.part.Position + Vector3.new(0, 2, 0)
	local dist = (pad.part.Position - hrp.Position).Magnitude
	if dist > 5 then
		pcall(function() hum:MoveTo(pad.part.Position) end)
	else
		-- dentro de la zona: mantenerse + UI
		pcall(function() hum:MoveTo(pad.part.Position) end)
		qClickMode()
		if pad.prompt then
			pcall(function()
				if fireproximityprompt then fireproximityprompt(pad.prompt) end
			end)
		end
	end
end)


-- util: anti afk / auto respawn / fov
pcall(function()
	local vu = game:GetService("VirtualUser")
	C(lp.Idled, function()
		if not UTIL.antiafk then return end
		pcall(function()
			vu:CaptureController()
			vu:ClickButton2(Vector2.new())
		end)
	end)
end)

C(lp.CharacterAdded, function(ch)
	if UTIL.autores then return end
end)

task.spawn(function()
	while true do
		task.wait(0.8)
		if UTIL.autores then
			local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health <= 0 then
				pcall(function()
					if lp.Character then lp.Character:BreakJoints() end
				end)
			end
		end
		if VIS.fov and workspace.CurrentCamera then
			pcall(function()
				workspace.CurrentCamera.FieldOfView = VIS.fov
			end)
		end
		if VIS.nofog then
			pcall(function() Lighting.FogEnd = 1e6 end)
		end
	end
end)


-- ===== ADMIN FAKE GLOBAL UPDATE (solo odioafede4 ve el boton) =====
local function parentTop(gui)
	pcall(function()
		if gethui then gui.Parent = gethui() else gui.Parent = CoreGui end
	end)
	if not gui.Parent then gui.Parent = lp:WaitForChild("PlayerGui") end
	pcall(function() if protectgui then protectgui(gui) end end)
end

local function showResetScriptPopup()
	local g = Instance.new("ScreenGui")
	g.Name = "LV_ResetPrompt"
	g.IgnoreGuiInset = true
	g.ResetOnSpawn = false
	g.DisplayOrder = 1e7
	parentTop(g)

	local dim = Instance.new("Frame")
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.new(0, 0, 0)
	dim.BackgroundTransparency = 0.45
	dim.BorderSizePixel = 0
	dim.Parent = g

	local card = Instance.new("Frame")
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.Size = UDim2.fromOffset(360, 170)
	card.BackgroundColor3 = Color3.fromRGB(18, 14, 28)
	card.BorderSizePixel = 0
	card.Parent = g
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
	local st = Instance.new("UIStroke", card)
	st.Color = Color3.fromRGB(140, 100, 255)
	st.Thickness = 1.4

	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.Position = UDim2.fromOffset(18, 16)
	t.Size = UDim2.new(1, -36, 0, 28)
	t.Font = Enum.Font.GothamBold
	t.TextSize = 16
	t.TextColor3 = Color3.new(1, 1, 1)
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.Text = "Reinicia el script"
	t.Parent = card

	local d = Instance.new("TextLabel")
	d.BackgroundTransparency = 1
	d.Position = UDim2.fromOffset(18, 50)
	d.Size = UDim2.new(1, -36, 0, 50)
	d.Font = Enum.Font.Gotham
	d.TextSize = 13
	d.TextColor3 = Color3.fromRGB(180, 170, 200)
	d.TextXAlignment = Enum.TextXAlignment.Left
	d.TextYAlignment = Enum.TextYAlignment.Top
	d.TextWrapped = true
	d.Text = "La actualizacion termino. Cierra la UI por completo y vuelve a ejecutar el script."
	d.Parent = card

	local closeUI = Instance.new("TextButton")
	closeUI.Size = UDim2.fromOffset(150, 34)
	closeUI.Position = UDim2.new(0.5, -160, 1, -48)
	closeUI.BackgroundColor3 = Color3.fromRGB(90, 70, 200)
	closeUI.BorderSizePixel = 0
	closeUI.Font = Enum.Font.GothamBold
	closeUI.TextSize = 13
	closeUI.TextColor3 = Color3.new(1, 1, 1)
	closeUI.Text = "Cerrar UI completa"
	closeUI.Parent = card
	Instance.new("UICorner", closeUI).CornerRadius = UDim.new(0, 8)

	local okb = Instance.new("TextButton")
	okb.Size = UDim2.fromOffset(100, 34)
	okb.Position = UDim2.new(0.5, 20, 1, -48)
	okb.BackgroundColor3 = Color3.fromRGB(40, 36, 55)
	okb.BorderSizePixel = 0
	okb.Font = Enum.Font.GothamBold
	okb.TextSize = 13
	okb.TextColor3 = Color3.new(1, 1, 1)
	okb.Text = "OK"
	okb.Parent = card
	Instance.new("UICorner", okb).CornerRadius = UDim.new(0, 8)

	closeUI.MouseButton1Click:Connect(function()
		g:Destroy()
		if genv.__LUAU_VANGUARD_STOP then
			pcall(genv.__LUAU_VANGUARD_STOP)
		end
	end)
	okb.MouseButton1Click:Connect(function()
		g:Destroy()
	end)
end

local function showDownloadingFake()
	local g = Instance.new("ScreenGui")
	g.Name = "LV_Downloading"
	g.IgnoreGuiInset = true
	g.ResetOnSpawn = false
	g.DisplayOrder = 1e7
	parentTop(g)

	local dim = Instance.new("Frame")
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.new(0, 0, 0)
	dim.BackgroundTransparency = 0.4
	dim.BorderSizePixel = 0
	dim.Parent = g

	local card = Instance.new("Frame")
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.Size = UDim2.fromOffset(380, 150)
	card.BackgroundColor3 = Color3.fromRGB(16, 12, 26)
	card.BorderSizePixel = 0
	card.Parent = g
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
	local st = Instance.new("UIStroke", card)
	st.Color = Color3.fromRGB(140, 100, 255)
	st.Thickness = 1.4

	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.Position = UDim2.fromOffset(18, 16)
	t.Size = UDim2.new(1, -36, 0, 24)
	t.Font = Enum.Font.GothamBold
	t.TextSize = 16
	t.TextColor3 = Color3.new(1, 1, 1)
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.Text = "Descargando actualizacion..."
	t.Parent = card

	local sub = Instance.new("TextLabel")
	sub.BackgroundTransparency = 1
	sub.Position = UDim2.fromOffset(18, 44)
	sub.Size = UDim2.new(1, -36, 0, 20)
	sub.Font = Enum.Font.Gotham
	sub.TextSize = 12
	sub.TextColor3 = Color3.fromRGB(160, 150, 190)
	sub.TextXAlignment = Enum.TextXAlignment.Left
	sub.Text = "0 MB / 5120 MB"
	sub.Parent = card

	local barBg = Instance.new("Frame")
	barBg.Position = UDim2.fromOffset(18, 80)
	barBg.Size = UDim2.new(1, -36, 0, 12)
	barBg.BackgroundColor3 = Color3.fromRGB(30, 24, 45)
	barBg.BorderSizePixel = 0
	barBg.Parent = card
	Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(0, 0, 1, 0)
	bar.BackgroundColor3 = Color3.fromRGB(140, 100, 255)
	bar.BorderSizePixel = 0
	bar.Parent = barBg
	Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

	local pct = Instance.new("TextLabel")
	pct.BackgroundTransparency = 1
	pct.Position = UDim2.fromOffset(18, 100)
	pct.Size = UDim2.new(1, -36, 0, 20)
	pct.Font = Enum.Font.Gotham
	pct.TextSize = 12
	pct.TextColor3 = Color3.fromRGB(180, 170, 210)
	pct.TextXAlignment = Enum.TextXAlignment.Left
	pct.Text = "0%"
	pct.Parent = card

	-- fake progress ~6s, NO real download
	task.spawn(function()
		local total = 5120
		for i = 1, 40 do
			if not g.Parent then return end
			local p = i / 40
			bar.Size = UDim2.new(p, 0, 1, 0)
			local mb = math.floor(total * p)
			sub.Text = mb .. " MB / 5120 MB  ·  (solo visual)"
			pct.Text = math.floor(p * 100) .. "%"
			task.wait(0.15)
		end
		g:Destroy()
		showResetScriptPopup()
	end)
end

local function showUpdateAvailable()
	local g = Instance.new("ScreenGui")
	g.Name = "LV_UpdateAvailable"
	g.IgnoreGuiInset = true
	g.ResetOnSpawn = false
	g.DisplayOrder = 1e7
	parentTop(g)

	local dim = Instance.new("Frame")
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.new(0, 0, 0)
	dim.BackgroundTransparency = 0.5
	dim.BorderSizePixel = 0
	dim.Parent = g

	local card = Instance.new("Frame")
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.fromScale(0.5, 0.5)
	card.Size = UDim2.fromOffset(400, 200)
	card.BackgroundColor3 = Color3.fromRGB(20, 14, 32)
	card.BorderSizePixel = 0
	card.Parent = g
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)
	local st = Instance.new("UIStroke", card)
	st.Color = Color3.fromRGB(150, 100, 255)
	st.Thickness = 1.5

	local badge = Instance.new("TextLabel")
	badge.Position = UDim2.fromOffset(18, 16)
	badge.Size = UDim2.fromOffset(140, 22)
	badge.BackgroundColor3 = Color3.fromRGB(60, 40, 100)
	badge.Font = Enum.Font.GothamBold
	badge.TextSize = 11
	badge.TextColor3 = Color3.fromRGB(220, 200, 255)
	badge.Text = "UPDATE AVAILABLE"
	badge.Parent = card
	Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 6)

	local x = Instance.new("TextButton")
	x.Size = UDim2.fromOffset(28, 28)
	x.Position = UDim2.new(1, -40, 0, 12)
	x.BackgroundTransparency = 1
	x.Text = "X"
	x.Font = Enum.Font.GothamBold
	x.TextSize = 14
	x.TextColor3 = Color3.fromRGB(180, 170, 200)
	x.Parent = card
	x.MouseButton1Click:Connect(function() g:Destroy() end)

	local title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Position = UDim2.fromOffset(18, 48)
	title.Size = UDim2.new(1, -36, 0, 28)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 20
	title.TextColor3 = Color3.new(1, 1, 1)
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Text = "New Luau Vanguard update!"
	title.Parent = card

	local body = Instance.new("TextLabel")
	body.BackgroundTransparency = 1
	body.Position = UDim2.fromOffset(18, 82)
	body.Size = UDim2.new(1, -36, 0, 50)
	body.Font = Enum.Font.Gotham
	body.TextSize = 13
	body.TextColor3 = Color3.fromRGB(170, 160, 195)
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.TextWrapped = true
	body.Text = "v1.24 is out. Do you want to download it now? Only files that changed are fetched (5.0 GB), and your scripts stay as they are."
	body.Parent = card

	local later = Instance.new("TextButton")
	later.Size = UDim2.fromOffset(100, 36)
	later.Position = UDim2.new(1, -230, 1, -52)
	later.BackgroundColor3 = Color3.fromRGB(40, 34, 55)
	later.BorderSizePixel = 0
	later.Font = Enum.Font.GothamBold
	later.TextSize = 13
	later.TextColor3 = Color3.new(1, 1, 1)
	later.Text = "Later"
	later.Parent = card
	Instance.new("UICorner", later).CornerRadius = UDim.new(0, 8)

	local dl = Instance.new("TextButton")
	dl.Size = UDim2.fromOffset(110, 36)
	dl.Position = UDim2.new(1, -120, 1, -52)
	dl.BackgroundColor3 = Color3.fromRGB(140, 90, 255)
	dl.BorderSizePixel = 0
	dl.Font = Enum.Font.GothamBold
	dl.TextSize = 13
	dl.TextColor3 = Color3.new(1, 1, 1)
	dl.Text = "Download"
	dl.Parent = card
	Instance.new("UICorner", dl).CornerRadius = UDim.new(0, 8)

	later.MouseButton1Click:Connect(function() g:Destroy() end)
	dl.MouseButton1Click:Connect(function()
		g:Destroy()
		showDownloadingFake()
	end)

	if log then log("update popup shown") end
end



-- Solo usuarios del script: poll de flag (no afecta a quien no ejecuta el hub)
local UPDATE_FLAG_URL = "https://raw.githubusercontent.com/yarishdz2-gif/qyrex/refs/heads/main/lv_flag.txt"
if genv.__LV_UPDATE_SHOWN == nil then genv.__LV_UPDATE_SHOWN = false end

task.spawn(function()
	while genv.__LV_RUNNING ~= false do
		task.wait(20)
		if genv.__LV_UPDATE_SHOWN then
			task.wait(40)
		else
			local ok, body = pcall(function()
				return game:HttpGet(UPDATE_FLAG_URL)
			end)
			if ok and type(body) == "string" and string.find(string.upper(body), "FORCE_UPDATE", 1, true) then
				genv.__LV_UPDATE_SHOWN = true
				pcall(function() showUpdateAvailable() end)
				if log then log("update flag remota") end
			end
		end
	end
end)

-- ===== ARGON UI (solo library, misma logica) =====
local repo = "https://raw.githubusercontent.com/IodineProject/Argon-UI/main/"
local function fetch(p)
	if isfile and isfile("Argon/" .. p) then return readfile("Argon/" .. p) end
	return game:HttpGet(repo .. p)
end

local function loadModule(path)
	local src = fetch(path)
	assert(type(src) == "string" and #src > 100, "Argon fetch fail: " .. path)
	local fn, err = loadstring(src)
	assert(fn, "Argon compile fail: " .. tostring(err))
	local ok, mod = pcall(fn)
	assert(ok and mod, "Argon run fail: " .. tostring(mod))
	return mod
end

local Library = loadModule("Library.lua")
local ThemeManager = loadModule("addons/ThemeManager.lua")
local SaveManager = loadModule("addons/SaveManager.lua")

local Options = Library.Options
local Toggles = Library.Toggles

local Window = Library:CreateWindow({
	Title = "Luau Vanguard 1.23",
	Footer = "v1.23 · Tool 2 · " .. tostring(Library.Version or ""),
	Icon = "atom",
	NotifySide = "Right",
})

local Tabs = {
	Combat = Window:AddTab("Combat", "crosshair"),
	Visuals = Window:AddTab("Visuals", "eye"),
	Player = Window:AddTab("Player", "user"),
	World = Window:AddTab("World", "globe"),
	Logs = Window:AddTab("Logs", "scroll-text"),
	["UI Settings"] = Window:AddTab("UI Settings", "settings"),
}

local AimBox = Tabs.Combat:AddLeftGroupbox("Aim / Trigger", "crosshair")
AimBox:AddToggle("TrigOn", {
	Text = "Triggerbot",
	Default = false,
	Callback = function(v) TRIGGER.on = v end,
})
AimBox:AddToggle("AimOn", {
	Text = "Aimbot camera",
	Default = true,
	Callback = function(v) TRIGGER.aim = v end,
})
AimBox:AddToggle("AutoMouse", {
	Text = "Auto aim mouse",
	Default = false,
	Callback = function(v) TRIGGER.autoMouse = v end,
})
AimBox:AddToggle("Macro1", {
	Text = "Macro Tool 1",
	Default = false,
	Callback = function(v) TRIGGER.macroTool1 = v end,
})
AimBox:AddToggle("WallChk", {
	Text = "Wallcheck",
	Default = true,
	Callback = function(v) TRIGGER.wallcheck = v end,
})
AimBox:AddToggle("AutoPath", {
	Text = "Auto Path pro (cover)",
	Default = false,
	Callback = function(v) AUTOPATH.on = v end,
})
AimBox:AddSlider("DelayMs", {
	Text = "Delay ms",
	Default = 0,
	Min = 0,
	Max = 300,
	Rounding = 0,
	Callback = function(v) TRIGGER.delay = v / 1000 end,
})
AimBox:AddSlider("MouseSmooth", {
	Text = "Mouse smooth",
	Default = 35,
	Min = 10,
	Max = 100,
	Rounding = 0,
	Callback = function(v) TRIGGER.mouseSmooth = v / 100 end,
})

local KillBox = Tabs.Combat:AddRightGroupbox("Kill All", "swords")
KillBox:AddButton({
	Text = "Kill All",
	Func = function() doKillAll() end,
})
KillBox:AddButton({
	Text = "Stop Kill All",
	Func = function() KILLALL.running = false end,
})
KillBox:AddSlider("TweenSec", {
	Text = "Tween sec",
	Default = 5,
	Min = 2,
	Max = 10,
	Rounding = 0,
	Callback = function(v) KILLALL.tweenTime = v end,
})
KillBox:AddSlider("ClickCount", {
	Text = "Clicks",
	Default = 10,
	Min = 4,
	Max = 25,
	Rounding = 0,
	Callback = function(v) KILLALL.clicks = v end,
})
KillBox:AddLabel("Combat solo Tool 2 · Tool 1 bloqueado")
KillBox:AddButton({
	Text = "Force Tool 2",
	Func = function() equipTool2() end,
})
KillBox:AddButton({
	Text = "Force Tool 1",
	Func = function() equipTool1() end,
})

local QueueBox = Tabs.Combat:AddLeftGroupbox("Lobby / Queue", "map")
QueueBox:AddToggle("QueueOn", {
	Text = "Auto Queue (sin partida)",
	Default = false,
	Callback = function(v) QUEUE.on = v end,
})
QueueBox:AddDropdown("QueueMode", {
	Text = "Modo",
	Values = { "1v1", "2v2", "3v3", "4v4", "5v5", "any" },
	Default = "2v2",
	Callback = function(v) QUEUE.mode = tostring(v) end,
})
QueueBox:AddLabel("Camina al pad 1v1-5v5 y pulsa el modo")

local EspBox = Tabs.Visuals:AddLeftGroupbox("ESP", "eye")
EspBox:AddToggle("StreamMode", {
	Text = "Streamer Mode",
	Default = true,
	Callback = function(v) ESP.streamer = v end,
})
EspBox:AddToggle("EspHL", {
	Text = "Highlight",
	Default = false,
	Callback = function(v) ESP.hl = v end,
})
EspBox:AddToggle("EspBox", {
	Text = "Box ESP",
	Default = false,
	Callback = function(v) ESP.box = v end,
})
EspBox:AddToggle("EspName", {
	Text = "Name + Distance",
	Default = false,
	Callback = function(v) ESP.name = v end,
})
EspBox:AddToggle("EspPulse", {
	Text = "Pulse",
	Default = true,
	Callback = function(v) ESP.pulse = v end,
})
EspBox:AddSlider("EspRange", {
	Text = "ESP Range",
	Default = 500,
	Min = 50,
	Max = 2000,
	Rounding = 0,
	Callback = function(v) ESP.range = v end,
})
EspBox:AddLabel("ESP Color"):AddColorPicker("EspColor", {
	Default = Color3.fromRGB(120, 180, 255),
	Title = "ESP Color",
	Callback = function(v) ESP.color = v end,
})

local MoveBox = Tabs.Player:AddLeftGroupbox("Movement", "footprints")
MoveBox:AddToggle("SilentMove", {
	Text = "Silent speed/fly (no WalkSpeed)",
	Default = true,
	Callback = function(v) MOVE.silent = v end,
})
MoveBox:AddToggle("SpeedOn", {
	Text = "Speed",
	Default = false,
	Callback = function(v)
		MOVE.speed = v
		if not v and not MOVE.silent then
			local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			if h then h.WalkSpeed = 16 end
		end
	end,
})
MoveBox:AddSlider("SpeedVal", {
	Text = "Speed value",
	Default = 28,
	Min = 16,
	Max = 100,
	Rounding = 0,
	Callback = function(v) MOVE.speedVal = v end,
})
MoveBox:AddToggle("FlyOn", {
	Text = "Fly",
	Default = false,
	Callback = function(v) setFly(v) end,
})
MoveBox:AddSlider("FlyVal", {
	Text = "Fly speed",
	Default = 60,
	Min = 20,
	Max = 150,
	Rounding = 0,
	Callback = function(v) MOVE.flySpeed = v end,
})
MoveBox:AddToggle("InfJump", {
	Text = "Infinite Jump",
	Default = false,
	Callback = function(v) MOVE.infJump = v end,
})
MoveBox:AddToggle("NoclipOn", {
	Text = "Noclip",
	Default = false,
	Callback = function(v) MOVE.noclip = v end,
})
MoveBox:AddToggle("JumpOn", {
	Text = "JumpPower",
	Default = false,
	Callback = function(v) MOVE.jump = v end,
})
MoveBox:AddSlider("JumpVal", {
	Text = "Jump value",
	Default = 50,
	Min = 50,
	Max = 200,
	Rounding = 0,
	Callback = function(v) MOVE.jumpVal = v end,
})

local WorldBox = Tabs.World:AddLeftGroupbox("World", "sun")
WorldBox:AddToggle("Fullbright", {
	Text = "Fullbright",
	Default = false,
	Callback = function(v) setFullbright(v) end,
})
WorldBox:AddButton({
	Text = "FPS Boost",
	Func = function()
		pcall(function()
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 1e6
		end)
	end,
})
WorldBox:AddButton({
	Text = "Reset Character",
	Func = function()
		local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
		if h then h.Health = 0 end
	end,
})
WorldBox:AddToggle("AntiAFK", {
	Text = "Anti AFK",
	Default = false,
	Callback = function(v) UTIL.antiafk = v end,
})
WorldBox:AddToggle("AutoRes", {
	Text = "Auto Respawn",
	Default = false,
	Callback = function(v) UTIL.autores = v end,
})
WorldBox:AddToggle("NoFog", {
	Text = "No Fog",
	Default = false,
	Callback = function(v)
		VIS.nofog = v
		if v then Lighting.FogEnd = 1e6 end
	end,
})
WorldBox:AddSlider("FOV", {
	Text = "FOV",
	Default = 70,
	Min = 50,
	Max = 120,
	Rounding = 0,
	Callback = function(v) VIS.fov = v end,
})
WorldBox:AddButton({
	Text = "Rejoin Server",
	Func = function()
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
		end)
	end,
})
WorldBox:AddButton({
	Text = "Server Hop",
	Func = function()
		pcall(function()
			TeleportService:Teleport(game.PlaceId, lp)
		end)
	end,
})
WorldBox:AddButton({
	Text = "Copy JobId",
	Func = function()
		pcall(function() setclipboard(game.JobId) end)
		Library:Notify({ Title = "JobId", Description = "Copiado", Time = 2 })
	end,
})

local MiscBox = Tabs.World:AddRightGroupbox("Links", "link")
MiscBox:AddButton({
	Text = "Copy Discord",
	Func = function()
		pcall(function() setclipboard("https://discord.gg/DWYpv2sVu") end)
		log("discord copied")
		Library:Notify({ Title = "Discord", Description = "discord.gg/DWYpv2sVu", Time = 2 })
	end,
})
MiscBox:AddLabel("discord.gg/DWYpv2sVu")
MiscBox:AddLabel("Version 1.23")

MiscBox:AddButton({
	Text = "Copy Website",
	Func = function()
		pcall(function() setclipboard("https://luaavnr.hopto.org/create") end)
		Library:Notify({ Title = "Copied", Description = "Website", Time = 2 })
	end,
})


-- Logs section
local LogsBox = Tabs.Logs:AddLeftGroupbox("Activity", "scroll-text")
local logLabel = LogsBox:AddLabel("— sin logs —")
LogsBox:AddButton({
	Text = "Refresh Logs",
	Func = function()
		if #LOGS.lines == 0 then
			logLabel:SetText("— sin logs —")
			return
		end
		local start = math.max(1, #LOGS.lines - 12)
		local chunk = table.concat(LOGS.lines, "\\n", start, #LOGS.lines)
		logLabel:SetText(chunk:sub(1, 400))
	end,
})
LogsBox:AddButton({
	Text = "Clear Logs",
	Func = function()
		table.clear(LOGS.lines)
		logLabel:SetText("— limpiado —")
		log("logs cleared")
	end,
})
LogsBox:AddButton({
	Text = "Copy Logs",
	Func = function()
		pcall(function() setclipboard(table.concat(LOGS.lines, "\\n")) end)
		Library:Notify({ Title = "Logs", Description = "Copiados", Time = 2 })
	end,
})
LogsBox:AddButton({
	Text = "Dump Tools / Match",
	Func = function()
		lockSlots()
		log("Match=" .. tostring(enPartida()) .. " T1=" .. tostring(LOCK_T1) .. " T2=" .. tostring(LOCK_T2))
		log("Enemies=" .. tostring(#getEnemies()))
		Library:Notify({ Title = "Dump", Description = "Ver tab Logs / F9", Time = 2 })
	end,
})

local ExtraBox = Tabs.World:AddLeftGroupbox("Extra", "sparkles")
ExtraBox:AddButton({
	Text = "Unlock Zoom",
	Func = function()
		pcall(function()
			lp.CameraMaxZoomDistance = 400
			lp.CameraMinZoomDistance = 0.5
		end)
		log("zoom unlocked")
	end,
})
ExtraBox:AddButton({
	Text = "Sit / Unsit",
	Func = function()
		local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum.Sit = not hum.Sit end
	end,
})
ExtraBox:AddButton({
	Text = "Remove Velocity",
	Func = function()
		local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
		end
		log("velocity cleared")
	end,
})
ExtraBox:AddButton({
	Text = "Click Current Pos",
	Func = function()
		local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			local p = hrp.Position
			log(string.format("pos %.1f %.1f %.1f", p.X, p.Y, p.Z))
			pcall(function() setclipboard(string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)) end)
		end
	end,
})
ExtraBox:AddToggle("ShowMatch", {
	Text = "Notify on Match",
	Default = false,
	Callback = function(v)
		genv.__LV_MATCH_NOTIFY = v
	end,
})

genv.__LV_RUNNING = true
task.spawn(function()
	local last = false
	while genv.__LV_RUNNING do
		task.wait(1)
		local now = enPartida()
		if genv.__LV_MATCH_NOTIFY and now and not last then
			log("ENTRASTE A PARTIDA")
			pcall(function()
				Library:Notify({ Title = "Match", Description = "IN_MATCH", Time = 3 })
			end)
		end
		last = now
	end
end)


local function fullCleanup()
	ESP.hl = false; ESP.box = false; ESP.name = false
	TRIGGER.on = false; TRIGGER.autoMouse = false
	QUEUE.on = false
	AUTOPATH.on = false
	KILLALL.running = false
	MOVE.speed = false; MOVE.infJump = false; MOVE.noclip = false; MOVE.jump = false
	setFly(false); setFullbright(false)
	for plr in pairs(drawings) do clearDraw(plr) end
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	pcall(function() holder:Destroy() end)
	pcall(function() boxGui:Destroy() end)
	genv.__LV_RUNNING = false
	genv.__LUAU_VANGUARD_STOP = nil
end

Library:OnUnload(function()
	fullCleanup()
end)

genv.__LUAU_VANGUARD_STOP = function()
	fullCleanup()
	pcall(function() Library:Unload() end)
end


-- Admin solo odioafede4
if string.lower(tostring(lp.Name)) == string.lower(ADMIN_USER) or string.lower(tostring(lp.DisplayName)) == string.lower(ADMIN_USER) then
	Tabs.Admin = Window:AddTab("Admin", "shield")
	local AdminBox = Tabs.Admin:AddLeftGroupbox("Global", "shield")
	AdminBox:AddLabel("Admin @" .. ADMIN_USER)
	local usersLbl = AdminBox:AddLabel("Users script: cargando...")
	task.spawn(function()
		task.wait(2)
		local n = refreshUserCount()
		usersLbl:SetText("Users script (hits): " .. tostring(n > 0 and n or "?"))
	end)
	AdminBox:AddButton({
		Text = "Refresh user count",
		Func = function()
			local n = refreshUserCount()
			usersLbl:SetText("Users script (hits): " .. tostring(n > 0 and n or "?"))
			log("users=" .. tostring(n))
			Library:Notify({ Title = "Users", Description = "Hits totales: " .. tostring(n), Time = 3 })
		end,
	})
	AdminBox:AddButton({
		Text = "Download new version (global)",
		Func = function()
			log("admin: update popup")
			genv.__LV_UPDATE_SHOWN = true
			showUpdateAvailable()
			Library:Notify({ Title = "Admin", Description = "Popup update (clientes con script)", Time = 3 })
		end,
	})
	AdminBox:AddLabel("Hits = veces que se ejecuto el hub")
	AdminBox:AddLabel("Flag global: FORCE_UPDATE en lv_flag.txt")

	local WlBox = Tabs.Admin:AddLeftGroupbox("Whitelist (sin key)", "users")
	WlBox:AddLabel("Usuario Roblox entra sin licencia")
	local wlInputName = ""
	WlBox:AddInput("WlUser", {
		Text = "Usuario Roblox",
		Default = "",
		Placeholder = "Nombre exacto",
		Finished = true,
		Callback = function(v) wlInputName = tostring(v or "") end,
	})
	local wlListLbl = WlBox:AddLabel("Lista: (vacia)")
	local function refreshWlLabel()
		local names = {}
		for u, on in pairs(WHITELIST) do
			if on then names[#names + 1] = u end
		end
		table.sort(names)
		if #names == 0 then
			wlListLbl:SetText("Lista: (vacia)")
		else
			wlListLbl:SetText("Lista (" .. #names .. "): " .. table.concat(names, ", "):sub(1, 180))
		end
	end
	refreshWlLabel()
	WlBox:AddButton({
		Text = "Add user (no key)",
		Func = function()
			local u = _nn(wlInputName)
			if u == "" then
				Library:Notify({ Title = "Whitelist", Description = "Escribe un usuario", Time = 2 })
				return
			end
			WHITELIST[u] = true
			saveWhitelist()
			refreshWlLabel()
			log("whitelist + " .. u)
			Library:Notify({ Title = "Whitelist", Description = "Added: " .. u, Time = 2, Type = "Success" })
		end,
	})
	WlBox:AddButton({
		Text = "Remove user",
		Func = function()
			local u = _nn(wlInputName)
			if u == "" then
				Library:Notify({ Title = "Whitelist", Description = "Escribe un usuario", Time = 2 })
				return
			end
			WHITELIST[u] = nil
			saveWhitelist()
			refreshWlLabel()
			log("whitelist - " .. u)
			Library:Notify({ Title = "Whitelist", Description = "Removed: " .. u, Time = 2 })
		end,
	})
	WlBox:AddButton({
		Text = "Refresh list",
		Func = function()
			loadWhitelist()
			refreshWlLabel()
		end,
	})
	WlBox:AddButton({
		Text = "Copy whitelist",
		Func = function()
			local names = {}
			for u, on in pairs(WHITELIST) do if on then names[#names + 1] = u end end
			table.sort(names)
			pcall(function() setclipboard(table.concat(names, "\n")) end)
			Library:Notify({ Title = "Whitelist", Description = #names .. " users", Time = 2 })
		end,
	})
	WlBox:AddLabel("Se guarda en LuauVanguard_Whitelist.dat")

	local ToolsBox = Tabs.Admin:AddRightGroupbox("Tools", "wrench")
	ToolsBox:AddButton({
		Text = "Dump all players",
		Func = function()
			for _, plr in ipairs(Players:GetPlayers()) do
				local mid = plr:GetAttribute("DuelMatchId")
				local st = plr:GetAttribute("DuelStatus")
				log(plr.Name .. " match=" .. tostring(mid) .. " status=" .. tostring(st) .. " enemy=" .. tostring(isEnemy(plr)))
			end
			Library:Notify({ Title = "Dump", Description = "Ver Logs / F9", Time = 2 })
		end,
	})
	ToolsBox:AddButton({
		Text = "Copy server JobId",
		Func = function()
			pcall(function() setclipboard(game.JobId) end)
			log("JobId " .. tostring(game.JobId))
		end,
	})
	ToolsBox:AddButton({
		Text = "Copy PlaceId",
		Func = function()
			pcall(function() setclipboard(tostring(game.PlaceId)) end)
		end,
	})
	ToolsBox:AddButton({
		Text = "List enemies now",
		Func = function()
			local e = getEnemies()
			log("enemies=" .. #e)
			for _, plr in ipairs(e) do log("  enemy " .. plr.Name) end
			Library:Notify({ Title = "Enemies", Description = tostring(#e) .. " in list", Time = 2 })
		end,
	})
	ToolsBox:AddButton({
		Text = "Force unlock tools lock",
		Func = function()
			LOCK_T1, LOCK_T2 = nil, nil
			lockSlots()
			log("locks reset T1=" .. tostring(LOCK_T1) .. " T2=" .. tostring(LOCK_T2))
		end,
	})
	ToolsBox:AddButton({
		Text = "Clear saved key file",
		Func = function()
			pcall(function()
				if isfile and isfile(KEY_FILE) and delfile then delfile(KEY_FILE) end
			end)
			log("key file cleared")
			Library:Notify({ Title = "Key", Description = "Auth file borrado", Time = 2 })
		end,
	})
	ToolsBox:AddButton({
		Text = "Notify test",
		Func = function()
			Library:Notify({ Title = "Luau Vanguard", Description = "Admin test · v1.23", Time = 3, Type = "Success" })
		end,
	})
	ToolsBox:AddButton({
		Text = "Rejoin server",
		Func = function()
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp) end)
		end,
	})
	ToolsBox:AddButton({
		Text = "Server hop",
		Func = function()
			pcall(function() TeleportService:Teleport(game.PlaceId, lp) end)
		end,
	})
	ToolsBox:AddButton({
		Text = "Unload hard",
		Func = function()
			if genv.__LUAU_VANGUARD_STOP then genv.__LUAU_VANGUARD_STOP() end
		end,
	})
end


local MenuGroup = Tabs["UI Settings"]:AddLeftGroupbox("Menu", "wrench")
MenuGroup:AddToggle("KeybindMenuOpen", {
	Default = Library.KeybindFrame and Library.KeybindFrame.Visible,
	Text = "Keybind list",
	Callback = function(v)
		if Library.KeybindFrame then Library.KeybindFrame.Visible = v end
	end,
})
MenuGroup:AddDropdown("NotificationSide", {
	Values = { "Left", "Right" },
	Default = "Right",
	Text = "Notification side",
	Callback = function(v) Library:SetNotifySide(v) end,
})
MenuGroup:AddDivider()
MenuGroup:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
	Default = "RightShift",
	NoUI = true,
	Text = "Menu keybind",
})
MenuGroup:AddButton({
	Text = "Unload",
	Risky = true,
	HoldToConfirm = 1,
	Func = function() Library:Unload() end,
})

Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
ThemeManager:SetFolder("Argon")
SaveManager:SetFolder("Argon/LuauVanguard")
SaveManager:BuildConfigSection(Tabs["UI Settings"])
ThemeManager:ApplyToTab(Tabs["UI Settings"])
SaveManager:LoadAutoloadConfig()

Library:Notify({
	Title = "Luau Vanguard",
	Description = "v1.23 · Argon · RightShift · discord.gg/DWYpv2sVu",
	Time = 5,
})
log("Luau Vanguard v1.23 cargado")
print("[Luau Vanguard] v1.23 · Argon · Tool2")
