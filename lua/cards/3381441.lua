-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3381441, "Gravekeeper's Priestess", function(c)
  c:continuous{
    range = { "monster" },
    description = "All \"Gravekeeper's\" monsters on the field gain 200 ATK/DEF.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return kit.matches({ names = { "gravekeeper's" }, kind = "monster" }, t, g) end,
  }
end)
