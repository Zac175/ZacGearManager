if ZacGearManagerDormant then return end ------------------------------------------------------------------------
-- Zac's Gear Manager - right after the core's first file
-- Readycheck's consumable tables are not in this addon. The few places
-- of the core that walk them at load find them empty.
------------------------------------------------------------------------
local RC = _G.ZacGearManager
RC.STANDALONE = { id = "gear", title = "Zac's Gear Manager", version = "1.0.4" }
RC.potionData, RC.potionItemIds, RC.potionSpellIds = {}, {}, {}
RC.raidConsumables = {}
function RC:ApplyConsumableFlavor() end
function RC:KnownConsumableItemIds() return {} end

-- A card of Readycheck's General page that this addon has no use for:
-- nothing is built and the page carries on where it was.
function RC.SA_NoCard(parent, y) return y end

-- Colour groups of Readycheck features that are not in this addon
-- (Appearance > Colors leaves them out).
RC.SA_NoColors = {
    raids = true, consumables = true, battleShoutReminder = true, battleShoutPartyTracker = true,
    auraTracker = true, nameplate = true, statsbar = true, pushoff = true,
    actionBars = true, weaponBar = true, consumablesBar = true, potionsBar = true,
}

-- The slash sub-commands this addon answers. The rest of Readycheck's
-- belong to parts that are not here and read as unknown.
RC.SA_COMMANDS = {
    [""] = true, equip = true, help = true, discord = true, contact = true,
    report = true, bug = true, suggest = true, idea = true, site = true, web = true, website = true,
    search = true, find = true, moveui = true, unlock = true, move = true, lock = true,
    minimap = true, cleanup = true, resetprofile = true,
    gearset = true, gs = true, hotswap = true, hs = true,
    scantrinket = true, scantrinkets = true, scanall = true, scanbuff = true,
    dumptrinkets = true, trinketlog = true,
}
