-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6609736, "Noh-P.U.N.K. Deer Note", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 other \"P.U.N.K.\" monster in your hand; Special Summon either the revealed monster or this card, and send the other to the GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to your GY: You can target 1 \"P.U.N.K.\" monster in your GY, except a Level 5 monster; Special Summon it, but you cannot Special Summon \"Noh-P.U.N.K.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "p.u.n.k." }, kind = "monster", level = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
