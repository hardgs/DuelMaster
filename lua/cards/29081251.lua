-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29081251, "Hubrow, Founder of the Ominous Observers", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can send 1 Level 6 or higher Zombie monster from your Deck to the GY, except \"Hubrow, Founder of the Ominous Observers\", then you can add 1 Level 6 or higher Zombie monster from your GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", levelMin = 6 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster", levelMin = 6 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    description = "If a monster(s) is Special Summoned from the GY, while this card is in the Monster Zone, you can (except during the Damage Step): Immediately after this effect resolves, Xyz Summon 1 Zombie Xyz Monster.",
    condition = function(g) return true end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { race = "Zombie", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
