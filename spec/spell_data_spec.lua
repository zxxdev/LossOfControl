-- Checks the spell list the addon reads: Shared/Data/SpellLoC.lua.
-- The list is long and edited by hand, so these are the mistakes that are easy
-- to make and that the game would not report.

local PATH = "Shared/Data/SpellLoC.lua"

-- Loads the file as the game does: it receives the addon's name and its table.
local function loadData()
    local Engine = { Data = {} }
    local chunk = assert(loadfile(PATH))
    chunk("LossOfControl", Engine)
    return Engine.Data
end

-- Reads the file as text. A Lua table silently keeps only the last of two
-- entries with the same key, so duplicates can only be found in the text.
local function entriesByTable()
    local tables, current = {}, nil
    for line in io.lines(PATH) do
        local name = line:match("^Engine%.Data%.([%w_]+)%s*=%s*{")
        if name then
            current = name
            tables[current] = {}
        elseif line:match("^}") then
            current = nil
        elseif current then
            local id = line:match("^%s*%[(%d+)%]%s*=")
            if id then
                table.insert(tables[current], tonumber(id))
            end
        end
    end
    return tables
end

describe("the spell list", function()
    local data = loadData()

    it("has the tables the addon reads", function()
        assert.is_table(data.AURA_CC)
        assert.is_table(data.INTERRUPT_LOCKOUT)
        assert.is_table(data.PRIORITY)
    end)

    it("reads every spell from the text", function()
        -- If the text reader missed entries (two on one line, a table header
        -- written another way), the duplicate check below would pass blind.
        -- So the different IDs it reads must match the keys Lua loaded.
        local tables = entriesByTable()
        for _, name in ipairs({ "AURA_CC", "INTERRUPT_LOCKOUT" }) do
            local fromText = {}
            for _, id in ipairs(tables[name] or {}) do
                fromText[id] = true
            end
            local missed = {}
            for id in pairs(data[name]) do
                if not fromText[id] then
                    table.insert(missed, id)
                end
            end
            table.sort(missed)
            assert.are.same({}, missed, name .. ": the text reader missed these spells")
        end
    end)

    it("lists no spell twice in the same table", function()
        local tables = entriesByTable()
        assert.is_table(tables.AURA_CC)
        assert.is_table(tables.INTERRUPT_LOCKOUT)
        for name, ids in pairs(tables) do
            local seen, repeated = {}, {}
            for _, id in ipairs(ids) do
                if seen[id] then
                    table.insert(repeated, id)
                end
                seen[id] = true
            end
            assert.are.same({}, repeated, name .. " lists these spells twice")
        end
    end)

    it("only uses types the addon can show", function()
        local unknown = {}
        for id, locType in pairs(data.AURA_CC) do
            if type(locType) ~= "string" or not data.PRIORITY[locType] then
                table.insert(unknown, id)
            end
        end
        table.sort(unknown)
        assert.are.same({}, unknown, "these spells have a type with no priority")
    end)

    it("gives every interrupt a lockout of more than 0 seconds", function()
        local bad = {}
        for id, seconds in pairs(data.INTERRUPT_LOCKOUT) do
            if type(seconds) ~= "number" or seconds <= 0 then
                table.insert(bad, id)
            end
        end
        table.sort(bad)
        assert.are.same({}, bad, "these interrupts have no valid lockout")
    end)

    it("has the spells this fork adds", function()
        -- One of each kind of addition, so losing a block of them shows up.
        assert.are.equal("INCAP", data.AURA_CC[11286])           -- Gouge (Rank 5)
        assert.are.equal("STUN", data.AURA_CC[4064])             -- Rough Copper Bomb
        assert.are.equal("SILENCE", data.AURA_CC[53589])         -- Nether Shock
        assert.are.equal("HORROR", data.AURA_CC[47860])          -- Death Coil (Rank 6)
        assert.are.equal("SILENCE", data.AURA_CC[69133])         -- Silence, not a stun
        assert.are.equal(5, data.INTERRUPT_LOCKOUT[38768])       -- Kick (Rank 5)
        assert.are.equal(2, data.INTERRUPT_LOCKOUT[26090])       -- Pummel (gorilla)
    end)
end)
