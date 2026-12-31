-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3810071, "Monk Fighter", function(c)
  c:continuous{
    range = { "monster" },
    description = "Battle Damage to this card's controller from a battle involving this card becomes 0.",
  }
end)
