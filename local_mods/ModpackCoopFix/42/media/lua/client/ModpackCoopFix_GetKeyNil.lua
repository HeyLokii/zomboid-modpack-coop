-- ModpackCoop Fix: getKey(nil) sem erro.
-- Fancy Handwork chama getCore():getKey(bind.value) para a entrada de titulo
-- "[FancyHandwork]", que nao tem value. No PZ 42.23 Core.getKey(nil) lanca
-- NullPointerException a cada tecla/clique. Aqui getKey(nil) devolve nil, que e
-- o que o Fancy espera ("if bindKey and key == bindKey"). Nao altera nenhum
-- arquivo da Workshop. Para desfazer: tire ModpackCoopFix da lista de mods.

local function findCoreIndex()
    local core = getCore and getCore()
    local mt = nil
    if __classmetatables and Core and Core.class then
        mt = __classmetatables[Core.class]
    end
    if not mt and core then
        mt = getmetatable(core)
    end
    if mt and type(mt.__index) == "table" then
        return mt.__index
    end
    return nil
end

local ok, err = pcall(function()
    local idx = findCoreIndex()
    if not idx or not idx.getKey then
        print("ModpackCoopFix: Core.getKey nao encontrado; correcao nao aplicada")
        return
    end
    if idx.__ModpackCoopFix_getKey then return end
    local original = idx.getKey
    idx.getKey = function(self, name, ...)
        if name == nil then return nil end
        return original(self, name, ...)
    end
    idx.__ModpackCoopFix_getKey = true
    print("ModpackCoopFix: Core.getKey(nil) protegido")
end)
if not ok then
    print("ModpackCoopFix: falha ao aplicar correcao: " .. tostring(err))
end
