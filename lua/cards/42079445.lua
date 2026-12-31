-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42079445, "Descending Lost Star", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Synchro Monster in your Graveyard; Special Summon that target in Defense Position, but its effects are negated, its Level is reduced by 1, its DEF becomes 0, also its battle position cannot be changed.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", value = 0 })
    end,
  }
end)
