-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5645210, "Splendid Venus", function(c)
  c:continuous{
    range = { "monster" },
    description = "All non-Fairy monsters lose 500 ATK/DEF.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return kit.matches({ race = "Fairy", kind = "monster" }, t, g) end,
  }
end)
