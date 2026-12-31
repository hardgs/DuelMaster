-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36672909, "Regenesis Cycle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a monster with 2500 original ATK or DEF: Target 1 card your opponent controls, or you can target 2 if you control \"Regenesis Lord\"; banish that card(s).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { names = { "regenesis lord" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY, except the turn it was sent there: You can banish it; Special Summon 1 monster with 2500 ATK or DEF from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", atk = 2500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
