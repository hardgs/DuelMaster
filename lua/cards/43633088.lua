-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43633088, "Emergency Apport", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 of your Level 5 or lower Psychic monsters that is banished or in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { race = "Psychic", kind = "monster", levelMax = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
