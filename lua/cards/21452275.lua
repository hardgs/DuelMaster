-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21452275, "Aroma Jar", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card is flipped face-up, this card cannot be destroyed by battle while it is face-up on the field.",
    props = { "indestructible_battle" },
  }
end)
