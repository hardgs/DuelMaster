-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46925518, "Ghostrick Doll", function(c)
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
    description = "When this card is flipped face-up: During the End Phase, change as many face-up monsters on the field as possible to face-down Defense Position, then you can Special Summon 1 \"Ghostrick\" monster from your Deck in face-down Defense Position, whose Level is less than or equal to the number of monsters",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ghostrick" }, kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
