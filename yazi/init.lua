-- borders
require("full-border"):setup{
    -- set="plain"
    set="rounded"
}

-- show symlink in status bar
Status:children_add(function(self)
	local h = self._current.hovered
	if h and h.link_to then
		return " -> " .. tostring(h.link_to)
	else
		return ""
	end
end, 3300, Status.LEFT)

-- show user/group of files in status bar
-- Status:children_add(function()
-- 	local h = cx.active.current.hovered
-- 	if not h or ya.target_family() ~= "unix" then
-- 		return ""
-- 	end

-- 	return ui.Line {
-- 		ui.Span(ya.user_name(h.cha.uid) or tostring(h.cha.uid)):fg("magenta"),
-- 		":",
-- 		ui.Span(ya.group_name(h.cha.gid) or tostring(h.cha.gid)):fg("magenta"),
-- 		" ",
-- 	}
-- end, 500, Status.RIGHT)

-- close-and-restore-tab.yazi
require("close-and-restore-tab"):setup()

-- git.yazi
require("git"):setup {
	-- Order of status signs showing in the linemode
	order = 1500,
}

-- glyphmark.yazi
require("glyphmark"):setup()

-- -- sduf.yazi
-- require("sduf"):setup({
-- -- border_open     = "",       -- left cap of the bar
-- --   border_close    = "",       -- right cap of the bar
--     border_open     = "█",       -- left cap of the bar
--     border_close    = "█",       -- right cap of the bar

--   margin          = " ",       -- padding around the meter
--   position        = 9999,      -- status bar priority
--   filled_bg        = "#98c379", -- bar color 
--   filled_bg_warn   = "#e5c07b", -- bar color when usage >= warn_at 
--   filled_bg_danger = "#e06c75", -- bar color when usage >= danger_at
--   unfilled_bg      = "#3e4452", -- empty part of the bar 
--   text_fg          = "#282c34", -- bar text color 
--   error_fg         = "#be5046", -- color of the "Disk: ??" fallback 
-- })

-- diskfree.yazi
require("diskfree"):setup()

-- detailed.yazi
require("detailed"):setup()

-- -- relative-motions.yazi (not working)
-- require("relative-motions"):setup({ 
--     show_numbers="relative_absolute", 
--     show_motion = true, 
--     only_motions=true
-- })


-- statusbar stuff
-- 1. Remove LEFT defaults (1-3)
Status:children_remove(1, Status.LEFT)
Status:children_remove(2, Status.LEFT)
Status:children_remove(3, Status.LEFT)

-- 2. Remove RIGHT defaults (4 = perms, 5 = percent or owner, 7 = position)
for _, id in ipairs({ 4, 5, 6, 7, 8 }) do
	Status:children_remove(id, Status.RIGHT)
end

-- 3. LEFT [100]: Cached string calculations + fresh ui.Line every frame
local perm_colors = {
	d = "blue", l = "blue",
	r = "yellow",
	w = "red",
	x = "green", s = "green", t = "green",
	["-"] = "darkgray",
}

local last_key = ""
local cached_perm, cached_owner, cached_metric, cached_time = "", "", "", ""

Status:children_add(function()
	local h = cx.active.current.hovered
	if not h then return ui.Span("") end

	local folder = nil
	if h.cha.is_dir and cx.active.preview.folder and tostring(cx.active.preview.folder.cwd) == tostring(h.url) then
		folder = cx.active.preview.folder
	end
	local dir_count = folder and #folder.files or -1

	local key = tostring(h.url) .. "|" .. tostring(h.cha.mtime) .. "|" .. tostring(h.cha.len) .. "|" .. dir_count
	if key ~= last_key then
		last_key = key
		cached_perm = h.cha:perm() or ""

		if ya.target_family() == "unix" then
			local usr = ya.user_name(h.cha.uid) or tostring(h.cha.uid)
			local grp = ya.group_name(h.cha.gid) or tostring(h.cha.gid)
			cached_owner = usr .. ":" .. grp
		else
			cached_owner = ""
		end

		if h.cha.is_dir then
			if dir_count >= 500 then
				cached_metric = "500+ items"
			elseif dir_count == 1 then
				cached_metric = "1 item"
			elseif dir_count >= 0 then
				cached_metric = dir_count .. " items"
			else
				cached_metric = "-"
			end
		else
			cached_metric = ya.readable_size(h.cha.len)
		end

		local ts = math.floor(h.cha.mtime or 0)
		if ts > 0 then
			local now = os.time()
			local diff = now - ts
			local today = os.date("*t", now)
			local start_of_today = os.time({ year = today.year, month = today.month, day = today.day, hour = 0 })

			if diff >= 0 and diff < 3600 then
				cached_time = math.max(1, math.floor(diff / 60)) .. "m ago"
			elseif ts >= start_of_today then
				cached_time = "Today " .. os.date("%H:%M", ts)
			elseif ts >= (start_of_today - 86400) then
				cached_time = "Yesterday " .. os.date("%H:%M", ts)
			else
				cached_time = os.date("%d %b %Y %H:%M", ts)
			end
		else
			cached_time = ""
		end
	end

	local parts = {}
	if cached_perm ~= "" then
		table.insert(parts, ui.Span(" "))
		for i = 1, #cached_perm do
			local c = cached_perm:sub(i, i)
			table.insert(parts, ui.Span(c):fg(perm_colors[c] or "white"))
		end
		table.insert(parts, ui.Span("  "))
	end
	if cached_owner ~= "" then
		table.insert(parts, ui.Span(cached_owner .. "  "):fg("magenta"))
	end
	table.insert(parts, ui.Span(cached_metric .. "  "):fg("cyan"))
	if cached_time ~= "" then
		table.insert(parts, ui.Span(cached_time .. " "):fg("yellow"))
	end

	return ui.Line(parts)
end, 100, Status.LEFT)

-- 4. RIGHT [1000] (before sduf at 9999): Cached sum of non-dir file sizes in CWD
local cached_cwd, cached_count, cached_sum_str = "", -1, "0B"

Status:children_add(function()
	local cur = cx.active.current
	local cwd = tostring(cur.cwd)
	local count = #cur.files
	if cwd ~= cached_cwd or count ~= cached_count then
		local total = 0
		for _, f in ipairs(cur.files) do
			if not f.cha.is_dir then total = total + f.cha.len end
		end
		cached_cwd = cwd
		cached_count = count
		cached_sum_str = ya.readable_size(total)
	end
	return ui.Span(" sum: " .. cached_sum_str .. "  "):fg("blue")
end, 1000, Status.RIGHT)

-- 5. RIGHT [10100] (after sduf at 9999): Plain page number + percentage (Top / Bot / All / %)
Status:children_add(function()
	local cur = cx.active.current
	local total = #cur.files
	if total == 0 then
		return ui.Span("  0/0  All "):fg("white")
	end

	local idx = cur.cursor + 1
	local pct
	if idx == 1 then
		pct = "Top"
	elseif idx == total then
		pct = "Bot"
	else
		pct = math.floor(idx * 100 / total) .. "%"
	end

	return ui.Span(string.format("  %d/%d  %s ", idx, total, pct)):fg("white")
end, 10100, Status.RIGHT)
