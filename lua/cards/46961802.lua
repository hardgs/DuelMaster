-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46961802, "Cross Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 face-up Attack Position monsters you control with the same ATK; this turn, one of them can attack your opponent directly and the other cannot attack.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
