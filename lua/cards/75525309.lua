-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75525309, "Six Style - Dual Wield", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If the only monster you control is 1 \"Six Samurai\" monster in face-up Attack Position: Target 2 cards your opponent controls; return those targets to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
