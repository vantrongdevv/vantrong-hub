
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local CONFIG_DIR = "VANTRONG_HUB"
local KEY_FILE = CONFIG_DIR .. "/script_key.txt"
local LAST_FILE = CONFIG_DIR .. "/loader_last.txt"
local LANG_FILE = CONFIG_DIR .. "/language.txt"

local ACCESS_KEY = "VANTRONGCRACKIOS"

local SCRIPTS = {
	{ Id = "farm", Name = "Farm", Desc = "Leveling & all-in-one", Icon = "F",
		Color = Color3.fromRGB(90, 170, 255),
		Url = "https://api.luarmor.net/files/v4/loaders/0c798bef01ff2bf1db2c33d1bfe675df.lua" },
	{ Id = "dungeon", Name = "Dungeon", Desc = "Auto dungeon", Icon = "D",
		Color = Color3.fromRGB(170, 125, 255),
		Url = "https://api.luarmor.net/files/v4/loaders/00822ba253933e672aff8de95faca76e.lua" },
	{ Id = "kaitun", Name = "Kaitun 3000", Desc = "Kaitun to level 3000", Icon = "K",
		Color = Color3.fromRGB(255, 175, 95),
		Url = "https://api.luarmor.net/files/v4/loaders/b4b08f554aa8f27eee7b28363698a439.lua" },
	{ Id = "kaitunv4", Name = "Kaitun V4", Desc = "Kaitun V4 team farm", Icon = "V",
		Color = Color3.fromRGB(80, 215, 200),
		Url = "https://api.luarmor.net/files/v4/loaders/f2e422bd0a87d4b6dd20e4928ddfed4d.lua" },
	{ Id = "godmax", Name = "Kaitun GodMax", Desc = "Kaitun to Godhuman", Icon = "G",
		Color = Color3.fromRGB(255, 215, 110),
		Url = "https://api.luarmor.net/files/v4/loaders/580ebfe220a14288d26b374b1134ea80.lua" },
	{ Id = "hopboss", Name = "Hop Boss", Desc = "Server hop boss hunt", Icon = "H",
		Color = Color3.fromRGB(255, 105, 150),
		Url = "https://api.luarmor.net/files/v4/loaders/96ec0064df14108352b7e0928142b611.lua" },
}

local env = (type(getgenv) == "function" and getgenv()) or _G
for _, k in ipairs({ "RJR_LOADER_GUI", "RJR_LOADER_BLUR", "VANTRONG_LOADER_GUI", "VANTRONG_LOADER_BLUR" }) do
	if env[k] then
		pcall(function() env[k]:Destroy() end)
		env[k] = nil
	end
end

local function Trim(s)
	if type(s) ~= "string" then return "" end
	return (s:match("^%s*(.-)%s*$"))
end

local function ReadFile(path)
	if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
	local ok, raw = pcall(function()
		return isfile(path) and readfile(path) or nil
	end)
	if not ok then return nil end
	raw = Trim(raw)
	return raw ~= "" and raw or nil
end

local function WriteFile(path, text)
	if type(writefile) ~= "function" then return end
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
			makefolder(CONFIG_DIR)
		end
		writefile(path, text)
	end)
end

local function LoadSavedKey()
	for _, name in ipairs({ "script_key", "Key" }) do
		local v = Trim(env[name])
		if v ~= "" then return v end
	end
	return ReadFile(KEY_FILE) or ""
end

local function ApplyKey(key)
	env.script_key = key
	env.Key = key
	_G.script_key = key
	script_key = key
	WriteFile(KEY_FILE, key)
end

local LANG_OPTIONS = {
	{ Code = "", Label = "Auto" },
	{ Code = "en", Label = "English" },
	{ Code = "zh", Label = "中文" },
	{ Code = "es", Label = "Español" },
	{ Code = "th", Label = "ไทย" },
	{ Code = "vi", Label = "Tiếng Việt" },
}

local language = type(env.VANTRONG_Language) == "string" and env.VANTRONG_Language or ReadFile(LANG_FILE) or "vi"
env.VANTRONG_Language = language ~= "" and language or nil

local ZH = {
	["Auto"] = "默认",
	["Leveling & all-in-one"] = "练级与全功能",
	["Auto dungeon"] = "自动地牢",
	["Kaitun to level 3000"] = "开荒到 3000 级",
	["Kaitun V4 team farm"] = "V4 三人队伍挂机",
	["Kaitun to Godhuman"] = "开荒到神人拳",
	["Server hop boss hunt"] = "换服打 Boss",
	["Select script"] = "选择脚本",
	["Language"] = "语言",
	["Key"] = "卡密",
	["Paste your key here"] = "在这里粘贴卡密",
	["Get key"] = "获取卡密",
	["Enter key to open menu"] = "输入卡密进入菜单",
	["Wrong key. Try again"] = "卡密错误，请重试",
	["Key accepted, opening menu…"] = "卡密正确，正在打开菜单…",
	["Copied"] = "已复制",
	["Join our Discord"] = "加入 Discord",
	["Link copied"] = "链接已复制",
	["Launch"] = "启动",
	["Launch anyway"] = "仍然启动",
	["Launching…"] = "启动中…",
	["Checking key…"] = "检查中…",
	["Checking your key…"] = "正在检查卡密…",
	["Your key is saved for server hops"] = "卡密会保存，换服后无需重填",
	["Key link copied, open it in your browser"] = "卡密链接已复制，请在浏览器打开",
	["Clipboard not supported, link pasted into the box"] = "不支持剪贴板，链接已填入输入框",
	["Discord link copied, paste it in your browser"] = "Discord 链接已复制，请粘贴到浏览器",
	["Enter your key first"] = "请先填写卡密",
	["Select a script first"] = "请先选择脚本",
	["Key valid, %s"] = "卡密有效，%s",
	["lifetime key"] = "永久卡密",
	["expires soon"] = "即将过期",
	["expires in %dd %dh"] = "剩余 %d 天 %d 小时",
	["expires in %dh %dm"] = "剩余 %d 小时 %d 分",
	["expires in %dm"] = "剩余 %d 分钟",
	["Key server timed out. Click again to launch anyway"] = "卡密服务器超时，再点一次仍然启动",
	["Could not reach the key server. Click again to launch anyway"] = "连不上卡密服务器，再点一次仍然启动",
	["Key check failed: %s"] = "卡密检查失败: %s",
	["Key expired. Click Get key for a new one"] = "卡密已过期，点「获取卡密」换一个",
	["This key is blacklisted. Contact us on Discord"] = "该卡密已被拉黑，请到 Discord 联系我们",
	["Key is locked to another device. Reset HWID (Get key page or Discord bot)"] = "卡密已绑定其他设备，请重置 HWID（获取卡密页面或 Discord 机器人）",
	["Key does not exist. Check it or get a new one"] = "卡密不存在，请检查或重新获取",
	["Invalid key format. Paste the full 32-character key"] = "卡密格式错误，请粘贴完整的 32 位卡密",
	["This script is unavailable right now. Report it on Discord"] = "该脚本暂时不可用，请到 Discord 反馈",
	["Your executor is not supported by the key system"] = "卡密系统不支持你的执行器",
	["Key check blocked by security. Try again"] = "卡密检查被安全机制拦截，请重试",
	["Your system clock is wrong. Sync it and try again"] = "系统时间不准，请同步后重试",
	["Key server error. Try again or launch anyway"] = "卡密服务器出错，请重试或仍然启动",
	["Failed to load %s. Re-run the loader."] = "%s 加载失败，请重新执行加载器",
}

local XL = {
	["Auto"] = { "Auto", "อัตโนมัติ", "Mặc định" },
	["Leveling & all-in-one"] = { "Subir nivel y todo en uno", "ฟาร์มเลเวลและครบทุกฟังก์ชัน", "Cày cấp và đa năng" },
	["Auto dungeon"] = { "Mazmorra automática", "ดันเจี้ยนอัตโนมัติ", "Tự động phó bản" },
	["Kaitun to level 3000"] = { "Kaitun hasta nivel 3000", "ไคตุนถึงเลเวล 3000", "Kaitun đến cấp 3000" },
	["Kaitun V4 team farm"] = { "Farm V4 en equipo", "ฟาร์ม V4 แบบทีม", "Farm V4 theo đội" },
	["Kaitun to Godhuman"] = { "Kaitun hasta Godhuman", "ไคตุนจนได้ Godhuman", "Kaitun đến Godhuman" },
	["Server hop boss hunt"] = { "Cambiar de servidor para cazar jefes", "ย้ายเซิร์ฟล่าบอส", "Đổi máy chủ săn boss" },
	["Select script"] = { "Elige un script", "เลือกสคริปต์", "Chọn script" },
	["Language"] = { "Idioma", "ภาษา", "Ngôn ngữ" },
	["Key"] = { "Clave", "คีย์", "Key" },
	["Paste your key here"] = { "Pega tu clave aquí", "วางคีย์ของคุณที่นี่", "Dán key của bạn vào đây" },
	["Get key"] = { "Obtener", "รับคีย์", "Lấy key" },
	["Enter key to open menu"] = { "Introduce la clave para abrir el menú", "ใส่คีย์เพื่อเข้าสู่เมนู", "Nhập key để vào menu" },
	["Wrong key. Try again"] = { "Clave incorrecta. Inténtalo de nuevo", "คีย์ไม่ถูกต้อง ลองอีกครั้ง", "Sai key. Nhập lại" },
	["Key accepted, opening menu…"] = { "Clave aceptada, abriendo menú…", "คีย์ถูกต้อง กำลังเปิดเมนู…", "Key đúng, đang mở menu…" },
	["Copied"] = { "Copiado", "คัดลอกแล้ว", "Đã chép" },
	["Join our Discord"] = { "Únete a nuestro Discord", "เข้าร่วม Discord ของเรา", "Tham gia Discord" },
	["Link copied"] = { "Enlace copiado", "คัดลอกลิงก์แล้ว", "Đã sao chép liên kết" },
	["Launch"] = { "Iniciar", "เริ่ม", "Khởi chạy" },
	["Launch anyway"] = { "Iniciar de todos modos", "เริ่มต่อไป", "Vẫn khởi chạy" },
	["Launching…"] = { "Iniciando…", "กำลังเริ่ม…", "Đang khởi chạy…" },
	["Checking key…"] = { "Comprobando…", "กำลังตรวจ…", "Đang kiểm tra…" },
	["Checking your key…"] = { "Comprobando tu clave…", "กำลังตรวจสอบคีย์ของคุณ…", "Đang kiểm tra key của bạn…" },
	["Your key is saved for server hops"] = { "Tu clave se guarda al cambiar de servidor", "คีย์จะถูกบันทึกไว้ใช้ตอนย้ายเซิร์ฟ", "Key được lưu để dùng khi đổi máy chủ" },
	["Key link copied, open it in your browser"] = { "Enlace copiado, ábrelo en tu navegador", "คัดลอกลิงก์คีย์แล้ว เปิดในเบราว์เซอร์", "Đã chép liên kết, hãy mở bằng trình duyệt" },
	["Clipboard not supported, link pasted into the box"] = { "Sin portapapeles, el enlace está en la casilla", "ไม่รองรับคลิปบอร์ด ลิงก์ถูกใส่ในช่องแล้ว", "Không hỗ trợ clipboard, liên kết đã dán vào ô" },
	["Discord link copied, paste it in your browser"] = { "Enlace de Discord copiado, pégalo en tu navegador", "คัดลอกลิงก์ Discord แล้ว วางในเบราว์เซอร์", "Đã chép liên kết Discord, dán vào trình duyệt" },
	["Enter your key first"] = { "Primero introduce tu clave", "กรุณาใส่คีย์ก่อน", "Hãy nhập key trước" },
	["Select a script first"] = { "Primero elige un script", "กรุณาเลือกสคริปต์ก่อน", "Hãy chọn script trước" },
	["Key valid, %s"] = { "Clave válida, %s", "คีย์ใช้ได้ %s", "Key hợp lệ, %s" },
	["lifetime key"] = { "clave de por vida", "คีย์ถาวร", "key vĩnh viễn" },
	["expires soon"] = { "caduca pronto", "ใกล้หมดอายุ", "sắp hết hạn" },
	["expires in %dd %dh"] = { "caduca en %dd %dh", "หมดอายุใน %d วัน %d ชม.", "còn %d ngày %d giờ" },
	["expires in %dh %dm"] = { "caduca en %dh %dm", "หมดอายุใน %d ชม. %d นาที", "còn %d giờ %d phút" },
	["expires in %dm"] = { "caduca en %dm", "หมดอายุใน %d นาที", "còn %d phút" },
	["Key server timed out. Click again to launch anyway"] = { "El servidor de claves no responde. Pulsa otra vez para iniciar", "เซิร์ฟเวอร์คีย์หมดเวลา กดอีกครั้งเพื่อเริ่มต่อ", "Máy chủ key quá hạn. Bấm lại để vẫn khởi chạy" },
	["Could not reach the key server. Click again to launch anyway"] = { "No se pudo conectar. Pulsa otra vez para iniciar", "ติดต่อเซิร์ฟเวอร์คีย์ไม่ได้ กดอีกครั้งเพื่อเริ่มต่อ", "Không kết nối được máy chủ key. Bấm lại để vẫn chạy" },
	["Key check failed: %s"] = { "Error al comprobar la clave: %s", "ตรวจสอบคีย์ไม่สำเร็จ: %s", "Kiểm tra key thất bại: %s" },
	["Key expired. Click Get key for a new one"] = { "Clave caducada. Pulsa Obtener para otra", "คีย์หมดอายุ กดรับคีย์เพื่อรับใหม่", "Key hết hạn. Bấm Lấy key để nhận key mới" },
	["This key is blacklisted. Contact us on Discord"] = { "Clave bloqueada. Contáctanos en Discord", "คีย์นี้ถูกแบน ติดต่อเราใน Discord", "Key bị cấm. Liên hệ chúng tôi trên Discord" },
	["Key is locked to another device. Reset HWID (Get key page or Discord bot)"] = { "Clave ligada a otro equipo. Reinicia el HWID (web o bot de Discord)", "คีย์ผูกกับเครื่องอื่น รีเซ็ต HWID (หน้ารับคีย์หรือบอท Discord)", "Key đã gắn máy khác. Reset HWID (trang lấy key hoặc bot Discord)" },
	["Key does not exist. Check it or get a new one"] = { "La clave no existe. Revísala u obtén otra", "ไม่มีคีย์นี้ ตรวจสอบหรือรับใหม่", "Key không tồn tại. Kiểm tra lại hoặc lấy key mới" },
	["Invalid key format. Paste the full 32-character key"] = { "Formato inválido. Pega la clave completa de 32 caracteres", "รูปแบบคีย์ผิด วางคีย์ให้ครบ 32 ตัว", "Sai định dạng. Dán đủ key 32 ký tự" },
	["This script is unavailable right now. Report it on Discord"] = { "Script no disponible ahora. Avísanos en Discord", "สคริปต์นี้ใช้ไม่ได้ชั่วคราว แจ้งใน Discord", "Script tạm thời không dùng được. Báo trên Discord" },
	["Your executor is not supported by the key system"] = { "El sistema de claves no admite tu ejecutor", "ระบบคีย์ไม่รองรับตัวรันของคุณ", "Hệ thống key không hỗ trợ executor của bạn" },
	["Key check blocked by security. Try again"] = { "Comprobación bloqueada por seguridad. Reintenta", "การตรวจคีย์ถูกบล็อกเพื่อความปลอดภัย ลองใหม่", "Bị chặn vì bảo mật. Hãy thử lại" },
	["Your system clock is wrong. Sync it and try again"] = { "El reloj del sistema está mal. Sincronízalo y reintenta", "เวลาเครื่องไม่ตรง ซิงค์แล้วลองใหม่", "Đồng hồ máy sai. Đồng bộ rồi thử lại" },
	["Key server error. Try again or launch anyway"] = { "Error del servidor de claves. Reintenta o inicia igualmente", "เซิร์ฟเวอร์คีย์ผิดพลาด ลองใหม่หรือเริ่มต่อ", "Lỗi máy chủ key. Thử lại hoặc vẫn khởi chạy" },
	["Failed to load %s. Re-run the loader."] = { "No se pudo cargar %s. Ejecuta el cargador otra vez.", "โหลด %s ไม่สำเร็จ รันตัวโหลดอีกครั้ง", "Không tải được %s. Hãy chạy lại loader." },
}

local XL_COLUMN = { es = 1, th = 2, vi = 3 }

local function Tr(text, ...)
	local out
	if language == "zh" then
		out = ZH[text]
	elseif XL_COLUMN[language] and XL[text] then
		out = XL[text][XL_COLUMN[language]]
	end
	out = out or text
	if select("#", ...) > 0 then out = out:format(...) end
	return out
end

local localized = {}
local function Render(obj, entry)
	local args = {}
	for i, v in ipairs(entry.Args) do
		args[i] = type(v) == "function" and v() or v
	end
	obj[entry.Prop] = Tr(entry.Text, table.unpack(args))
end
local function Say(obj, text, ...)
	local entry = { Prop = "Text", Text = text, Args = { ... } }
	localized[obj] = entry
	Render(obj, entry)
end

local function SetLanguage(code)
	language = code
	env.VANTRONG_Language = code ~= "" and code or nil
	WriteFile(LANG_FILE, code)
	for obj, entry in pairs(localized) do Render(obj, entry) end
end

local function KeyOk(key)
	return string.upper(Trim(key)) == ACCESS_KEY
end

local function GuiParent()
	if type(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local ok, core = pcall(function() return game:GetService("CoreGui") end)
	if ok and core then return core end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local WHITE = Color3.new(1, 1, 1)
local C = {
	Panel = Color3.fromRGB(19, 21, 27),
	Banner = Color3.fromRGB(8, 9, 12),
	Text = Color3.fromRGB(236, 239, 245),
	Sub = Color3.fromRGB(146, 152, 168),
	Dim = Color3.fromRGB(104, 110, 126),
	Mark = Color3.fromRGB(196, 206, 232),
	Ink = Color3.fromRGB(16, 18, 24),
	Good = Color3.fromRGB(52, 211, 153),
	Bad = Color3.fromRGB(248, 113, 113),
}

local function Face(weight)
	local ok, f = pcall(function()
		return Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight[weight or "Medium"])
	end)
	return ok and f or nil
end
local FONT = { Medium = Face("Medium"), SemiBold = Face("SemiBold"), Bold = Face("Bold") }

local function New(class, props, children)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	for _, c in ipairs(children or {}) do c.Parent = o end
	return o
end

local function Tween(o, t, props, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function Set(o, t, props, style)
	if t <= 0 then
		for k, v in pairs(props) do o[k] = v end
	else
		Tween(o, t, props, style)
	end
end

local function Corner(r) return New("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function Stroke(color, transparency)
	return New("UIStroke", {
		Color = color or WHITE,
		Transparency = transparency or 0.9,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function Text(props)
	props.BackgroundTransparency = 1
	props.TextColor3 = props.TextColor3 or C.Text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.Font = Enum.Font.GothamMedium
	local face = FONT[props.Weight or "Medium"]
	props.Weight = nil
	local label = New("TextLabel", props)
	if face then label.FontFace = face end
	return label
end

local alive = true

local DISCORD_URL = "https://discord.gg/rjrhub"
local DISCORD_ICON_B64 = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAElUlEQVR42u2aUWtdRRCAv7P3GGkIjREt1bYpEbQVWgxWbCV5EVoV8S3UHxDf+1IU3/si8Z8Eig8VkSJIQbERDRUFjT6I1mKqUi2Uprb3nvFlJky3e+6555zb9hYzsNx7d3dmZ3ZnZmdmbyYiPMgQeMBhS4D7DXlDvCxqAvRq0ug4XN/qMVLDiIO2JszWFarQNpQTMDXzRB8CdgPPAk8CfwMfJE7IQ7zDC8CjwEXge+A34FbJuo1PoON2e1YXnQX2A9PAmI79AzwOdGuo7p/AI/r7JvAr8ANwATitnzEPtQQIKv0c8C7wesLojeFLwBFl5AngKeAZYELHrwE/Ar/oTo8B54FdJZpQAB8B7wGfO17uBBFJtY5+npLb4ZaIdEWkJyJFNHZVRK5INVzRuR4KpdnVNTycini6rQ3CfFdbHTBGfGtCo1slRKxCpm+HgK9URToJg0wepjPgYczDebwceAH4OraJUEJ8qY83qbobhjUvnrsU8XiHEZtkLwIrajSjclMbL4eBL/0phEhagEWVsmB0oFCeFmP1sxOwK30C+AnYOaInsA48rW45AyQ49QE4qsz3RizQC8rTTuVxk+cQGcbxpkHVPQDj67jnOehRmKua19+jGGYbr/PKaw/IgjOI/Xq1Sw03dy/B7HSX8ooJYPr/qnNP2YCG1dVWNDTMOvimKR3lFaDjg6SjNW5I8wq5tlBTiKb4WcRrYW50AvgZeGwAFbLxVeATR/D5AdWvDb6N/wXMANcsKJrToKnXJ7gqXBR6IhEEnojmDBtfIh7nfDR60oXL/aLDODLMtaUi2GHjS8TjSS/AcoUAtiN/iMi4Lhjc7gXtG9c5Eu1iW/yUAMsisunvZyrKLGZg54HriVzVvl/XOWXjTfFTOfqM/ZjS/LafB7Kb+XKfcNj6LyfC3rb4KU80DUwFTdJ3VHgA69/TJ1K1iHFPYjPa4qcutB3AbNDsq6p8Ycd2RE/MB4D++5TOidWxLX6ZSh8KTn0GuQUntVJQuPjJ4pJCxyYTt3lb/DKYRkTODOC6Yh/8vohsd15ku/ZV3SVt8WOXfCYTkW+BAzUSGJt3CfhM++Y1yBqERlt8T+O7TER+10ShThTai3S4rO9u4Ruv63nD0LkT1UpDjcWHgb9pWzmw4QhlDZOMrEWC0iT7s+xsIwDnlFid2Fxcud2Y6DpvIiU45n26Tg182b5ODhGAc5mI7AaWgZcifaxKLS/q1T+pNpRarIjeFmJYB64C4+4C61dW8Wr2BfCm5QNjwGtaOFoA9kWIPncOwKfAG1qNHtf5zwGv6M2+F3g4YuJfrU5fAM4C3wBrugljwIfAy7pmx52Y38g1Lb2vAB8DNxGRLIrLt4nIWyKymogCN9RPL+rcvKQ4vFdEjonI29qOaV+qwmw0FpX2RiIqXlWetkW42eYXF5/7vgUROSsiNyKCBx1OpuFwXlYCTwiYK46ncTBa44auvRBtcu5wkg8cmSskGezT4z2sz0FLfTxI/ADIAA95RusdfbZaUTVdS7heqfvEdD/rpN72Wr1ShqiKd7dfKRn0pTLb+q/ElgD/cwH+A+5woRgOqVBwAAAAAElFTkSuQmCC"
local function DecodeBase64(data)
	local native = (crypt and (crypt.base64decode or crypt.base64_decode)) or base64_decode
	if type(native) == "function" then
		local ok, out = pcall(native, data)
		if ok and type(out) == "string" and #out > 0 then return out end
	end
	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local values = {}
	for i = 1, #alphabet do values[alphabet:sub(i, i)] = i - 1 end
	local out = {}
	for i = 1, #data, 4 do
		local c3, c4 = data:sub(i + 2, i + 2), data:sub(i + 3, i + 3)
		local n = (values[data:sub(i, i)] or 0) * 262144 + (values[data:sub(i + 1, i + 1)] or 0) * 4096
			+ (values[c3] or 0) * 64 + (values[c4] or 0)
		out[#out + 1] = string.char(math.floor(n / 65536) % 256)
		if c3 ~= "=" and c3 ~= "" then out[#out + 1] = string.char(math.floor(n / 256) % 256) end
		if c4 ~= "=" and c4 ~= "" then out[#out + 1] = string.char(n % 256) end
	end
	return table.concat(out)
end
local function DiscordIconAsset()
	local loader = getcustomasset or getsynasset
	if type(loader) ~= "function" or type(writefile) ~= "function" then return nil end
	local ok, asset = pcall(function()
		local path = CONFIG_DIR .. "/discord_icon_v1.png"
		if not (type(isfile) == "function" and isfile(path)) then
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
				makefolder(CONFIG_DIR)
			end
			writefile(path, DecodeBase64(DISCORD_ICON_B64))
		end
		return loader(path)
	end)
	return ok and type(asset) == "string" and asset ~= "" and asset or nil
end
local DISCORD_ICON = DiscordIconAsset()

local BANNER_B64 = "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"

local function BannerAsset()
	local loader = getcustomasset or getsynasset
	if type(loader) ~= "function" or type(writefile) ~= "function" then return nil end
	local ok, asset = pcall(function()
		local path = CONFIG_DIR .. "/banner.png"
		if not (type(isfile) == "function" and isfile(path)) then
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
				makefolder(CONFIG_DIR)
			end
			writefile(path, DecodeBase64(BANNER_B64))
		end
		return loader(path)
	end)
	return ok and type(asset) == "string" and asset ~= "" and asset or nil
end
local BANNER_ASSET = BannerAsset()

do
	local assets = {}
	if BANNER_ASSET then table.insert(assets, BANNER_ASSET) end
	if DISCORD_ICON then table.insert(assets, DISCORD_ICON) end
	if #assets > 0 then
		local done = false
		task.spawn(function()
			pcall(function() game:GetService("ContentProvider"):PreloadAsync(assets) end)
			done = true
		end)
		local t0 = os.clock()
		while not done and os.clock() - t0 < 3 do task.wait() end
	end
end

local W, PAD = 372, 14
local BANNER_H = math.floor((W - PAD * 2) / 4 + 0.5)
local LIST_LABEL_Y = PAD + BANNER_H + 16
local LIST_Y = LIST_LABEL_Y + 22
local ROW_H, ROW_GAP = 46, 4
local LIST_H = #SCRIPTS * ROW_H + (#SCRIPTS - 1) * ROW_GAP
local LANG_Y = LIST_Y + LIST_H + 12
local LANG_H = 60
local KEY_Y = LANG_Y + 18 + LANG_H + 14
local DISCORD_Y = KEY_Y + 22 + 40 + 10
local STATUS_Y = DISCORD_Y + 38 + 8
local RUN_Y = STATUS_Y + 38
local H = RUN_Y + 42 + 34

local gui = New("ScreenGui", {
	Name = "VANTRONG_Loader",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
})
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
gui.Parent = GuiParent()
env.VANTRONG_LOADER_GUI = gui

local blur = New("BlurEffect", { Size = 0, Name = "VANTRONG_LoaderBlur", Parent = Lighting })
env.VANTRONG_LOADER_BLUR = blur

local dim = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Parent = gui,
})

local holder = New("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(W, H),
	BackgroundTransparency = 1,
	Parent = gui,
})
local fitScale = New("UIScale", { Parent = holder })
local function Refit()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	fitScale.Scale = math.min(1, (vp.X - 24) / W, (vp.Y - 24) / H)
end
Refit()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Refit)
end

local win = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Parent = holder,
})
local winScale = New("UIScale", { Scale = 0.95, Parent = win })

New("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 8),
	Size = UDim2.new(1, 24, 1, 24),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.6,
	BorderSizePixel = 0,
	Parent = win,
}, { Corner(28) })

local panel = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Panel,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	Parent = win,
}, { Corner(20), Stroke(WHITE, 0.9) })

local banner = New("ImageLabel", {
	Size = UDim2.new(1, -PAD * 2, 0, BANNER_H),
	Position = UDim2.fromOffset(PAD, PAD),
	BackgroundColor3 = C.Banner,
	BackgroundTransparency = 0,
	Image = BANNER_ASSET or "",
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 2,
	Parent = panel,
}, { Corner(14), Stroke(WHITE, 0.92) })

if not BANNER_ASSET then
	local fb = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = C.Banner,
		BorderSizePixel = 0,
		Parent = banner,
	})
	New("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 13, 22)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 24, 54)),
		}),
		Rotation = 35,
		Parent = fb,
	})
	local word = New("TextLabel", {
		Size = UDim2.fromScale(1, 0.58),
		Position = UDim2.fromScale(0, 0.04),
		BackgroundTransparency = 1,
		Text = "VANTRONG HUB",
		TextColor3 = WHITE,
		TextSize = 30,
		Font = Enum.Font.GothamBlack,
		Parent = fb,
	})
	New("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 240, 255)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(150, 195, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 140, 255)),
		}),
		Parent = word,
	})
	New("TextLabel", {
		Size = UDim2.fromScale(1, 0.22),
		Position = UDim2.fromScale(0, 0.64),
		BackgroundTransparency = 1,
		Text = "BLOX FRUITS · SCRIPT HUB",
		TextColor3 = C.Sub,
		TextSize = 11,
		Font = Enum.Font.GothamMedium,
		Parent = fb,
	})
end

local closeBtn = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Size = UDim2.fromOffset(26, 26),
	Position = UDim2.new(1, -8, 0, 8),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.55,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 10,
	Parent = banner,
}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
local closeX = New("ImageLabel", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Size = UDim2.fromOffset(12, 12),
	Position = UDim2.fromScale(0.5, 0.5),
	BackgroundTransparency = 1,
	Image = "rbxassetid://110786993356448",
	ImageColor3 = C.Sub,
	ScaleType = Enum.ScaleType.Fit,
	ZIndex = 11,
	Parent = closeBtn,
})
closeBtn.MouseEnter:Connect(function()
	Tween(closeBtn, 0.2, { BackgroundTransparency = 0.3 })
	Tween(closeX, 0.2, { ImageColor3 = WHITE })
end)
closeBtn.MouseLeave:Connect(function()
	Tween(closeBtn, 0.2, { BackgroundTransparency = 0.55 })
	Tween(closeX, 0.2, { ImageColor3 = C.Sub })
end)

do
	local dragging, dragStart, startPos
	banner.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, holder.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = (input.Position - dragStart) / fitScale.Scale
			holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local function SectionLabel(text, y)
	local label = Text({
		Size = UDim2.fromOffset(200, 14),
		Position = UDim2.fromOffset(PAD + 4, y),
		Weight = "SemiBold",
		TextSize = 12,
		TextColor3 = C.Dim,
		Parent = panel,
	})
	Say(label, text)
	return label
end

SectionLabel("Select script", LIST_LABEL_Y)
Text({
	AnchorPoint = Vector2.new(1, 0),
	Size = UDim2.fromOffset(160, 14),
	Position = UDim2.new(1, -PAD - 4, 0, LIST_LABEL_Y),
	Text = "Blox Fruits",
	TextSize = 12,
	TextColor3 = C.Dim,
	TextXAlignment = Enum.TextXAlignment.Right,
	Parent = panel,
})

local rows = {}
local selected

local function Paint(row, on, hover, t)
	Set(row.Btn, t, { BackgroundTransparency = on and 0.92 or (hover and 0.96 or 1) })
	Set(row.Stroke, t, { Transparency = on and 0.86 or 1 })
	Set(row.Name, t, { TextColor3 = on and WHITE or C.Text })
	Set(row.Dot, t, { BackgroundTransparency = on and 0 or 1, Size = on and UDim2.fromOffset(7, 7) or UDim2.fromOffset(3, 3) })
end

local function Select(id, silent)
	selected = id
	for sid, row in pairs(rows) do
		Paint(row, sid == id, false, silent and 0 or 0.22)
	end
end

for i, s in ipairs(SCRIPTS) do
	local y = LIST_Y + (i - 1) * (ROW_H + ROW_GAP)
	local btn = New("TextButton", {
		Size = UDim2.new(1, -PAD * 2, 0, ROW_H),
		Position = UDim2.fromOffset(PAD, y),
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = panel,
	}, { Corner(11) })
	local stroke = Stroke(WHITE, 1)
	stroke.Parent = btn

	local name = Text({
		Size = UDim2.new(1, -50, 0, 18),
		Position = UDim2.fromOffset(14, 6),
		Text = s.Name,
		Weight = "SemiBold",
		TextSize = 15,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = btn,
	})
	Say(Text({
		Size = UDim2.new(1, -50, 0, 14),
		Position = UDim2.fromOffset(14, 25),
		TextSize = 12,
		TextColor3 = C.Sub,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = btn,
	}), s.Desc)
	local dot = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(3, 3),
		Position = UDim2.new(1, -20, 0.5, 0),
		BackgroundColor3 = C.Mark,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = btn,
	}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	local row = { Btn = btn, Stroke = stroke, Dot = dot, Name = name }
	rows[s.Id] = row

	btn.MouseButton1Click:Connect(function() Select(s.Id) end)
	btn.MouseEnter:Connect(function()
		if selected ~= s.Id then Paint(row, false, true, 0.15) end
	end)
	btn.MouseLeave:Connect(function()
		if selected ~= s.Id then Paint(row, false, false, 0.2) end
	end)
end

do
	SectionLabel("Language", LANG_Y)

	local track = New("Frame", {
		Size = UDim2.new(1, -PAD * 2, 0, LANG_H),
		Position = UDim2.fromOffset(PAD, LANG_Y + 18),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.55,
		Parent = panel,
	}, { Corner(10) })

	local segments = {}
	local function PaintSegments(t)
		for code, seg in pairs(segments) do
			local on = code == language
			Set(seg.Btn, t, { BackgroundTransparency = on and 0.86 or 1 })
			Set(seg.Label, t, { TextColor3 = on and WHITE or C.Sub })
		end
	end

	for i, option in ipairs(LANG_OPTIONS) do
		local column, line = (i - 1) % 3, math.floor((i - 1) / 3)
		local btn = New("TextButton", {
			Size = UDim2.new(1 / 3, -4, 0.5, -4),
			Position = UDim2.new(column / 3, 3 - column, line * 0.5, 3 - line * 2),
			BackgroundColor3 = WHITE,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = track,
		}, { Corner(8) })
		local text = Text({
			Size = UDim2.fromScale(1, 1),
			Weight = "SemiBold",
			TextSize = 13,
			TextColor3 = C.Sub,
			TextXAlignment = Enum.TextXAlignment.Center,
			Parent = btn,
		})
		if option.Code == "" then
			Say(text, option.Label)
		else
			text.Text = option.Label
		end
		segments[option.Code] = { Btn = btn, Label = text }
		btn.MouseButton1Click:Connect(function()
			SetLanguage(option.Code)
			PaintSegments(0.18)
		end)
	end
	PaintSegments(0)
end

SectionLabel("Key", KEY_Y)

local keyField = New("Frame", {
	Size = UDim2.new(1, -PAD * 2, 0, 40),
	Position = UDim2.fromOffset(PAD, KEY_Y + 22),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.55,
	Parent = panel,
}, { Corner(11) })
local keyStroke = Stroke(WHITE, 0.9)
keyStroke.Parent = keyField

local keyBox = New("TextBox", {
	Size = UDim2.new(1, -28, 1, 0),
	Position = UDim2.fromOffset(14, 0),
	BackgroundTransparency = 1,
	Text = LoadSavedKey(),
	PlaceholderColor3 = C.Dim,
	Font = Enum.Font.GothamMedium,
	TextSize = 14,
	TextColor3 = C.Text,
	ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	Parent = keyField,
})
if FONT.Medium then keyBox.FontFace = FONT.Medium end
if not KeyOk(Trim(keyBox.Text)) then keyBox.Text = "" end
localized[keyBox] = { Prop = "PlaceholderText", Text = "Enter key to open menu", Args = {} }
Render(keyBox, localized[keyBox])
keyBox.Focused:Connect(function()
	Tween(keyStroke, 0.2, { Transparency = 0.65 })
end)
keyBox.FocusLost:Connect(function()
	Tween(keyStroke, 0.2, { Color = WHITE, Transparency = 0.9 })
end)

local DISCORD_BLUE = Color3.fromRGB(88, 101, 242)
local DISCORD_HOVER = Color3.fromRGB(110, 122, 246)
local discordBtn = New("TextButton", {
	Size = UDim2.new(1, -PAD * 2, 0, 38),
	Position = UDim2.fromOffset(PAD, DISCORD_Y),
	BackgroundColor3 = DISCORD_BLUE,
	Text = "",
	AutoButtonColor = false,
	Parent = panel,
}, {
	Corner(11),
	New("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
	}),
})
if DISCORD_ICON then
	New("ImageLabel", {
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Image = DISCORD_ICON,
		ScaleType = Enum.ScaleType.Fit,
		LayoutOrder = 1,
		Parent = discordBtn,
	})
end
local discordText = Text({
	Size = UDim2.fromOffset(0, 20),
	AutomaticSize = Enum.AutomaticSize.X,
	Weight = "SemiBold",
	TextSize = 14,
	TextColor3 = WHITE,
	LayoutOrder = 2,
	Parent = discordBtn,
})
Say(discordText, "Join our Discord")
local discordScale = New("UIScale", { Parent = discordBtn })
discordBtn.MouseEnter:Connect(function() Tween(discordBtn, 0.15, { BackgroundColor3 = DISCORD_HOVER }) end)
discordBtn.MouseLeave:Connect(function()
	Tween(discordBtn, 0.2, { BackgroundColor3 = DISCORD_BLUE })
	Tween(discordScale, 0.2, { Scale = 1 })
end)
discordBtn.MouseButton1Down:Connect(function() Tween(discordScale, 0.1, { Scale = 0.97 }) end)
discordBtn.MouseButton1Up:Connect(function() Tween(discordScale, 0.2, { Scale = 1 }) end)

local status = Text({
	Size = UDim2.new(1, -PAD * 2, 0, 32),
	Position = UDim2.fromOffset(PAD, STATUS_Y),
	Text = "",
	TextSize = 13,
	TextColor3 = C.Sub,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	TextWrapped = true,
	Parent = panel,
})

local runBtn = New("TextButton", {
	Size = UDim2.new(1, -PAD * 2, 0, 42),
	Position = UDim2.fromOffset(PAD, RUN_Y),
	BackgroundColor3 = C.Text,
	Text = "",
	AutoButtonColor = false,
	Parent = panel,
}, { Corner(11) })
local runText = Text({
	Size = UDim2.fromScale(1, 1),
	Weight = "Bold",
	TextSize = 16,
	TextColor3 = C.Ink,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = runBtn,
})
Say(runText, "Launch")
local runScale = New("UIScale", { Parent = runBtn })
runBtn.MouseEnter:Connect(function() Tween(runBtn, 0.15, { BackgroundColor3 = WHITE }) end)
runBtn.MouseLeave:Connect(function()
	Tween(runBtn, 0.2, { BackgroundColor3 = C.Text })
	Tween(runScale, 0.2, { Scale = 1 })
end)
runBtn.MouseButton1Down:Connect(function() Tween(runScale, 0.1, { Scale = 0.97 }) end)
runBtn.MouseButton1Up:Connect(function() Tween(runScale, 0.2, { Scale = 1 }) end)

Say(Text({
	Size = UDim2.new(1, -PAD * 2, 0, 14),
	Position = UDim2.new(0, PAD, 1, -24),
	TextSize = 12,
	TextColor3 = C.Dim,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = panel,
}), "Your key is saved for server hops")

do
	local last = ReadFile(LAST_FILE)
	local found = false
	for _, s in ipairs(SCRIPTS) do
		if s.Id == last then found = true end
	end
	Select(found and last or SCRIPTS[1].Id, true)
end

local FADE_PROPS = {
	{ "GuiObject", "BackgroundTransparency" },
	{ "TextLabel", "TextTransparency" },
	{ "TextButton", "TextTransparency" },
	{ "TextBox", "TextTransparency" },
	{ "ImageLabel", "ImageTransparency" },
	{ "UIStroke", "Transparency" },
}
local function Collect()
	local list = {}
	for _, o in ipairs(win:GetDescendants()) do
		for _, fp in ipairs(FADE_PROPS) do
			if o:IsA(fp[1]) and o[fp[2]] < 1 then
				table.insert(list, { o, fp[2], o[fp[2]] })
			end
		end
	end
	return list
end
local fadeTargets = Collect()
local function FadeIn(t)
	for _, f in ipairs(fadeTargets) do Tween(f[1], t, { [f[2]] = f[3] }) end
end
local function FadeOut(t)
	for _, f in ipairs(Collect()) do Tween(f[1], t, { [f[2]] = 1 }) end
end

local statusToken = 0
local function SetStatus(text, color, ...)
	statusToken = statusToken + 1
	local my = statusToken
	local args = { ... }
	Tween(status, 0.12, { TextTransparency = 1 })
	task.delay(0.12, function()
		if my ~= statusToken then return end
		Say(status, text, table.unpack(args))
		status.TextColor3 = color or C.Sub
		Tween(status, 0.25, { TextTransparency = 0 })
	end)
end

local function Shake()
	local base = holder.Position
	for _, dx in ipairs({ -8, 7, -5, 3, -1, 0 }) do
		Tween(holder, 0.05, { Position = base + UDim2.fromOffset(dx, 0) }, Enum.EasingStyle.Sine)
		task.wait(0.05)
	end
	holder.Position = base
end

local function Close()
	if not alive then return end
	alive = false
	FadeOut(0.25)
	Tween(winScale, 0.25, { Scale = 0.96 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	Tween(dim, 0.3, { BackgroundTransparency = 1 })
	Tween(blur, 0.3, { Size = 0 })
	task.delay(0.35, function()
		pcall(function() blur:Destroy() end)
		pcall(function() gui:Destroy() end)
		env.VANTRONG_LOADER_GUI, env.VANTRONG_LOADER_BLUR = nil, nil
	end)
end

discordBtn.MouseButton1Click:Connect(function()
	local copy = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set)
	if copy and pcall(copy, DISCORD_URL) then
		Say(discordText, "Link copied")
		SetStatus("Discord link copied, paste it in your browser", C.Good)
		task.delay(1.8, function()
			if alive then Say(discordText, "Join our Discord") end
		end)
	else
		SetStatus(DISCORD_URL, C.Sub)
	end
end)

closeBtn.MouseButton1Click:Connect(function() Close() end)

local running = false

local function KeyError(text, ...)
	SetStatus(text, C.Bad, ...)
	Tween(keyStroke, 0.2, { Color = C.Bad, Transparency = 0.2 })
	task.delay(1.2, function() if alive then Tween(keyStroke, 0.4, { Color = WHITE, Transparency = 0.9 }) end end)
	task.spawn(Shake)
end

local function StartScript(target, key)
	ApplyKey(key)
	WriteFile(LAST_FILE, target.Id)
	Say(runText, "Launching…")
	Close()

	task.spawn(function()
		local ok, err = pcall(function()
			loadstring(game:HttpGet(target.Url))()
		end)
		if not ok then
			warn("[VANTRONG Loader] " .. tostring(err))
			pcall(function()
				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = "VANTRONG HUB",
					Text = Tr("Failed to load %s. Re-run the loader.", target.Name),
					Duration = 6,
				})
			end)
		end
	end)
end
local function Launch()
	if running or not alive then return end
	local key = Trim(keyBox.Text)
	if key == "" then
		KeyError("Enter your key first")
		return
	end
	if not KeyOk(key) then
		KeyError("Wrong key. Try again")
		return
	end
	local target
	for _, s in ipairs(SCRIPTS) do
		if s.Id == selected then target = s end
	end
	if not target then
		SetStatus("Select a script first", C.Bad)
		task.spawn(Shake)
		return
	end

	running = true
	SetStatus("Key accepted, opening menu…", C.Good)
	Say(runText, "Launching…")
	task.wait(0.25)
	running = false
	if alive then StartScript(target, key) end
end

runBtn.MouseButton1Click:Connect(Launch)
keyBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then Launch() end
end)

for _, f in ipairs(fadeTargets) do f[1][f[2]] = 1 end
Tween(blur, 0.4, { Size = 14 })
Tween(dim, 0.4, { BackgroundTransparency = 0.55 })
FadeIn(0.35)
Tween(winScale, 0.45, { Scale = 1 })
