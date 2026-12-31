-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55737443, "Exxod, Master of The Guard", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time an EARTH monster is Flip Summoned while this card remains face-up on the field, inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
