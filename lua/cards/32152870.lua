-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32152870, "Scareclaw Decline", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Primitive Planet Reichphobia\" you control or in your GY; return it to the hand, then, if you control \"Visas Starfrost\", you can change 1 face-up monster your opponent controls to face-down Defense Position. If 3 or more Defense Position monsters are on the field: You can banish this card f",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "primitive planet reichphobia" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "scareclaw" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
