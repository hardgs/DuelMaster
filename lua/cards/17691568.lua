-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17691568, "Gagaku-P.U.N.K. Crash Beat", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent activates a card or effect that targets your \"P.U.N.K.\" monster(s): You can target 1 card your opponent controls; destroy it. Crash Beat\" once per turn.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
