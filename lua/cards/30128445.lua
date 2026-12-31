-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30128445, "Transcendosaurus Drillygnathus", function(c)
  c:ignition{
    range = { "banished" },
    description = "You can detach 1 material from this card, then target 1 of your banished Dinosaur monsters; Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { race = "Dinosaur", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can shuffle 1 Normal Monster from your GY into the Deck, then you can Special Summon this card.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
