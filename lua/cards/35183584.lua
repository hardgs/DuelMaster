-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35183584, "World Legacy Guardragon Mardark", function(c)
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 500 ATK/DEF for each Dragon monster you control.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ race = "Dragon", kind = "monster" }, t, g) end,
  }
end)
