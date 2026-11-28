if ZacGearManagerDormant then return end ------------------------------------------------------------------------
-- Zac's Gear Manager - last file
-- The settings menu: the gear pages and the few general ones. Everything
-- else in the list belongs to parts of Readycheck that are not here.
------------------------------------------------------------------------
local RC = _G.ZacGearManager
local KEEP = {
    equipment = { gear_manager = true, trinkets = true, speed_swaps = true, hotswap = true, repair_reminder = true },
    character = { spec_detection = true },
    home      = { general_behavior = true, font_settings = true, profile_export = true },
}
local menu = RC.MenuStructure
if type(menu) == "table" then
    for i = #menu, 1, -1 do
        local group = menu[i]
        local keep = KEEP[group.id]
        if not keep then
            table.remove(menu, i)
        elseif type(group.children) == "table" then
            for j = #group.children, 1, -1 do
                if not keep[group.children[j].id] then table.remove(group.children, j) end
            end
        end
    end
end

-- Import / Export: only this addon's own groups are offered. The others
-- stay known (an export string made in Readycheck still reads), unlisted.
local EXPORT = {
    general = true, colors = true, fonts = true, sidebar = true, minimap = true, motion = true,
    repairReminder = true, specDetection = true, trinketSwap = true, gearManager = true,
    gearSets = true, hotswap = true,
}
RC.SA_EXPORT = EXPORT
for _, cat in ipairs(RC.EXPORT_CATEGORIES or {}) do
    if not EXPORT[cat.id] then cat.retired = true end
end

-- The Commands page and the settings search list only what this addon
-- answers, under its own slash command.
local SLASH = "/zgm"
local function TrimCommands(tries)
    local sections = RC.SlashSections      -- made half a second after the files load
    if type(sections) ~= "table" then
        if tries > 0 then C_Timer.After(1, function() TrimCommands(tries - 1) end) end
        return
    end
    for i = #sections, 1, -1 do
        local rows = sections[i].rows
        for j = #rows, 1, -1 do
            local cmd = rows[j].cmd or ""
            local word = cmd:match("^/rc%s*(%a*)")
            if word and RC.SA_COMMANDS[word:lower()] then
                rows[j].cmd = cmd:gsub("/rc", SLASH)
            else
                table.remove(rows, j)
            end
        end
        if #rows == 0 then table.remove(sections, i) end
    end
end
C_Timer.After(1, function() TrimCommands(5) end)

-- Readycheck's uninstall turns every Readycheck addon off. This addon
-- leaves other addons' tick boxes alone: the command is not here.
RC.UninstallCommand = nil
if RC.CVar then RC.CVar.Uninstall = function() return false end end
