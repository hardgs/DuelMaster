-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55393975, "Angelechy Destrier", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 monster in another column; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is placed in the Spell & Trap Zone as a Continuous Spell: You can add 1 \"Angelechy\" Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "angelechy" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "While this card is treated as a Continuous Spell, each time your opponent activates a card or effect, inflict 500 damage to your opponent when it resolves.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
