-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90939874, "Six Strike - Sextuple Barrage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control 3 or more \"Six Samurai\" Synchro Monsters with different names (for every 6 Bushido Counters you control, reduce this number by 1): Destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Set card in its owner's control is destroyed or banished by an opponent's activated effect: You can Special Summon 1 \"Six Samurai\" monster or 1 \"Shien\" Effect Monster from your Deck/Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "six samurai", "shien" }, kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
