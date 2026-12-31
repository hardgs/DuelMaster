-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63630268, "Butterspy Protection", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up Attack Position monster on the field; change it to face-up Defense Position, also any damage you take for the rest of this turn is halved.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
