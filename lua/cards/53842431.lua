-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53842431, "Mythical Beast Master Cerberus", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no card in your other Pendulum Zone: You can destroy this card, and if you do, add 1 Level 7 or lower \"Mythical Beast\" Effect Monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mythical beast" }, race = "Beast", kind = "monster", levelMax = 7, isEffect = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time a Spell Card is activated, place 2 Spell Counters on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 2, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects while 4 or more Spell Counters are on your field.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can remove 4 Spell Counters from your field, then target 1 monster your opponent controls; banish it face-up, and if you do, this card gains ATK equal to the banished monster's original ATK until the end of the opponent's turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
