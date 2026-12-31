-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80741828, "Witch's Apprentice", function(c)
  c:continuous{
    range = { "monster" },
    description = "As long as this card remains face-up on the field, increase the ATK of all DARK monsters by 500 points and decrease the ATK of all LIGHT monsters by 400 points.",
  }
end)
