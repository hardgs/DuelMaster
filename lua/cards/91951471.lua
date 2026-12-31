-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91951471, "Vanquish Soul Dust Devil", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Vanquish Soul\" monster you control; change its battle position, then you can change face-up monsters your opponent controls to face-down Defense Position, up to the number of \"Vanquish Soul\" monsters you control with different names.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "vanquish soul" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
    end,
  }
end)
