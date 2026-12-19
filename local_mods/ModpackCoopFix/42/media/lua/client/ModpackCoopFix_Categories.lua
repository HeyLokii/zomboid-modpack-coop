-- ModpackCoop Fix: getCategories() das armas sem erro.
-- O Brutal Handwork (00_Brutal_FH_Compat.lua) recria o getCategories() que o
-- B42 removeu, mas devolve o Set do getWeaponCategories(), que nao tem get(i).
-- O Proper Ragdolls (PRD_CorpsePose.lua, weaponClass) faz c:get(i) e da erro a
-- cada golpe corpo a corpo ("Object tried to call nil in weaponClass").
-- Aqui o getCategories() criado pelo Brutal passa a devolver uma lista com
-- size(), get(i) e contains(nome), feita do texto do Set ("[Axe, Blunt]").
-- Nao altera nenhum arquivo da Workshop. Para desfazer: tire ModpackCoopFix da
-- lista de mods (nos dois PCs) ou volte este arquivo pela pasta _backups.

local FLAG = "__ModpackCoopFix_cats"
local originals = {}   -- tabela __index -> getCategories do Brutal

local listMeta = {}
listMeta.__index = listMeta
function listMeta:size() return #self.items end
function listMeta:isEmpty() return #self.items == 0 end
function listMeta:get(i) return self.items[(tonumber(i) or 0) + 1] end
function listMeta:contains(x)
    local want = string.lower(tostring(x))
    for _, v in ipairs(self.items) do
        if string.lower(v) == want then return true end
    end
    return false
end
function listMeta:toString() return "[" .. table.concat(self.items, ", ") .. "]" end
listMeta.__tostring = listMeta.toString

local function toList(c)
    local items = {}
    if c ~= nil then
        local s = tostring(c)
        s = string.gsub(s, "^%s*%[", "")
        s = string.gsub(s, "%]%s*$", "")
        for part in string.gmatch(s, "[^,]+") do
            local p = string.gsub(string.gsub(part, "^%s+", ""), "%s+$", "")
            if p ~= "" then table.insert(items, p) end
        end
    end
    return setmetatable({ items = items }, listMeta)
end

local function wrapped(getter)
    return function(item, ...)
        local ok, c = pcall(getter, item, ...)
        if not ok then c = nil end
        if type(c) == "table" then return c end
        return toList(c)
    end
end

local function patchItem(item)
    if not item then return end
    local meta = getmetatable(item)
    if not meta or rawget(meta, FLAG) then return end
    local idx = meta.__index
    if type(idx) == "table" then
        local g = rawget(idx, "getCategories")
        if g == nil then return end          -- o Brutal ainda nao criou; tenta de novo depois
        originals[idx] = g
        idx.getCategories = wrapped(g)
    elseif type(idx) == "function" then
        local ok, g = pcall(idx, item, "getCategories")
        if not ok or g == nil then return end
        local prev = idx
        local w = wrapped(g)
        meta.__index = function(self, key)
            if key == "getCategories" then return w end
            return prev(self, key)
        end
    else
        return
    end
    rawset(meta, FLAG, true)
    print("ModpackCoopFix: getCategories() das armas convertido em lista")
end

local function onPlayerUpdate(player)
    if not player then return end
    local ok, err = pcall(function()
        patchItem(player:getPrimaryHandItem())
        patchItem(player:getSecondaryHandItem())
    end)
    if not ok then
        print("ModpackCoopFix: falha na correcao do getCategories: " .. tostring(err))
        Events.OnPlayerUpdate.Remove(onPlayerUpdate)
    end
end

Events.OnPlayerUpdate.Add(onPlayerUpdate)
