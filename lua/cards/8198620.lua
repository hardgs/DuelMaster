-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8198620, "Dragonecro Nethersoul Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters cannot be destroyed by battle with this card.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
