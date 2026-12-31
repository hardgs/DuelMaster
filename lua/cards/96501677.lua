-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96501677, "Catnipped Kitty", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be attacked if there is another Beast-Type monster on your side of the field. Once per turn, you can make the DEF of 1 monster on your opponent's side of the field 0 until the end of this turn.",
  }
end)
