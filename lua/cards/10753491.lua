-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10753491, "Sylvan Cherubsprout", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Special Summoned: You can choose either 1 or 2, then excavate that many cards from the top of your Deck, send any excavated Plant-Type monsters to the Graveyard, also place the other cards on the bottom of your Deck in any order.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is excavated from the Deck and sent to the Graveyard by a card effect: You can Special Summon 1 Level 1 Plant-Type monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
