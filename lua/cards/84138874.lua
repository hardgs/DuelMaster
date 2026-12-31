-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84138874, "Volcanic Inferno", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect on the field: You can banish 1 Pyro monster from your GY; inflict 500 damage to your opponent, then, if you banished a \"Volcanic\" monster to activate this effect, you can negate that effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Pyro", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
      kit.op(g, { op = "negate" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's End Phase: You can target up to 2 of your \"Volcanic\" monsters that are banished and/or in your GY; place them on the bottom of your Deck in any order.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = { "grave", "banished" }, who = "me", filter = { names = { "volcanic" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
