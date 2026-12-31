-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40502912, "Aria the Melodious Diva", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this Special Summoned card is on the field, \"Melodious\" monsters you control cannot be targeted by card effects, or be destroyed by battle.",
    props = { "cannot_be_targeted", "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ names = { "melodious" }, kind = "monster" }, t, g) end,
  }
end)
