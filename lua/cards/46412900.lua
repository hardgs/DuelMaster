-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46412900, "Volcanic Emperor", function(c)
  c:ignition{
    range = { "banished" },
    description = "When Summoned this way: You can inflict 500 damage to your opponent for each banished Pyro monster, then you can Set 1 \"Volcanic\" Trap directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "volcanic" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Each time your opponent Special Summons a monster(s), inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
