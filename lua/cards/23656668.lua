-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23656668, "Gravity Controller", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card in the Extra Monster Zone cannot be destroyed by battle with a monster in the Main Monster Zone.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
