-- Lua 5.1, the version of the 3.3.5a client.
std = "lua51"
exclude_files = { ".luarocks", "lua_modules" }

-- The code is the original addon's. Its style is not ours to change, so
-- style-only warnings are off: long lines, unused arguments (handlers keep
-- their full signature), unused locals, shadowed upvalues and lines with only
-- whitespace. What stays on is what catches real bugs: misspelled or
-- undeclared globals, and code that does not parse.
max_line_length = false
ignore = {
    "211", -- unused local variable
    "212", -- unused argument
    "213", -- unused loop variable
    "431", -- shadowing an upvalue
    "432", -- shadowing an upvalue argument
    "611", -- line contains only whitespace
}

-- What the addon defines or changes for the game.
globals = {
    "LoCDB",
    "SLASH_LOC1",
    "SLASH_LOC2",
    "SlashCmdList",
}

-- The game's API that the addon reads, on every client it supports.
read_globals = {
    "BackdropTemplateMixin",
    "C_AddOns",
    "C_Spell",
    "C_UnitAuras",
    "CombatLogGetCurrentEventInfo",
    "CreateFrame",
    "CreateSettingsButtonInitializer",
    "GetAddOnMetadata",
    "GetLocale",
    "GetSpellInfo",
    "GetTime",
    "InterfaceOptionsFramePanelContainer",
    "InterfaceOptionsFrame_OpenToCategory",
    "InterfaceOptions_AddCategory",
    "PlaySoundFile",
    "Settings",
    "UIParent",
    "UnitAura",
    "UnitGUID",
    "issecretvalue",
    "wipe",
}

-- The tests run under busted.
files["spec/"] = { std = "+busted" }
