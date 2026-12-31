-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67464807, "Dora of Fate", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card during your opponent's turn. Select 1 face-up monster on your opponent's side of the field. When you Normal Summon a monster that is 1 Level lower than the selected monster during your next turn, inflict damage to your opponent's Life Points equal to the Level of the ",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
