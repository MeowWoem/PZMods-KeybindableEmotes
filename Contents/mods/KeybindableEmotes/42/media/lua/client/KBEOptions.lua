local config = {};
KeybindableEmotes = KeybindableEmotes or {};

KeybindableEmotes.ModifierKeys = {
    false,
    Keyboard.KEY_LCONTROL,
    Keyboard.KEY_LSHIFT,
    Keyboard.KEY_LMENU,
    Keyboard.KEY_RCONTROL,
    Keyboard.KEY_RSHIFT,
    Keyboard.KEY_RMENU,
};

KeybindableEmotes.emotes = {
    "WaveHi",
    "WaveHi02",
    "WaveBye",
    "Clap",
    "Clap02",
    "ThumbsUp",
    "ThumbsDown",
    "ThankYou",
    "Insult",
    "Surrender",
    "Yes",
    "No",
    "Shrug",
    "Undecided",
    "FollowMe",
    "FollowBehind",
    "ComeHere",
    "ComeHere02",
    "ComeFront",
    "Stop",
    "Stop02",
    "Freeze",
    "CeaseFire",
    "SignalFire",
    "SignalOk",
    "MoveOut",
    "SaluteFormal",
    "SaluteCasual",
};

KeybindableEmotes.defaultKeys = {
    WaveHi = Keyboard.KEY_NUMPAD1,
    WaveBye = Keyboard.KEY_NUMPAD2,
    ThumbsUp = Keyboard.KEY_NUMPAD3,
}

KeybindableEmotes.defaultModifier = {
    WaveHi = Keyboard.KEY_RSHIFT,
    WaveBye = Keyboard.KEY_RSHIFT,
    ThumbsUp = Keyboard.KEY_RSHIFT,
}

local options = PZAPI.ModOptions:create("KeybindableEmotes", "Keybindable Emotes");

local function addModifierCombobox(id, label, default)

    local combo = options:addComboBox(id, label);

    combo:addItem(getText("IGUI_KBE_NONE"), default == nil);
    combo:addItem(getText("IGUI_KBE_LCONTROL"), default == Keyboard.KEY_LCONTROL or false);
    combo:addItem(getText("IGUI_KBE_LSHIFT"), default == Keyboard.KEY_LSHIFT or false);
    combo:addItem(getText("IGUI_KBE_LMENU"), default == Keyboard.KEY_LMENU or false);
    combo:addItem(getText("IGUI_KBE_RCONTROL"), default == Keyboard.KEY_RCONTROL or false);
    combo:addItem(getText("IGUI_KBE_RSHIFT"), default == Keyboard.KEY_RSHIFT or false);
    combo:addItem(getText("IGUI_KBE_RMENU"), default == Keyboard.KEY_RMENU or false);

end

local l = #KeybindableEmotes.emotes;
for i, v in ipairs(KeybindableEmotes.emotes) do
    local label = getText("IGUI_KBE_" .. string.upper(v));
    options:addTitle(label);
    options:addKeyBind("key" .. v, label .. ": " .. getText("IGUI_KBE_KEY"), KeybindableEmotes.defaultKeys[v] or Keyboard.KEY_NONE);
    addModifierCombobox("modifier" .. v, label .. ": " .. getText("IGUI_KBE_MODIFIER"), KeybindableEmotes.defaultModifier[v]);
    options:addTitle(" ");
    if(i ~= l) then
        options:addSeparator();
    end
end

options.apply = function(self)
    for k, v in pairs(self.dict) do
        config[k] = v:getValue();
    end
end

Events.OnMainMenuEnter.Add(function()
    options:apply();
end);

Events.OnInitWorld.Add(function()
    options:apply();
end);

KeybindableEmotes.Config = config;

return config;
