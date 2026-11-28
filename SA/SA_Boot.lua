------------------------------------------------------------------------
-- Zac's Gear Manager - first file
-- Readycheck has this whole addon built in. When Readycheck is switched
-- on for this character, every other file here returns at its first line
-- (the flag below), so the two can sit in the same AddOns folder.
------------------------------------------------------------------------
local PARENT = "Readycheck"
local function On(name)
    local loaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
    if loaded and loaded(name) then return true end
    local me = UnitName and UnitName("player") or nil
    local state
    if C_AddOns and C_AddOns.GetAddOnEnableState then
        state = C_AddOns.GetAddOnEnableState(name, me)
    elseif GetAddOnEnableState then
        state = GetAddOnEnableState(me, name)
    end
    return type(state) == "number" and state > 0
end
local ok, on = pcall(On, PARENT)
ZacGearManagerDormant = (ok and on) and true or nil
