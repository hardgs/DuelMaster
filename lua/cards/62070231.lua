-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62070231, "Number 94: Crystalzero", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can detach 1 Xyz Material from this card, then target 1 face-up monster on the field; its ATK becomes half its current ATK until the end of your turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "end_turn" })
    end,
  }
end)
