-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89258225, "Winged Minion", function(c)
  c:continuous{
    range = { "monster" },
    description = "Tribute this face-up card. Select 1 face-up Fiend-Type monster on the field. Increase the ATK and DEF of the monster by 700 points as long as it remains face-up on the field.",
  }
end)
