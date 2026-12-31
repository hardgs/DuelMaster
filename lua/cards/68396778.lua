-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68396778, "Faustian Bargain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Special Summoned monster on either field; send it to the GY, and if you do, Special Summon 1 Level 4 or lower Normal Monster from your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
