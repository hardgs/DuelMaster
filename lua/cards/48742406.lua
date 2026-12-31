-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48742406, "Fairy Archer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can inflict 400 damage to your opponent for each face-up LIGHT monster you control.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
