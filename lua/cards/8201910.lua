-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8201910, "Star Boy", function(c)
  c:continuous{
    range = { "monster" },
    description = "As long as this card remains face-up on the field, increase the ATK of all WATER monsters by 500 points and decrease the ATK of all FIRE monsters by 400 points.",
  }
end)
