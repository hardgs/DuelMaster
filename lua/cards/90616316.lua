-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90616316, "The Fabled Peggulsus", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is discarded to the GY: You can Special Summon it in face-down Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When this card is flipped face-up: You can reveal 1 \"Fabled\" monster in your hand; send 1 \"Fabled\" monster from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "fabled" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
