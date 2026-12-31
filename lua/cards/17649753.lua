-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17649753, "Worm Rakuyeh", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can only declare an attack the turn it was flipped face-up. If this card attacks, it is changed to face-down Defense Position at the end of the Battle Phase.",
  }
end)
