-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31281980, "Healing Wave Generator", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can select another face-up monster you control to gain Life Points equal to that monster's Level x 100.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 100 })
    end,
  }
end)
