-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89776023, "Evoltile Pholis", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 \"Evoltile\" monster from your hand or GY in face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "evoltile" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can Set 1 \"Evo-Force\" or \"Evo-Instant\" directly from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evo-force", "evo-instant" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
