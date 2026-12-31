-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21007444, "Double-Edged Sword Technique", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 2 \"Six Samurai\" monsters in your GY; Special Summon those targets in Attack Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "six samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase of this turn, destroy them, and if you do, take damage equal to those destroyed monsters' ATK.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
