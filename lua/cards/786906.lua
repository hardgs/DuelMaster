-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(786906, "Fateful Hour", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster that cannot be Normal Summoned/Set in either GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
