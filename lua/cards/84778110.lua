-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84778110, "Flint Cragger", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can discard 1 card, and if you do, send 1 \"Fossil\" Fusion Monster from your Extra Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "fossil" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this card from the field to the GY; inflict 500 damage to your opponent, then, if \"Fossil Fusion\" is in your GY, you can return to your GY, 1 of your banished cards that is \"Fossil Fusion\" or mentions it.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
