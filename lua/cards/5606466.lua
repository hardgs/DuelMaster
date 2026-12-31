-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5606466, "D.D. Trap Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent Sets exactly 1 monster (and no other cards): Target that Set monster and 1 monster you control; destroy those targets, and if you do, banish them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
