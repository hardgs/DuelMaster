-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40937767, "Grave Ohja", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a monster on your side of the field is Flip Summoned, inflict 300 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
