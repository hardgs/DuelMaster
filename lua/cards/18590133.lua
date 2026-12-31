-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18590133, "Goblin King", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control another Fiend-Type monster, this card cannot be attacked. The ATK and DEF of this card are each equal to the number of Fiend-Type monsters on the field (excluding this card) x 1000.",
  }
end)
