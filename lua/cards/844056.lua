-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(844056, "Red Arrows", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target up to 2 face-up monsters in the Extra Monster Zone(s); banish them until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
