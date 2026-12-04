local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")

local lp = Players.LocalPlayer
local playerGui = lp:WaitForChild("PlayerGui")
local uiParent = (gethui and gethui()) or playerGui

for _, n in ipairs({"ShineGlass", "ShineSplash"}) do
	if uiParent:FindFirstChild(n) then uiParent[n]:Destroy() end
end

local DISCORD_URL = "https://discord.gg"

local THEMES = {
	crimson = {
		name = "Crimson Ascension",
		bg = Color3.fromRGB(14, 9, 12),
		sd = Color3.fromRGB(9, 5, 8),
		cd = Color3.fromRGB(26, 14, 18),
		cdHv = Color3.fromRGB(36, 18, 24),
		cdOn = Color3.fromRGB(46, 16, 22),
		br = Color3.fromRGB(165, 28, 35),
		rd = Color3.fromRGB(235, 34, 44),
		glow = Color3.fromRGB(255, 75, 85),
		tx = Color3.fromRGB(255, 245, 247),
		sb = Color3.fromRGB(210, 160, 168),
		g1 = Color3.fromRGB(48, 12, 18),
		g2 = Color3.fromRGB(36, 10, 15),
		snow = false
	},
	newyear = {
		name = "New Year Snow",
		bg = Color3.fromRGB(14, 22, 34),
		sd = Color3.fromRGB(10, 16, 26),
		cd = Color3.fromRGB(22, 34, 52),
		cdHv = Color3.fromRGB(30, 46, 70),
		cdOn = Color3.fromRGB(34, 62, 92),
		br = Color3.fromRGB(120, 185, 235),
		rd = Color3.fromRGB(95, 195, 255),
		glow = Color3.fromRGB(215, 245, 255),
		tx = Color3.fromRGB(248, 252, 255),
		sb = Color3.fromRGB(175, 215, 242),
		g1 = Color3.fromRGB(28, 52, 82),
		g2 = Color3.fromRGB(20, 38, 62),
		snow = true
	},
	violet = {
		name = "Midnight Violet",
		bg = Color3.fromRGB(14, 10, 22),
		sd = Color3.fromRGB(10, 7, 16),
		cd = Color3.fromRGB(25, 18, 38),
		cdHv = Color3.fromRGB(35, 25, 52),
		cdOn = Color3.fromRGB(48, 28, 72),
		br = Color3.fromRGB(135, 75, 215),
		rd = Color3.fromRGB(165, 95, 255),
		glow = Color3.fromRGB(205, 150, 255),
		tx = Color3.fromRGB(248, 242, 255),
		sb = Color3.fromRGB(190, 165, 225),
		g1 = Color3.fromRGB(42, 20, 68),
		g2 = Color3.fromRGB(30, 15, 50),
		snow = false
	},
	emerald = {
		name = "Emerald Matrix",
		bg = Color3.fromRGB(9, 16, 13),
		sd = Color3.fromRGB(6, 11, 9),
		cd = Color3.fromRGB(15, 28, 22),
		cdHv = Color3.fromRGB(22, 40, 32),
		cdOn = Color3.fromRGB(22, 52, 38),
		br = Color3.fromRGB(32, 150, 95),
		rd = Color3.fromRGB(42, 210, 130),
		glow = Color3.fromRGB(115, 255, 185),
		tx = Color3.fromRGB(240, 255, 248),
		sb = Color3.fromRGB(155, 210, 185),
		g1 = Color3.fromRGB(16, 48, 34),
		g2 = Color3.fromRGB(12, 36, 26),
		snow = false
	}
}

local T = THEMES.crimson

local function mk(c, p, par)
	local o = Instance.new(c)
	for k, v in pairs(p) do o[k] = v end
	if par then o.Parent = par end
	return o
end

local function font(lbl, b)
	lbl.Font = Enum.Font.GothamMedium
	pcall(function()
		lbl.FontFace = Font.new("rbxasset://fonts/families/Caveat.json", b and Enum.FontWeight.Bold or Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	end)
end

local function createDiscordLogo(par, sc, mc, ec, z)
	local w = mk("Frame", {Size = UDim2.new(0, math.floor(24*sc), 0, math.floor(18*sc)), Position = UDim2.new(0.5, -math.floor(12*sc), 0.5, -math.floor(9*sc)), BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, par)
	mk("UICorner", {CornerRadius = UDim.new(0, math.max(4, math.floor(6*sc)))}, w)
	local eL = mk("Frame", {Size = UDim2.new(0.24, 0, 0.35, 0), Position = UDim2.new(0.12, 0, -0.14, 0), Rotation = -12, BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, eL)
	local eR = mk("Frame", {Size = UDim2.new(0.24, 0, 0.35, 0), Position = UDim2.new(0.64, 0, -0.14, 0), Rotation = 12, BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, eR)
	local lL = mk("Frame", {Size = UDim2.new(0.26, 0, 0.36, 0), Position = UDim2.new(0.08, 0, 0.78, 0), Rotation = 14, BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, lL)
	local lR = mk("Frame", {Size = UDim2.new(0.26, 0, 0.36, 0), Position = UDim2.new(0.66, 0, 0.78, 0), Rotation = -14, BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, lR)
	local yL = mk("Frame", {Size = UDim2.new(0.22, 0, 0.32, 0), Position = UDim2.new(0.22, 0, 0.36, 0), BackgroundColor3 = ec, BorderSizePixel = 0, ZIndex = z+2}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, yL)
	local yR = mk("Frame", {Size = UDim2.new(0.22, 0, 0.32, 0), Position = UDim2.new(0.56, 0, 0.36, 0), BackgroundColor3 = ec, BorderSizePixel = 0, ZIndex = z+2}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, yR)
	return {w, eL, eR, lL, lR}, {yL, yR}
end

local function createBladeLogo(par, mc, z)
	local w = mk("Frame", {Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0.5, -10, 0.5, -10), BackgroundTransparency = 1, ZIndex = z}, par)
	local blade = mk("Frame", {Size = UDim2.new(0, 4, 0, 16), Position = UDim2.new(0.5, -2, 0, 1), Rotation = 35, BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, blade)
	local guard = mk("Frame", {Size = UDim2.new(0, 10, 0, 3), Position = UDim2.new(0.5, -7, 0, 12), Rotation = 35, BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, guard)
	return {blade, guard}
end

local function createSettingsLogo(par, mc, ec, z)
	local w = mk("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0.5, -8, 0.5, -8), BackgroundColor3 = mc, BorderSizePixel = 0, ZIndex = z}, par)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, w)
	local h = mk("Frame", {Size = UDim2.new(0, 7, 0, 7), Position = UDim2.new(0.5, -3.5, 0.5, -3.5), BackgroundColor3 = ec, BorderSizePixel = 0, ZIndex = z+1}, w)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, h)
	return {w}, h
end

local dirChunks = {
	"Volume in drive C is SHINE_SAFE [9B1C]",
	"Directory of C:\\Windows\\System32\\shine",
	"04.12.2026 03:32 <DIR> . [0x8AA1]",
	"04.12.2026 03:32 148,992 shine_blade.sys",
	"04.12.2026 03:32 64,512 human_parry.dll",
	"04.12.2026 03:32 32,768 safe_overlay.bin",
	"12 File(s) 1,920,440 bytes | 0 Error(s)"
}

local function buildSectorText(seed)
	local rows = {}
	for r = 1, 18 do
		local p = {}
		for c = 1, 5 do
			local idx = ((r + c + seed) % #dirChunks) + 1
			table.insert(p, dirChunks[idx] .. string.format(" [0x%04X]", (r * 37 + c * 91 + seed * 13) % 65535))
		end
		table.insert(rows, table.concat(p, " | "))
	end
	return table.concat(rows, "\n")
end

local function playSplash(mainText, onDone)
	local sp = mk("ScreenGui", {Name = "ShineSplash", IgnoreGuiInset = true, DisplayOrder = 999}, uiParent)
	local ov = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(5, 1, 2), BackgroundTransparency = 1, ClipsDescendants = true}, sp)
	local secs = {}
	for i = 1, 4 do
		local w = mk("TextLabel", {Size = UDim2.new(1, 30, 0.25, 0), Position = UDim2.new(0, -10, (i-1)*0.25, 0), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 17, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextColor3 = Color3.fromRGB(205, 26, 28), TextTransparency = 1, Text = buildSectorText(i), ZIndex = 2}, ov)
		table.insert(secs, w)
	end
	local pl = mk("Frame", {Size = UDim2.new(0.82, 0, 0, 125), Position = UDim2.new(0.09, 0, 0.5, -62), BackgroundColor3 = Color3.fromRGB(6, 2, 3), BackgroundTransparency = 1, ZIndex = 6}, ov)
	mk("UICorner", {CornerRadius = UDim.new(0, 18)}, pl)
	local lb = mk("TextLabel", {Size = UDim2.new(0.96, 0, 0, 115), Position = UDim2.new(0.02, 0, 0.5, -57), BackgroundTransparency = 1, Text = mainText, TextSize = 76, TextColor3 = Color3.new(1, 1, 1), MaxVisibleGraphemes = 0, ZIndex = 10}, ov)
	font(lb, true)
	mk("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 4, 4)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(210, 22, 22)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 70))})}, lb)
	local st = mk("UIStroke", {Color = Color3.fromRGB(240, 35, 35), Thickness = 2.2, Transparency = 1}, lb)

	local run = true
	task.spawn(function()
		local step = 5
		while run and sp.Parent do
			for idx, w in ipairs(secs) do w.Text = buildSectorText(step + idx) end
			step = step + 1
			task.wait(0.05)
		end
	end)

	task.spawn(function()
		TweenService:Create(ov, TweenInfo.new(0.3), {BackgroundTransparency = 0.08}):Play()
		for _, w in ipairs(secs) do TweenService:Create(w, TweenInfo.new(0.3), {TextTransparency = 0.12}):Play() end
		TweenService:Create(pl, TweenInfo.new(0.3), {BackgroundTransparency = 0.25}):Play()
		TweenService:Create(st, TweenInfo.new(0.3), {Transparency = 0.1}):Play()
		local tot = utf8.len(mainText) or #mainText
		for i = 1, tot do lb.MaxVisibleGraphemes = i task.wait(0.038) end
		lb.MaxVisibleGraphemes = -1
		task.wait(0.85)
		run = false
		TweenService:Create(ov, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
		for _, w in ipairs(secs) do TweenService:Create(w, TweenInfo.new(0.35), {TextTransparency = 1}):Play() end
		TweenService:Create(pl, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
		TweenService:Create(lb, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
		TweenService:Create(st, TweenInfo.new(0.3), {Transparency = 1}):Play()
		task.wait(0.38)
		if sp then sp:Destroy() end
		if onDone then onDone() end
	end)
end

local s = mk("ScreenGui", {Name = "ShineGlass", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, uiParent)
local fullSz, fullPos = UDim2.new(0.86, 0, 0.82, 0), UDim2.new(0.07, 0, 0.09, 0)
local miniSz, miniPos = UDim2.new(0, 425, 0, 345), UDim2.new(0.04, 0, 0.18, 0)
local mode, prevMode, activeTab = "mini", "mini", "combat"
local dangerHud = mk("Frame", {
Size = UDim2.new(0, 140, 0, 140),
Position = UDim2.new(0.5, -70, 0.5, -70),
BackgroundTransparency = 1,
Visible = false,
ZIndex = 1
}, s)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, dangerHud)
local dangerSt = mk("UIStroke", {Color = T.rd, Thickness = 2.5, Transparency = 0.35}, dangerHud)
local f = mk("Frame", {Size = miniSz, Position = miniPos, BackgroundColor3 = T.bg, BackgroundTransparency = 0.10, Active = true, Draggable = true, ClipsDescendants = true, Visible = false, ZIndex = 2}, s)
mk("UICorner", {CornerRadius = UDim.new(0, 14)}, f)
local fGrad = mk("UIGradient", {Rotation = 135, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, T.g1), ColorSequenceKeypoint.new(0.5, T.bg), ColorSequenceKeypoint.new(1, T.g2)})}, f)
local fSt = mk("UIStroke", {Color = Color3.new(1, 1, 1), Transparency = 0.10, Thickness = 1.6}, f)
local borderGrad = mk("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, T.glow), ColorSequenceKeypoint.new(0.35, T.rd), ColorSequenceKeypoint.new(0.7, T.bg), ColorSequenceKeypoint.new(1, T.glow)})}, fSt)
local snowDecor = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, ZIndex = 4}, f)
mk("Frame", {Size = UDim2.new(1, 0, 0, 5), BackgroundColor3 = Color3.fromRGB(235, 248, 255), BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 4}, snowDecor)
local pLayer = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 2}, f)
task.spawn(function()
while s and s.Parent do
if f.Visible and mode ~= "collapsed" then
local pt = mk("TextLabel", {Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(math.random(14, 96)/100, 0, T.snow and -0.05 or 1.02, 0), BackgroundTransparency = 1, Text = T.snow and "*" or "•", Font = Enum.Font.GothamBold, TextSize = T.snow and 16 or 12, TextColor3 = T.snow and Color3.fromRGB(235, 248, 255) or T.glow, TextTransparency = 0.25, ZIndex = 2}, pLayer)
local dur = math.random(25, 42) / 10
TweenService:Create(pt, TweenInfo.new(dur), {Position = UDim2.new(pt.Position.X.Scale + math.random(-6, 6)/100, 0, T.snow and 1.05 or -0.05, 0), TextTransparency = 1}):Play()
task.delay(dur, function() if pt then pt:Destroy() end end)
end
task.wait(0.22)
end
end)
local topLine = mk("Frame", {Size = UDim2.new(1, -58, 0, 1), Position = UDim2.new(0, 58, 0, 40), BackgroundColor3 = T.rd, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 5}, f)
local sd = mk("Frame", {Size = UDim2.new(0, 58, 1, 0), BackgroundColor3 = T.sd, BackgroundTransparency = 0.06, BorderSizePixel = 0, ZIndex = 5}, f)
local sdLine = mk("Frame", {Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = T.rd, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 6}, sd)
local lgBox = mk("Frame", {Size = UDim2.new(0, 38, 0, 34), Position = UDim2.new(0.5, -19, 0, 6), BackgroundColor3 = T.cdOn, ZIndex = 6}, sd)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, lgBox)
local lgSt = mk("UIStroke", {Color = T.rd, Transparency = 0.25}, lgBox)
local lg = mk("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "S", TextSize = 28, TextColor3 = T.glow, ZIndex = 7}, lgBox)
font(lg, true)
local tabIndicator = mk("Frame", {Size = UDim2.new(0, 3, 0, 24), Position = UDim2.new(0, 2, 0, 61), BackgroundColor3 = T.glow, BorderSizePixel = 0, ZIndex = 7}, sd)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, tabIndicator)
local function makeSideTab(yPos)
local btn = mk("TextButton", {Size = UDim2.new(0, 38, 0, 38), Position = UDim2.new(0.5, -19, 0, yPos), BackgroundColor3 = T.cd, Text = "", AutoButtonColor = false, ZIndex = 6}, sd)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, btn)
local st = mk("UIStroke", {Color = T.br, Transparency = 0.35}, btn)
return btn, st
end
local tabCombatBtn, tabCombatSt = makeSideTab(54)
local bladeParts = createBladeLogo(tabCombatBtn, T.tx, 7)
local tabDcBtn, tabDcSt = makeSideTab(100)
local dcSmallParts, dcSmallEyes = createDiscordLogo(tabDcBtn, 0.9, T.tx, T.sd, 7)
local tabSetBtn, tabSetSt = makeSideTab(146)
local setParts, setHole = createSettingsLogo(tabSetBtn, T.tx, T.sd, 7)
local dot = mk("Frame", {Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(0.5, -5, 1, -18), BackgroundColor3 = T.glow, ZIndex = 7}, sd)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, dot)
local tl = mk("TextLabel", {Size = UDim2.new(0, 150, 0, 40), Position = UDim2.new(0, 70, 0, 0), BackgroundTransparency = 1, Text = "shine", TextSize = 23, TextColor3 = T.tx, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, f)
font(tl, true)
local badgeFrame = mk("Frame", {Size = UDim2.new(0, 128, 0, 20), Position = UDim2.new(0, 124, 0, 10), BackgroundColor3 = T.cdOn, ZIndex = 6}, f)
mk("UICorner", {CornerRadius = UDim.new(0, 6)}, badgeFrame)
local badgeSt = mk("UIStroke", {Color = T.rd, Transparency = 0.25}, badgeFrame)
local badgeTxt = mk("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "BLADE BALL • SAFE", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.glow, ZIndex = 7}, badgeFrame)
local topBtns = {}
local function mkTop(txt, xOff, col)
local b = mk("TextButton", {Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, xOff, 0, 8), BackgroundColor3 = T.cd, Text = txt, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = col, ZIndex = 7}, f)
mk("UICorner", {CornerRadius = UDim.new(0, 6)}, b)
local bst = mk("UIStroke", {Color = T.br, Transparency = 0.4}, b)
table.insert(topBtns, {btn = b, st = bst})
return b
end
local colBtn, szBtn, xb = mkTop("-", -88, T.tx), mkTop("[]", -60, T.tx), mkTop("X", -32, T.rd)
local box = mk("ScrollingFrame", {Size = UDim2.new(1, -76, 1, -84), Position = UDim2.new(0, 68, 0, 46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.rd, CanvasSize = UDim2.new(0, 0, 0, 260), ZIndex = 6}, f)
mk("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4)}, box)
local list = mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, box)
list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() box.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12) end)
local dcPage = mk("Frame", {Size = UDim2.new(1, -80, 1, -84), Position = UDim2.new(0, 68, 0, 46), BackgroundColor3 = T.cd, Visible = false, ZIndex = 6}, f)
mk("UICorner", {CornerRadius = UDim.new(0, 11)}, dcPage)
local dcPageSt = mk("UIStroke", {Color = T.rd, Transparency = 0.2, Thickness = 1.2}, dcPage)
local dcLogoHolder = mk("Frame", {Size = UDim2.new(0, 64, 0, 50), Position = UDim2.new(0.5, -32, 0, 16), BackgroundTransparency = 1, ZIndex = 7}, dcPage)
local dcBigParts, dcBigEyes = createDiscordLogo(dcLogoHolder, 2.3, T.rd, T.cd, 8)
local dcTitle = mk("TextLabel", {Size = UDim2.new(1, -20, 0, 28), Position = UDim2.new(0, 10, 0, 74), BackgroundTransparency = 1, Text = "Shine Community • Discord", TextSize = 25, TextColor3 = T.tx, ZIndex = 8}, dcPage)
font(dcTitle, true)
local dcSub = mk("TextLabel", {Size = UDim2.new(1, -24, 0, 22), Position = UDim2.new(0, 12, 0, 102), BackgroundTransparency = 1, Text = "Обновления скрипта и поддержка", TextSize = 17, TextColor3 = T.sb, ZIndex = 8}, dcPage)
font(dcSub, false)
local dcUrlLabel = mk("TextLabel", {Size = UDim2.new(1, -20, 0, 24), Position = UDim2.new(0, 10, 0, 124), BackgroundTransparency = 1, Text = DISCORD_URL, TextSize = 19, TextColor3 = T.glow, ZIndex = 8}, dcPage)
font(dcUrlLabel, true)
local dcCopyBtn = mk("TextButton", {Size = UDim2.new(0.82, 0, 0, 42), Position = UDim2.new(0.09, 0, 1, -54), BackgroundColor3 = T.rd, Text = "Скопировать ссылку на Discord", TextSize = 21, TextColor3 = Color3.new(1, 1, 1), ZIndex = 9}, dcPage)
font(dcCopyBtn, true)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, dcCopyBtn)
local setPage = mk("ScrollingFrame", {Size = UDim2.new(1, -76, 1, -84), Position = UDim2.new(0, 68, 0, 46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.rd, CanvasSize = UDim2.new(0, 0, 0, 240), Visible = false, ZIndex = 6}, f)
mk("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 6)}, setPage)
local setList = mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, setPage)
setList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() setPage.CanvasSize = UDim2.new(0, 0, 0, setList.AbsoluteContentSize.Y + 12) end)
local stL = mk("TextLabel", {Size = UDim2.new(1, -180, 0, 26), Position = UDim2.new(0, 70, 1, -28), BackgroundTransparency = 1, Text = "status: safe mode [Alt]", TextSize = 18, TextColor3 = T.sb, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6}, f)
font(stL, false)
local userTag = mk("TextLabel", {Size = UDim2.new(0, 105, 0, 26), Position = UDim2.new(1, -115, 1, -28), BackgroundTransparency = 1, Text = "@" .. lp.Name, TextSize = 16, TextColor3 = T.glow, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6}, f)
font(userTag, true)
local toggleCards, themeBtns = {}, {}
local function applyTheme(themeKey)
T = THEMES[themeKey]
f.BackgroundColor3 = T.bg
fGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, T.g1), ColorSequenceKeypoint.new(0.5, T.bg), ColorSequenceKeypoint.new(1, T.g2)})
borderGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, T.glow), ColorSequenceKeypoint.new(0.35, T.rd), ColorSequenceKeypoint.new(0.7, T.bg), ColorSequenceKeypoint.new(1, T.glow)})
snowDecor.Visible = T.snow
dangerSt.Color = T.rd
topLine.BackgroundColor3, sd.BackgroundColor3, sdLine.BackgroundColor3 = T.rd, T.sd, T.rd
lgBox.BackgroundColor3, lgSt.Color, lg.TextColor3 = T.cdOn, T.rd, T.glow
tabIndicator.BackgroundColor3, dot.BackgroundColor3 = T.glow, T.glow
tl.TextColor3, badgeFrame.BackgroundColor3, badgeSt.Color, badgeTxt.TextColor3 = T.tx, T.cdOn, T.rd, T.glow
box.ScrollBarImageColor3, setPage.ScrollBarImageColor3 = T.rd, T.rd
for _, item in ipairs(topBtns) do item.btn.BackgroundColor3 = T.cd item.st.Color = T.br end
colBtn.TextColor3, szBtn.TextColor3, xb.TextColor3 = T.tx, T.tx, T.rd
dcPage.BackgroundColor3, dcPageSt.Color = T.cd, T.rd
for _, p in ipairs(dcBigParts) do p.BackgroundColor3 = T.rd end
for _, e in ipairs(dcBigEyes) do e.BackgroundColor3 = T.cd end
dcTitle.TextColor3, dcSub.TextColor3, dcUrlLabel.TextColor3, dcCopyBtn.BackgroundColor3 = T.tx, T.sb, T.glow, T.rd
stL.TextColor3, userTag.TextColor3 = T.sb, T.glow
for _, tc in ipairs(toggleCards) do
local act = tc.getState()
tc.r.BackgroundColor3 = act and T.cdOn or T.cd
tc.rs.Color = act and T.glow or T.br
tc.l1.TextColor3, tc.l2.TextColor3 = T.tx, T.sb
tc.pl.BackgroundColor3 = act and T.rd or T.sd
end
for key, tb in pairs(themeBtns) do
local sel = (key == themeKey)
tb.btn.BackgroundColor3 = sel and T.cdOn or T.cd
tb.st.Color = sel and T.glow or T.br
tb.lbl.TextColor3 = sel and T.glow or T.tx
tb.badge.Text = sel and "ACTIVE" or "SELECT"
tb.badge.TextColor3 = sel and T.glow or T.sb
end
end
for i, tKey in ipairs({"crimson", "newyear", "violet", "emerald"}) do
local th = THEMES[tKey]
local tb = mk("TextButton", {Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = T.cd, Text = "", AutoButtonColor = false, LayoutOrder = i, ZIndex = 7}, setPage)
mk("UICorner", {CornerRadius = UDim.new(0, 9)}, tb)
local tSt = mk("UIStroke", {Color = T.br, Transparency = 0.35}, tb)
local pDot = mk("Frame", {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 12, 0.5, -8), BackgroundColor3 = th.rd, ZIndex = 8}, tb)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, pDot)
local tLbl = mk("TextLabel", {Size = UDim2.new(1, -110, 1, 0), Position = UDim2.new(0, 36, 0, 0), BackgroundTransparency = 1, Text = th.name, TextSize = 20, TextColor3 = T.tx, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, tb)
font(tLbl, true)
local tBadge = mk("TextLabel", {Size = UDim2.new(0, 65, 1, 0), Position = UDim2.new(1, -75, 0, 0), BackgroundTransparency = 1, Text = "SELECT", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = T.sb, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 8}, tb)
themeBtns[tKey] = {btn = tb, st = tSt, lbl = tLbl, badge = tBadge}
tb.MouseButton1Click:Connect(function() applyTheme(tKey) stL.Text = "status: theme -> " .. th.name end)
end
local function switchTab(tabName)
activeTab = tabName
local isC, isD, isS = (tabName == "combat"), (tabName == "discord"), (tabName == "settings")
box.Visible = isC and (mode ~= "collapsed")
dcPage.Visible = isD and (mode ~= "collapsed")
setPage.Visible = isS and (mode ~= "collapsed")
local indY = isC and 61 or (isD and 107 or 153)
TweenService:Create(tabIndicator, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0, 2, 0, indY)}):Play()
tabCombatBtn.BackgroundColor3 = isC and T.cdOn or T.cd
tabCombatSt.Color = isC and T.rd or T.br
for _, p in ipairs(bladeParts) do p.BackgroundColor3 = isC and T.glow or T.tx end
tabDcBtn.BackgroundColor3 = isD and T.cdOn or T.cd
tabDcSt.Color = isD and T.rd or T.br
for _, p in ipairs(dcSmallParts) do p.BackgroundColor3 = isD and T.glow or T.tx end
for _, e in ipairs(dcSmallEyes) do e.BackgroundColor3 = T.sd end
tabSetBtn.BackgroundColor3 = isS and T.cdOn or T.cd
tabSetSt.Color = isS and T.rd or T.br
for _, p in ipairs(setParts) do p.BackgroundColor3 = isS and T.glow or T.tx end
setHole.BackgroundColor3 = T.sd
end
tabCombatBtn.MouseButton1Click:Connect(function() switchTab("combat") end)
tabDcBtn.MouseButton1Click:Connect(function() switchTab("discord") end)
tabSetBtn.MouseButton1Click:Connect(function() switchTab("settings") end)
dcCopyBtn.MouseButton1Click:Connect(function()
pcall(setclipboard or toclipboard, DISCORD_URL)
stL.Text = "status: ссылка скопирована! (Ctrl+V)"
dcCopyBtn.Text = "Ссылка скопирована!"
task.delay(1.5, function() if dcCopyBtn and dcCopyBtn.Parent then dcCopyBtn.Text = "Скопировать ссылку на Discord" end end)
end)
local on = {
parry = true,
human = true,
hud = true,
afk = true
}
local isPressing = false
local function triggerHumanParry()
if isPressing then return end
isPressing = true
task.spawn(function()
local holdTime = math.random(15, 32) / 1000
pcall(function()
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
end)
task.wait(holdTime)
pcall(function()
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
end)
task.wait(0.08)
isPressing = false
end)
end
local function applyWin(m)
mode = m
local visW = (m ~= "collapsed")
box.Visible = visW and (activeTab == "combat")
dcPage.Visible = visW and (activeTab == "discord")
setPage.Visible = visW and (activeTab == "settings")
stL.Visible, userTag.Visible, dot.Visible = visW, visW, visW
tabCombatBtn.Visible, tabDcBtn.Visible, tabSetBtn.Visible, tabIndicator.Visible, topLine.Visible = visW, visW, visW, visW, visW
colBtn.Text = visW and "-" or "+"
if m == "collapsed" then
TweenService:Create(f, TweenInfo.new(0.22), {Size = UDim2.new(f.Size.X.Scale, f.Size.X.Offset, 0, 40)}):Play()
elseif m == "full" then
prevMode = "full"
TweenService:Create(f, TweenInfo.new(0.25), {Size = fullSz, Position = fullPos}):Play()
else
prevMode = "mini"
TweenService:Create(f, TweenInfo.new(0.25), {Size = miniSz, Position = miniPos}):Play()
end
end
colBtn.MouseButton1Click:Connect(function() applyWin(mode == "collapsed" and prevMode or "collapsed") end)
szBtn.MouseButton1Click:Connect(function() applyWin(mode == "full" and "mini" or "full") end)
xb.MouseButton1Click:Connect(function()
for k in pairs(on) do on[k] = false end
f.Visible = false
dangerHud.Visible = false
playSplash("Был рад встрече)", function() if s then s:Destroy() end end)
end)
UserInputService.InputBegan:Connect(function(i, gp)
if not gp and (i.KeyCode == Enum.KeyCode.LeftAlt or i.KeyCode == Enum.KeyCode.RightAlt) and s.Parent then
f.Visible = not f.Visible
end
end)
local toggleTweenInfo = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local function addT(nm, ds, k)
local r = mk("TextButton", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = on[k] and T.cdOn or T.cd, BackgroundTransparency = 0.08, Text = "", AutoButtonColor = false, ZIndex = 7}, box)
mk("UICorner", {CornerRadius = UDim.new(0, 10)}, r)
local rs = mk("UIStroke", {Color = on[k] and T.glow or T.br, Transparency = on[k] and 0.12 or 0.4, Thickness = 1.1}, r)
local l1 = mk("TextLabel", {Size = UDim2.new(1, -58, 0, 22), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1, Text = nm, TextSize = 20, TextColor3 = T.tx, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, r)
font(l1, true)
local l2 = mk("TextLabel", {Size = UDim2.new(1, -58, 0, 18), Position = UDim2.new(0, 12, 0, 28), BackgroundTransparency = 1, Text = ds, TextSize = 15, TextColor3 = T.sb, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 8}, r)
font(l2, false)
local pl = mk("Frame", {Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -50, 0.5, -10), BackgroundColor3 = on[k] and T.rd or T.sd, ZIndex = 8}, r)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, pl)
local dt = mk("Frame", {Size = UDim2.new(0, 15, 0, 15), Position = on[k] and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 9}, pl)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, dt)
table.insert(toggleCards, {r = r, rs = rs, l1 = l1, l2 = l2, pl = pl, getState = function() return on[k] end})
r.MouseEnter:Connect(function() if not on[k] then TweenService:Create(r, TweenInfo.new(0.15), {BackgroundColor3 = T.cdHv}):Play() end end)
r.MouseLeave:Connect(function() if not on[k] then TweenService:Create(r, TweenInfo.new(0.15), {BackgroundColor3 = T.cd}):Play() end end)
r.MouseButton1Click:Connect(function()
on[k] = not on[k]
local v = on[k]
if not v and k == "hud" then dangerHud.Visible = false end
TweenService:Create(dt, toggleTweenInfo, {Position = v and UDim2.new(1, -17.5, 0.5, -7.5) or UDim2.new(0, 2.5, 0.5, -7.5)}):Play()
TweenService:Create(pl, toggleTweenInfo, {BackgroundColor3 = v and T.rd or T.sd}):Play()
TweenService:Create(r, toggleTweenInfo, {BackgroundColor3 = v and T.cdOn or T.cd}):Play()
TweenService:Create(rs, toggleTweenInfo, {Color = v and T.glow or T.br, Transparency = v and 0.12 or 0.4}):Play()
end)
end
addT("Safe Auto Parry", "Однократное нажатие F по скорости мяча", "parry")
addT("Humanizer (Anti-BAC)", "Случайный разброс таймингов (защита от кика)", "human")
addT("2D Danger Ring", "Индикатор цели на экране (без Part в мире)", "hud")
addT("Anti-AFK", "Защита от кика за бездействие", "afk")
applyTheme("crimson")
switchTab("combat")
playSplash("Вас приветствует shine!", function()
if s and s.Parent then
f.Visible = true
end
end)
lp.Idled:Connect(function()
if on.afk then
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end
end)
local function getRealBall()
local ballsFolder = workspace:FindFirstChild("Balls")
if not ballsFolder then return nil end
for _, b in ipairs(ballsFolder:GetChildren()) do
if b:IsA("BasePart") and b:GetAttribute("realBall") == true then
return b
end
end
return nil
end
local parriedThisTurn = false
local lastTarget = ""
local jitter = 0
local cn
cn = RunService.Heartbeat:Connect(function(dt)
if not s or not s.Parent then
cn:Disconnect()
return
end
borderGrad.Rotation = (borderGrad.Rotation + dt * 45) % 360
dot.BackgroundTransparency = 0.2 + math.abs(math.sin(tick() * 2.5)) * 0.55
local char = lp.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hrp or not hum or hum.Health <= 0 then
dangerHud.Visible = false
parriedThisTurn = false
return
end
local ball = getRealBall()
if not ball then
dangerHud.Visible = false
parriedThisTurn = false
stL.Text = "status: waiting ball..."
return
end
local target = tostring(ball:GetAttribute("target") or "")
if target ~= lastTarget then
lastTarget = target
parriedThisTurn = false
jitter = on.human and (math.random(-15, 18) / 1000) or 0
end
if target ~= lp.Name then
dangerHud.Visible = false
stL.Text = target ~= "" and ("target: " .. target) or "status: safe"
return
end
local vel = ball.AssemblyLinearVelocity
local speed = vel.Magnitude
local dist = (ball.Position - hrp.Position).Magnitude
if on.hud then
dangerHud.Visible = true
local ringSz = math.clamp(math.floor(190 - dist * 1.4), 70, 210)
dangerHud.Size = UDim2.new(0, ringSz, 0, ringSz)
dangerHud.Position = UDim2.new(0.5, -math.floor(ringSz / 2), 0.5, -math.floor(ringSz / 2))
else
dangerHud.Visible = false
end
stL.Text = string.format("INCOMING | spd: %d", math.floor(speed))
if not on.parry or parriedThisTurn then
return
end
local ping = 0.05
pcall(function()
ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
end)
local toPlayer = (hrp.Position - ball.Position).Unit
local approachSpeed = math.max(speed, vel:Dot(toPlayer))
local timeToImpact = dist / math.max(approachSpeed, 1)
local triggerWindow = math.clamp(0.24 + ping * 0.85 + jitter, 0.16, 0.55)
if timeToImpact <= triggerWindow or dist <= 13.5 then
parriedThisTurn = true
stL.Text = "status: PARRIED (F)"
triggerHumanParry()
end
end)

