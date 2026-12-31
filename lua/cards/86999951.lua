-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86999951, "Crystal God Tistina", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can change as many monsters your opponent controls as possible to face-down Defense Position, then you can send all face-up cards your opponent controls to the GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can change as many monsters your opponent controls as possible to face-down Defense Position, then you can send all face-up cards your opponent controls to the GY.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
