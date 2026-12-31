-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93554166, "Dark World Lightning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Set card on the field; destroy that target, then discard 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
