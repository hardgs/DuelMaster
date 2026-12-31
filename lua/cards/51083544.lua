-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51083544, "Frost Tiger", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 Level 5 or higher WATER Spellcaster monster or 1 \"Twin Pillars of Ice\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "twin pillars of ice" }, race = "Spellcaster", attribute = "WATER", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
