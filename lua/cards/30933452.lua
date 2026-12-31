-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30933452, "Marincess Blue Crystal Heart", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as \"Marincess Crystal Heart\".)\nYou can target 1 \"Marincess\" Link Monster in your GY; Special Summon it to your zone this card points to.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "marincess" }, kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as material for a Link-3 or higher \"Marincess\" Link Monster: You can send 1 \"Marincess\" card from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "marincess" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
