-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66288028, "Fortress Warrior", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
