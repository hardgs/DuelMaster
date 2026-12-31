-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59374259, "Furtive Techniques Fur Hire, Fur All Your Ultimate Moves", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target face-up cards on the field, up to the number of monsters \"Fur Hire\" you control with different names; destroy those targeted cards, or if you control at least 1 each of Level 8 or higher and Link-3 or higher monsters \"Fur Hire\", you can banish those targeted cards instead. If a Level 8 or hig",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "fur hire" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
