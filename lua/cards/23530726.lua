-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23530726, "Surgical Striker - S.P.E.C.T.R.A.", function(c)
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect as Chain Link 2 or higher (Quick Effect): You can banish 2 Spells from your hand and/or GY; negate that effect, then you can destroy 1 card your opponent controls.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
