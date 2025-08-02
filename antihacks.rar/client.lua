-- Lista de teclas sospechosas a bloquear
local teclasProhibidas = {
    "Insert", "F3", "", "", "F6", "", "F8", "F9", "F10", "F11", "F12",
    "insert", "delete", "home", "end", "page_up", "page_down",
    "", "", "", "", "", "", "", "", "", "",
    "", "rshift", "lctrl", "rctrl", "lalt", "ralt", "", "", "", "`"
}

-- Función para bloquear las teclas al iniciar el recurso
addEventHandler("onClientResourceStart", resourceRoot, function()
    for _, key in ipairs(teclasProhibidas) do
        bindKey(key, "down", function()
            outputChatBox("[ANTI-HACK] ?? Tecla '" .. key .. "' bloqueada.", 255, 0, 0)
            cancelEvent()
        end)
    end
end)

-- Opcional: impedir que se vuelvan a bindear esas teclas manualmente
addEventHandler("onClientKey", root, function(button, press)
    if press and table.contains(teclasProhibidas, button) then
        cancelEvent()
        outputChatBox("[ANTI-HACK] ?? Intento de uso de tecla bloqueada: " .. button, 255, 50, 50)
    end
end)

-- Utilidad: comprobar si una tabla contiene un valor
function table.contains(tabla, val)
    for _, v in ipairs(tabla) do
        if v == val then return true end
    end
    return false
end
