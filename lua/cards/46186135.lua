-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46186135, "Enlightenment Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can pay 2000 LP; banish all other cards on the field and in the GYs.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: Send the top 4 cards of your Deck to the GY.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 4 })
    end,
  }
  c:ignition{
    range = { "banished" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: You can add 2 of your banished monsters to your hand (1 \"Judgment Dragon\" and 1 \"Punishment Dragon\"), then you can Special Summon both, ignoring their Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
