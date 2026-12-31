-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80352158, "Magnet Reverse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 of your Machine or Rock monsters, that is banished or is in your GY, that cannot be Normal Summoned/Set; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { race = "Machine", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
