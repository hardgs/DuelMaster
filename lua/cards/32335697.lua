-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32335697, "Haunted Zombies", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Banish 1 Zombie monster from either GY and Special Summon 2 \"Haunted Tokens\" (Zombie/DARK/ATK 0/DEF 0) with the same Level as the banished monster.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = { "grave", "banished" }, filter = { names = { "haunted tokens" }, race = "Zombie", attribute = "DARK", kind = "monster", isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is in your GY: You can shuffle 1 of your banished Zombie monsters into the Deck, and if you do, Set this card, but banish it when it leaves the field.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
