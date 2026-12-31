-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28859794, "Shield Wing", function(c)
  c:continuous{
    range = { "monster" },
    description = "Twice per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
