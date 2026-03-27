-- إنشاء الواجهة البرمجية المطورة
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CodeBox = Instance.new("TextBox")
local ExecuteBtn = Instance.new("TextButton")
local ClearBtn = Instance.new("TextButton")
local StopBtn = Instance.new("TextButton")

-- إضافة الزوايا المنحنية (UICorners)
local UICorner_Main = Instance.new("UICorner")
local UICorner_Box = Instance.new("UICorner")
local UICorner_Exec = Instance.new("UICorner")
local UICorner_Clear = Instance.new("UICorner")
local UICorner_Stop = Instance.new("UICorner")

-- إعدادات الشاشة
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Name = "ProExecutor_V2"
ScreenGui.ResetOnSpawn = false

-- الإطار الرئيسي
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -175)
MainFrame.Size = UDim2.new(0, 450, 0, 350)
MainFrame.Active = true
MainFrame.Draggable = true -- قابل للسحب

UICorner_Main.CornerRadius = UDim.new(0, 15)
UICorner_Main.Parent = MainFrame

-- العنوان
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 5)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "PREMIUM EXECUTOR"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20

-- صندوق الكود (TextBox)
CodeBox.Name = "CodeBox"
CodeBox.Parent = MainFrame
CodeBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
CodeBox.Position = UDim2.new(0.05, 0, 0.15, 0)
CodeBox.Size = UDim2.new(0.9, 0, 0.6, 0)
CodeBox.ClearTextOnFocus = false
CodeBox.Font = Enum.Font.Code
CodeBox.MultiLine = true
CodeBox.PlaceholderText = "-- الصق السكربت هنا..."
CodeBox.Text = ""
CodeBox.TextColor3 = Color3.fromRGB(0, 255, 127)
CodeBox.TextSize = 14
CodeBox.TextXAlignment = Enum.TextXAlignment.Left
CodeBox.TextYAlignment = Enum.TextYAlignment.Top

UICorner_Box.Parent = CodeBox

-- [1] زر التشغيل (Execute)
ExecuteBtn.Name = "ExecuteBtn"
ExecuteBtn.Parent = MainFrame
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 100)
ExecuteBtn.Position = UDim2.new(0.05, 0, 0.8, 0)
ExecuteBtn.Size = UDim2.new(0.28, 0, 0.12, 0)
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.Text = "تشغيل"
ExecuteBtn.TextColor3 = Color3.white
ExecuteBtn.TextSize = 14
UICorner_Exec.Parent = ExecuteBtn

-- [2] زر المسح (Clear)
ClearBtn.Name = "ClearBtn"
ClearBtn.Parent = MainFrame
ClearBtn.BackgroundColor3 = Color3.fromRGB(200, 160, 0)
ClearBtn.Position = UDim2.new(0.36, 0, 0.8, 0)
ClearBtn.Size = UDim2.new(0.28, 0, 0.12, 0)
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.Text = "مسح الكود"
ClearBtn.TextColor3 = Color3.white
ClearBtn.TextSize = 14
UICorner_Clear.Parent = ClearBtn

-- [3] زر الإيقاف (Stop)
StopBtn.Name = "StopBtn"
StopBtn.Parent = MainFrame
StopBtn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
StopBtn.Position = UDim2.new(0.67, 0, 0.8, 0)
StopBtn.Size = UDim2.new(0.28, 0, 0.12, 0)
StopBtn.Font = Enum.Font.GothamBold
StopBtn.Text = "إيقاف الكل"
StopBtn.TextColor3 = Color3.white
StopBtn.TextSize = 14
UICorner_Stop.Parent = StopBtn

---------------- الوظائف البرمجية ----------------

local currentScriptThread = nil

-- وظيفة التشغيل
ExecuteBtn.MouseButton1Click:Connect(function()
	local code = CodeBox.Text
	if code ~= "" then
		-- محاولة تشغيل الكود في Thread منفصل لسهولة التحكم
		currentScriptThread = task.spawn(function()
			local success, err = pcall(function()
				local func = loadstring(code)
				if func then
					func()
				else
					warn("خطأ في السكربت: قواعد الكود غير صحيحة")
				end
			end)
			if not success then
				warn("خطأ أثناء التنفيذ: " .. err)
			end
		end)
	end
end)

-- وظيفة مسح الكود
ClearBtn.MouseButton1Click:Connect(function()
	CodeBox.Text = ""
end)

-- وظيفة الإيقاف (تعطيل السكربت الحالي)
StopBtn.MouseButton1Click:Connect(function()
	if currentScriptThread then
		task.cancel(currentScriptThread)
		print("تم إيقاف تشغيل السكربت الحالي بنجاح.")
		currentScriptThread = nil
	else
		print("لا يوجد سكربت يعمل حالياً لإيقافه.")
	end
end)

-- تأثيرات بصرية للأزرار عند التمرير
local function addHover(btn, hoverCol, originalCol)
	btn.MouseEnter:Connect(function() btn.BackgroundColor3 = hoverCol end)
	btn.MouseLeave:Connect(function() btn.BackgroundColor3 = originalCol end)
end

addHover(ExecuteBtn, Color3.fromRGB(0, 200, 120), Color3.fromRGB(0, 170, 100))
addHover(ClearBtn, Color3.fromRGB(230, 190, 0), Color3.fromRGB(200, 160, 0))
addHover(StopBtn, Color3.fromRGB(220, 0, 0), Color3.fromRGB(180, 0, 0))
