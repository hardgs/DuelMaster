-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96150936, "Madolche Fresh Sistart", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card points to a \"Madolche\" monster, \"Madolche\" Spells/Traps you control cannot be destroyed by card effects, also neither player can target them with card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "madolche" }, kind = "spelltrap" }, t, g) end,
  }
end)
