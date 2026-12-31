-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46874015, "Return of the Six Samurai", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Six Samurai\" monster in your GY; Special Summon that target. Destroy it during the End Phase of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "six samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
