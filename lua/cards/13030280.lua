-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13030280, "CXyz Comics Hero Legend Arthur", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
