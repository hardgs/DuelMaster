-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72631243, "Energy Bravery", function(c)
  c:continuous{
    range = { "monster" },
    description = "Gemini Monsters you control that are being treated as Effect Monsters cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
