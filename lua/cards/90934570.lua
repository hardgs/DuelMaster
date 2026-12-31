-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90934570, "Infestation Terminus", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"lswarm\" monster you control and 2 cards your opponent controls; banish the first target, and if you do, return the second targets to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "lswarm" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
