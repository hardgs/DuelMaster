-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45425051, "Fairy King Truesdale", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is in Defense Position, all Plant-Type monsters you control gain 500 ATK and DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
end)
