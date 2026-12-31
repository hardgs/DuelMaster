-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11685347, "Blast Asmodian", function(c)
  c:ignition{
    range = { "monster" },
    description = "If any Spell or Trap Card(s) are Chained, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
