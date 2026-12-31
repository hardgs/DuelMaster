-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23971061, "Doublebyte Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by monster effects, except Link Monsters' effects, and cannot be destroyed by battle, except by battle with a Link Monster.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isLink = true }, t, g) end,
  }
end)
