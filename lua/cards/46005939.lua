-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46005939, "Pendulum Xyz", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 2 cards in your Pendulum Zones; Special Summon both targets, but negate their effects, then, immediately after this effect resolves, Xyz Summon 1 Xyz Monster using only those 2 monsters. When you do, you can treat the Level of 1 of the monsters the same as the other monster's.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
