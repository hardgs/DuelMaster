-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18190572, "Micro Ray", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; that target's DEF becomes 0 until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", value = 0 })
    end,
  }
end)
