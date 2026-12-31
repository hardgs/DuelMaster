-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465006, "Cyber Alnair", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 \"Cyber Emergency\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cyber emergency" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can activate this effect; during the End Phase of this turn, shuffle up to 7 of your banished Machine \"Cyber\" monsters into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { names = { "cyber" }, race = "Machine", kind = "monster" }, n = { min = 1, max = 7 } }, pos = "shuffle" })
    end,
  }
end)
