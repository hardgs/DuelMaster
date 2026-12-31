-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58308221, "Extra Pendulum", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase this turn, you can conduct 1 Pendulum Summon of a monster(s) from your Extra Deck in addition to your Pendulum Summon. (You can only gain this effect once per turn.)",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
