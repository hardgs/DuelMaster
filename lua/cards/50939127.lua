-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50939127, "Different Dimension Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle with a monster that has 1900 or less ATK.",
    props = { "indestructible_battle" },
  }
end)
