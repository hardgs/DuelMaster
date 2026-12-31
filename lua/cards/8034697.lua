-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8034697, "Magical Marionette", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell Card resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each Spell Counter on it.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "You can remove 2 Spell Counters from this card, then target 1 monster on the field; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
