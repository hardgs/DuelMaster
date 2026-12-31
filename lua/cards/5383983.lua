-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5383983, "Divine Anima Infinity the Creation Cubic Overlord", function(c)
  c:quick{
    range = { "banished" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can shuffle all your banished \"Cubic\" cards into the Deck, and if you do, destroy 1 card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { names = { "cubic" } }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this face-up card in its owner's control leaves the field by an opponent's card: You can Special Summon up to 3 \"Vijam the Cubic Seed\" from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "vijam the cubic seed" }, kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
