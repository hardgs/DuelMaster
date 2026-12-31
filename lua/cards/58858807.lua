-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58858807, "Tellarknight Constellar Caduceus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can target 1 \"tellarknight\" and/or 1 \"Constellar\" card in your GY; add them to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "tellarknight", "constellar" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"tellarknight\" or 1 \"Constellar\" monster from your hand or Deck, and detach 1 material from this card; this effect becomes that banished monster's effect that activates when it is Normal Summoned.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
