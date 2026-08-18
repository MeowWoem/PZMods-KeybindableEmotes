require("KBEOptions");

local function handleKey(id, key, callback)
    if(
        (
            not KeybindableEmotes.ModifierKeys[KeybindableEmotes.Config["modifier" .. id]]
            and key == KeybindableEmotes.Config["key" .. id]
        ) or (
            KeybindableEmotes.ModifierKeys[KeybindableEmotes.Config["modifier" .. id]]
            and isKeyDown(KeybindableEmotes.ModifierKeys[KeybindableEmotes.Config["modifier" .. id]])
            and key == KeybindableEmotes.Config["key" .. id]
        )
    ) then
        if(callback) then
            callback();
        end
    end
end

local function onKeyDown(key)

    local player = getSpecificPlayer(0);

    if(not player) then return; end

    for _, v in ipairs(KeybindableEmotes.emotes) do
        handleKey(v, key, function()
            player:playEmote(string.lower(v));
        end);
    end

end


Events.OnKeyPressed.Add(onKeyDown);