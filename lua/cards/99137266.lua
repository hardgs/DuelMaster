-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99137266, "Swordsoul Strife", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) is banished (except during the Damage Step): You can banish 1 Wyrm Synchro Monster or 1 \"Swordsoul\" card from your hand, Deck, GY, or that is face-up on either field.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "swordsoul" }, race = "Wyrm", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 2,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can Special Summon 1 \"Swordsoul Token\" (Wyrm/Tuner/WATER/Level 4/ATK 0/DEF 0). While that Token is in the Monster Zone, the player who Summoned it cannot Special Summon monsters from the Extra Deck, except Synchro Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Swordsoul", atk = 0, def = 0, level = 4, attribute = "WATER" })
    end,
  }
end)
