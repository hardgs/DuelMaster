-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61775475, "Arms of Genex Return Zero", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a monster effect (Quick Effect): You can banish 1 monster from your GY with the same Attribute; negate the activation, and if you do, destroy that monster.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You can only banish each Attribute once per turn to activate this effect of \"Arms of Genex Return Zero\".) Once per turn: You can target up to 6 of your \"Genex\" monsters with different Attributes that are banished and/or in your GY; shuffle them into the Deck, then you can destroy up to that many ca",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 6 }, where = { "grave", "banished" }, who = "me", filter = { names = { "genex" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
