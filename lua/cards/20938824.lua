-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20938824, "Maliss <P> March Hare", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "During the Main Phase, if this card is in your hand (Quick Effect): You can banish 1 other \"Maliss\" card from your hand or GY, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = { names = { "maliss" }, excludeSelf = true }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished: You can pay 300 LP, then target 1 of your banished \"Maliss\" monsters; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "maliss" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
