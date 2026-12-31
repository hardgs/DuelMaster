-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24996659, "Wattkiwi", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Watt\" monsters you control cannot be destroyed by battle while they are attacking.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
