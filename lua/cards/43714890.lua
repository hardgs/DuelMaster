-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43714890, "Man-Thro' Tro'", function(c)
  c:ignition{
    range = { "monster" },
    description = "By Tributing 1 Normal Monster (except a Token) on your side of the field, inflict 800 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
