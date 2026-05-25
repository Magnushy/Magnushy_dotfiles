-- ~/.config/yazi/init.lua
function Linemode:size_and_mtime()
	-- 1.获取文件修改时间
	local time = math.floor(self._file.cha.mtime or 0)
	local date_str = "--------"
	local time_str = "--:--"
	-- if time == 0 then
	-- 	time_str = "---- --:--"
	-- elseif os.date("%Y", time) == os.date("%Y") then
	-- 	time_str = os.date("%x %X", time)
	-- else
	-- 	time_str = os.date("%m月%d日 %Y", time)
	-- end
	if time > 0 then
		date_str = os.date("%x", time)
		time_str = os.date("%X", time)
	end

	local size = self._file:size()
	local size_str = size and ya.readable_size(size) or "-"
	return string.format("%-8s %-10s %-8s", size_str, date_str, time_str)
end
