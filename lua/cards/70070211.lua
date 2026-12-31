-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70070211, "Joruri-P.U.N.K. Nashiwari Surprise", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Set card your opponent controls, or, if you control a \"P.U.N.K.\" monster, you can target 1 face-up card your opponent controls instead; destroy it. Nashiwari Surprise\" per turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "p.u.n.k." }, kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
