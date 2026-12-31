-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25789292, "Forbidden Chalice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; until the end of this turn, that target gains 400 ATK, but its effects are negated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
