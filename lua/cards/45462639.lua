-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45462639, "Dark Red Enchanter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned: Place 2 Spell Counters on it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can remove 2 Spell Counters from this card; discard 1 random card from your opponent's hand.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
