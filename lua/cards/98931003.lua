-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98931003, "Nanana", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Level 7 or Rank 7 monster you control; it gains 700 ATK/DEF until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", level = 7 } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 700, dur = "end_turn" })
    end,
  }
end)
