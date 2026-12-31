-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56460688, "Different Dimension Gate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by targeting 1 monster on each side of the field; banish those targets.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard: Return those banished monsters to the field in the same battle positions they were in.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
