-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28265983, "Dried Winds", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you gain LP: Target 1 face-up monster your opponent controls; destroy it. If you control an \"Aroma\" monster and your LP is at least 3000 higher than your opponent's: You can pay LP equal to the difference; destroy face-up monsters your opponent controls whose combined ATK is less than or equal to",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
