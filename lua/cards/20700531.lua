-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20700531, "Pilgrim of the Ice Barrier", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle with a monster with 1900 or more ATK.",
    props = { "indestructible_battle" },
  }
end)
