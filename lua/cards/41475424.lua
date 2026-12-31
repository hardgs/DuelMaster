-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41475424, "Mektimed Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Meklord\" monster you control and 1 card your opponent controls; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "meklord" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
