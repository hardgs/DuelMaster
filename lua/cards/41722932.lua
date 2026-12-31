-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41722932, "Dark Mambele", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 3 or more DARK monsters: Target 1 face-up card on the field; banish that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
