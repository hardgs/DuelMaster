-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16188701, "Lady Debug", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 Level 3 or lower Cyberse monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Cyberse", kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
