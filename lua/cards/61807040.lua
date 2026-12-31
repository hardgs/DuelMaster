-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61807040, "Flelf", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn: You can reveal 1 monster in your hand; increase the Level of this card by the Level of that monster, until the End Phase.",
  }
end)
