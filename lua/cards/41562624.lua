-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41562624, "Shiranui Squire", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned, you can: Special Summon 1 \"Shiranui Spectralsword\" monster from your hand or Deck, also you cannot Special Summon monsters for the rest of this turn, except Zombie monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "shiranui spectralsword" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can draw 1 card, then discard 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
