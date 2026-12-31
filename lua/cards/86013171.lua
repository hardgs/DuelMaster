-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86013171, "Kozmo Scaredy Lion", function(c)
  c:quick{
    range = { "hand", "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card; Special Summon 1 Level 3 or higher \"Kozmo\" monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "kozmo" }, kind = "monster", levelMin = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay 500 LP, then target 3 of your banished \"Kozmo\" monsters; return them to the Graveyard, and if you do, inflict 500 damage to your opponent.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "kozmo" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
