if ZacGearManagerDormant then return end ------------------------------------------------------------------------
-- Zac's Gear Manager - after the core
-- The gear files are part of this addon, not a companion to switch on.
------------------------------------------------------------------------
local RC = _G.ZacGearManager
local HERE = { Readycheck_Gear = true }
local was = RC.CompanionStatus
function RC:CompanionStatus(addonName)
    if HERE[addonName] then return "loading" end
    return was(self, addonName)
end

-- Readycheck's features that are not part of this addon count as "not on
-- this client" (Core_Flavor's own switch), so nothing lists or starts them.
local MINE = {
    gear_manager = true, trinket_swap = true, speed_swaps = true, hotswap = true,
    repair_reminder = true, trinket_scanner = true, spec_detection = true,
    settings = true, debug = true,
    raid_configs = true, kill_watch = true,     -- how a trinket swap knows a boss is up
}
local featureOn, featureOffReason = RC.FeatureOn, RC.FeatureOffReason
function RC:FeatureOn(id)
    if id and not MINE[id] then return false end
    return featureOn(self, id)
end
function RC:FeatureOffReason(id)
    if id and not MINE[id] then return "Not part of Zac's Gear Manager." end
    return featureOffReason(self, id)
end
