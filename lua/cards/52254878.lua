-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52254878, "Dimensional Allotrope Varis", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster with the same Type or Attribute as this card.",
    props = { "indestructible_battle" },
  }
end)
