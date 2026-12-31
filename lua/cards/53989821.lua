-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53989821, "SPYRAL GEAR - Utility Wire", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control \"SPYRAL Super Agent\": Target 1 face-up card your opponent controls; place it on top of the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
