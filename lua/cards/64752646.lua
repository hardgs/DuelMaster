-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64752646, "Fire Princess", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time you gain Life Points, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
