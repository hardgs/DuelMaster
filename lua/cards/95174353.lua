-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95174353, "Ameba", function(c)
  c:ignition{
    range = { "monster" },
    description = "When the control of this face-up card on the field shifts to your opponent, inflict 2000 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
end)
