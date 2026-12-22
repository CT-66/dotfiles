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
Status:children_add(function()
	local h = cx.active.current.hovered
	if not h or ya.target_family() ~= "unix" then
		return ""
	end

	return ui.Line {
		ui.Span(ya.user_name(h.cha.uid) or tostring(h.cha.uid)):fg("magenta"),
		":",
		ui.Span(ya.group_name(h.cha.gid) or tostring(h.cha.gid)):fg("magenta"),
		" ",
	}
end, 500, Status.RIGHT)

-- close-and-restore-tab.yazi
require("close-and-restore-tab"):setup()

-- git.yazi
require("git"):setup {
	-- Order of status signs showing in the linemode
	order = 1500,
}

-- glyphmark.yazi
require("glyphmark"):setup()

-- sduf.yazi
require("sduf"):setup({
border_open     = "",       -- left cap of the bar
  border_close    = "",       -- right cap of the bar
  margin          = " ",       -- padding around the meter
  position        = 9999,      -- status bar priority
  filled_bg        = "#98c379", -- bar color 
  filled_bg_warn   = "#e5c07b", -- bar color when usage >= warn_at 
  filled_bg_danger = "#e06c75", -- bar color when usage >= danger_at
  unfilled_bg      = "#3e4452", -- empty part of the bar 
  text_fg          = "#282c34", -- bar text color 
  error_fg         = "#be5046", -- color of the "Disk: ??" fallback 
})

-- detailed.yazi
require("detailed"):setup()

