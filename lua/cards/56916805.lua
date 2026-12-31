-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56916805, "Energy Drain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster you control; it gains 200 ATK/DEF for each card your opponent currently has in their hand, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
