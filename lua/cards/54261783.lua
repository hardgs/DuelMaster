-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54261783, "Ghostrick Freeze", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can shuffle up to 5 \"Ghostrick\" cards from your GY and/or banishment into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = { names = { "ghostrick" } }, n = { min = 1, max = 5 } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card in your possession is sent to your GY by an opponent's card: You can change all monsters your opponent controls to face-down Defense Position. The monsters that were, cannot change their battle positions.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
