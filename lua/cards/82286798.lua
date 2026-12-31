-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82286798, "Kashtira Akstra", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up \"Kashtira\" Xyz Monster(s) you control is destroyed by battle or card effect: Banish 1 \"Visas Starfrost\" from your hand, your Deck, or your Monster Zone, and if you do, Special Summon 1 \"Vicious Astraloud\" from your Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "visas starfrost" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "vicious astraloud" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 2,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished: You can target 1 of your banished \"Visas Starfrost\"; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "visas starfrost" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
