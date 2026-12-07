-- heic.yazi：把 yazi 解不了的 HEIC/HEIF 转成 JPEG 再显示。
-- macOS 用系统自带的 sips，Linux 用 ImageMagick（magick/convert），按顺序尝试。
-- 转换结果写进 yazi 的缓存目录（ya.file_cache），原文件不修改；
-- 缓存随 `ya cache clear` 一起清理。

local M = {}

local function exists(path)
	local f = io.open(path, "rb")
	if not f then return false end
	-- 只有非空文件才算有效，避免转换中途失败留下 0 字节缓存
	local size = f:seek("end") or 0
	f:close()
	return size > 0
end

local function run(program, args)
	local cmd = Command(program):stdout(Command.PIPED):stderr(Command.PIPED)
	for _, arg in ipairs(args) do
		cmd = cmd:arg(arg)
	end
	-- 命令不存在时 output() 返回 nil，直接忽略，交给下一个转换器
	cmd:output()
end

-- 按平台从优到劣排列；不检测程序是否存在，转换后看目标文件即可。
local converters = {
	-- macOS：sips 自带，无额外依赖
	function(src, dst)
		run("sips", {
			"-s", "format", "jpeg",
			"-s", "formatOptions", "90",
			src,
			"--out", dst,
		})
	end,
	-- Linux：ImageMagick 7
	function(src, dst)
		run("magick", {
			src .. "[0]", -- 只取第一帧，避免连拍/多图 HEIC 被拼成一张
			"-auto-orient",
			"-quality", "90",
			"jpeg:" .. dst, -- 缓存路径没有扩展名，必须显式指定 jpeg，否则会按原格式写回 HEIC
		})
	end,
	-- Linux：ImageMagick 6
	function(src, dst)
		run("convert", {
			src .. "[0]",
			"-auto-orient",
			"-quality", "90",
			"jpeg:" .. dst,
		})
	end,
}

local function convert(src, dst)
	for _, convert_with in ipairs(converters) do
		convert_with(src, dst)
		if exists(dst) then return true end
	end
	return false
end

local function render(job, text)
	ya.preview_widget(job, ui.Text.parse(text):area(job.area))
end

function M:peek(job)
	local cache = ya.file_cache { file = job.file }
	if not cache then
		return render(job, "HEIC 预览不可用：当前目录未允许缓存")
	end

	local src, dst = tostring(job.file.url), tostring(cache)
	if not exists(dst) and not convert(src, dst) then
		return render(job, "HEIC 转换失败：没有可用的转换工具（sips / ImageMagick）")
	end

	ya.image_show(cache, job.area)
end

-- 静态图片没有可滚动内容，占位即可（yazi 要求 previewer 实现 seek）
function M:seek() end

return M
