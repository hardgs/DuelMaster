-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25880422, "Block Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up Attack Position monster your opponent controls; change that target to face-up Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
