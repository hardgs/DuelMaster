-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15951532, "Amazoness Queen", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Amazoness\" monsters you control cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
