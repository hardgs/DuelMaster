-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80233946, "Gora Turtle", function(c)
  c:continuous{
    range = { "monster" },
    description = "As long as this card remains face-up on the field, monsters with an ATK equal to 1900 or more cannot declare an attack.",
  }
end)
