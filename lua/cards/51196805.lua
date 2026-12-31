-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51196805, "Ghostrick Skeleton", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can change this card to face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is flipped face-up: Banish cards from the top of your opponent's Deck face-down, up to the number of \"Ghostrick\" monsters you control.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "deck", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
end)
