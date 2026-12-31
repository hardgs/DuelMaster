-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70046172, "Rush Recklessly", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; it gains 700 ATK until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
