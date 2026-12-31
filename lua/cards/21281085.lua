-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21281085, "Fabled Levilazebul", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase (Quick Effect): You can Tribute any number of \"Fabled\" monsters, and if you do, take control of that many face-up monsters your opponent controls, but their effects are negated.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "fabled" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY: You can target 1 other \"Fabled\" card in your GY; return this card to the Extra Deck, and if you do, add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fabled" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
