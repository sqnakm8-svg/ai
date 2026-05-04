-- [[ GOTI ANIME SYSTEM - K22V8_8 ]] --

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GotiAnimeHub"
ScreenGui.Parent = game.CoreGui

-- [ 1. زر البداية (الدائرة الملونة) ] --
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 65, 0, 65)
OpenBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
OpenBtn.Text = "K22V8"
OpenBtn.TextColor3 = Color3.new(1, 1, 1)
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
local UICorner_Open = Instance.new("UICorner", OpenBtn)
UICorner_Open.CornerRadius = UDim.new(1, 0)

-- تأثير الألوان المتحركة (RGB) للدائرة
task.spawn(function()
    while wait() do
        OpenBtn.BorderColor3 = Color3.fromHSV(tick() % 5 / 5, 1, 1)
        OpenBtn.TextColor3 = Color3.fromHSV(tick() % 5 / 5, 1, 1)
    end
end)

-- [ 2. الواجهة الرئيسية ] --
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 550, 0, 350)
MainFrame.Position = UDim2.new(0.5, -275, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Visible = false
MainFrame.ClipsDescendants = true
local UICorner_Main = Instance.new("UICorner", MainFrame)
UICorner_Main.CornerRadius = UDim.new(0, 20)

-- صورة تانجيرو (الخلفية)
local TanjiroImg = Instance.new("ImageLabel", MainFrame)
TanjiroImg.Size = UDim2.new(0.4, 0, 0.8, 0)
TanjiroImg.Position = UDim2.new(0.6, 0, 0.2, 0)
TanjiroImg.Image = "rbxassetid://6073740214" -- معرف صورة تانجيرو
TanjiroImg.BackgroundTransparency = 1
TanjiroImg.ImageTransparency = 0.6

-- شريط العناوين والأقسام
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0.25, 0, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)

local Tab1Btn = Instance.new("TextButton", Sidebar)
Tab1Btn.Text = "فحص الثغرات"
Tab1Btn.Size = UDim2.new(1, 0, 0, 50)
Tab1Btn.Position = UDim2.new(0,0,0.2,0)
Tab1Btn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
Tab1Btn.BackgroundTransparency = 0.8

local Tab2Btn = Instance.new("TextButton", Sidebar)
Tab2Btn.Text = "ذكاء اصطناعي"
Tab2Btn.Size = UDim2.new(1, 0, 0, 50)
Tab2Btn.Position = UDim2.new(0,0,0.4,0)
Tab2Btn.BackgroundTransparency = 1

local Tab3Btn = Instance.new("TextButton", Sidebar)
Tab3Btn.Text = "الثغرات المكتشفة"
Tab3Btn.Size = UDim2.new(1, 0, 0, 50)
Tab3Btn.Position = UDim2.new(0,0,0.6,0)
Tab3Btn.BackgroundTransparency = 1

-- [ 3. منطق الصفحات ] --
local Pages = Instance.new("Frame", MainFrame)
Pages.Size = UDim2.new(0.7, 0, 0.8, 0)
Pages.Position = UDim2.new(0.28, 0, 0.15, 0)
Pages.BackgroundTransparency = 1

-- صفحة الثغرات
local ScanPage = Instance.new("Frame", Pages)
ScanPage.Size = UDim2.new(1,0,1,0)
local ScanStart = Instance.new("TextButton", ScanPage)
ScanStart.Text = "بدء فحص الماب"
ScanStart.Size = UDim2.new(0.8,0,0,50)
ScanStart.BackgroundColor3 = Color3.fromRGB(0, 100, 0)

-- صفحة الذكاء الاصطناعي
local AIPage = Instance.new("Frame", Pages)
AIPage.Size = UDim2.new(1,0,1,0)
AIPage.Visible = false
local ChatBox = Instance.new("TextBox", AIPage)
ChatBox.PlaceholderText = "اسأل الذكاء الاصطناعي..."
ChatBox.Size = UDim2.new(0.9, 0, 0, 40)
ChatBox.Position = UDim2.new(0,0,0.8,0)
local ChatLogs = Instance.new("TextLabel", AIPage)
ChatLogs.Text = "مرحباً قوطي! كيف أساعدك اليوم؟"
ChatLogs.Size = UDim2.new(0.9, 0, 0.7, 0)
ChatLogs.TextColor3 = Color3.new(1,1,1)

-- صفحة النتائج (القسم الثالث)
local ResultPage = Instance.new("ScrollingFrame", Pages)
ResultPage.Visible = false
ResultPage.Size = UDim2.new(1,0,1,0)
ResultPage.CanvasSize = UDim2.new(0,0,2,0)

-- [ الوظائف ] --

OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- محاكي فحص الثغرات
ScanStart.MouseButton1Click:Connect(function()
    ScanStart.Text = "جاري البحث عن ثغرات..."
    wait(2)
    local bugs = {"ثغرة RemoteEvent مكشوفة", "ضعف في نظام الحماية (Anti-Cheat)", "إمكانية تعديل العملة (Currency Lib)"}
    for i, bug in pairs(bugs) do
        local b = Instance.new("TextLabel", ResultPage)
        b.Text = "تم اكتشاف: " .. bug
        b.Size = UDim2.new(1,0,0,30)
        b.Position = UDim2.new(0,0,0, (i-1)*35)
        b.TextColor3 = Color3.fromRGB(0, 255, 0)
        b.BackgroundTransparency = 0.9
    end
    ScanStart.Text = "اكتمل الفحص! اذهب لقسم النتائج"
end)

-- محاكي الذكاء الاصطناعي
ChatBox.FocusLost:Connect(function(enter)
    if enter then
        local msg = ChatBox.Text
        ChatLogs.Text = "أنت: " .. msg .. "\nالذكاء: جاري التفكير..."
        wait(1)
        ChatLogs.Text = "الذكاء الاصطناعي: أنا معك يا قوطي، بخصوص " .. msg .. " هذا الأمر متاح حالياً."
        ChatBox.Text = ""
    end
end)

-- التنقل بين الأقسام
Tab1Btn.MouseButton1Click:Connect(function() ScanPage.Visible = true AIPage.Visible = false ResultPage.Visible = false end)
Tab2Btn.MouseButton1Click:Connect(function() ScanPage.Visible = false AIPage.Visible = true ResultPage.Visible = false end)
Tab3Btn.MouseButton1Click:Connect(function() ScanPage.Visible = false AIPage.Visible = false ResultPage.Visible = true end)
