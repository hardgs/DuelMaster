-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9272381, "Stellarknight Constellar Diamond", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase 2, you can also Xyz Summon this card by using a \"tellarknight\" Xyz Monster you control as the Xyz Material, except \"Stellarknight Constellar Diamond\".",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { names = { "tellarknight" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when an opponent's DARK monster activates its effect: You can detach 1 Xyz Material from this card; negate that activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
