-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85325774, "Charge Into a Dark World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Level 4 or lower Fiend monster in your GY; Special Summon it, then discard 1 Fiend monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Fiend", kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
