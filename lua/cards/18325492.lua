-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18325492, "Gyroid", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
