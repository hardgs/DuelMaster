-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80559548, "Speedroid Razorang", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up monster on the field; change this card to Defense Position, and if you do, that target loses 800 ATK until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -800, dur = "end_turn" })
    end,
  }
end)
