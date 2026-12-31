-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39590415, "Reindsurm Amurusa", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Ritual Summoned: You can add 2 non-WIND \"Reindsurm\" monsters from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "reindsurm" }, attribute = "WIND", kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY, except by battle (except during the Damage Step): You can Ritual Summon 1 Insect Ritual Monster from your hand, by Tributing monsters from your hand or field, and/or shuffling Insect and/or Dragon monsters from your GY into the Deck, whose total Levels equal or exceed",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { race = "Insect", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "hand", "monster" }, filter = { race = "Dragon", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
