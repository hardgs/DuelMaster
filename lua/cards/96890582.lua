-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96890582, "Flash Assailant", function(c)
  c:continuous{
    range = { "monster" },
    description = "Decrease the ATK and DEF of this card by 400 points for each card in your hand.",
  }
end)
