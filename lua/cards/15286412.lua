-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15286412, "Nordic Relic Gungnir", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish 1 \"Aesir\" or \"Nordic\" monster you control, then target 1 card on the field; destroy it, also during your 2nd End Phase after activation, return the monster you banished to activate this card to the field in face-up Attack Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
