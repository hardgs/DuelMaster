-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36261276, "Interdimensional Matter Transporter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster you control; banish that target until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
