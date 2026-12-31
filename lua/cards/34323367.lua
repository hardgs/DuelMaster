-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34323367, "Performage Water Dancer", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Performage\" monster: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster declares an attack: You can target 1 Attack Position monster on the field; change it to Defense Position.",
    condition = function(g) return (g.attack ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Pendulum Summoned: You can add 1 \"Polymerization\" from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field is destroyed by battle or card effect: You can target 1 Attack Position monster on the field; change it to Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
