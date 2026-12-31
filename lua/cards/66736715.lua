-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66736715, "Moissa Knight, the Comet General", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you draw this card: You can reveal it; during your Main Phase this turn, you can conduct 1 Pendulum Summon of a monster(s) from your hand in addition to your Pendulum Summon.",
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
