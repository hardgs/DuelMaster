-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18313046, "Ukiyoe-P.U.N.K. Rising Carp", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this Fusion Summoned card; Special Summon up to 2 \"P.U.N.K.\" monsters with different names from each other from your hand and/or Deck, except Level 8 monsters, in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you Synchro Summoned using this card as material: You can target 1 \"P.U.N.K.\" monster you control; it can make a second attack during each Battle Phase this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "p.u.n.k." }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
