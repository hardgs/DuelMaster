-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82896870, "Fluffal Dolphin", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Toy Vendor\" in your GY; Set it, and if you do, send 1 \"Fluffal\" monster or 1 \"Edge Imp Sabres\" from your Deck to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "toy vendor" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "fluffal", "edge imp sabres" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Fusion Material for a Fusion Summon: You can shuffle into the Deck, 1 of your \"Fusion\" Spells or \"Polymerization\" Spells that is banished or in your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
