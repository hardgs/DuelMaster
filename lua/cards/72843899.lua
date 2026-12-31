-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72843899, "Advanced Crystal Beast Topaz Tiger", function(c)
  c:continuous{
    range = { "monster" },
    description = "All \"Advanced Crystal Beast\" monsters you control gain 400 ATK/DEF, also monsters your opponent controls lose 400 ATK/DEF.",
    stat = { atk = 400, def = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "advanced crystal beast" }, race = "Beast", kind = "monster" }, t, g) end,
  }
end)
