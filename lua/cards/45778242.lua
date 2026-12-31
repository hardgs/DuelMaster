-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45778242, "Cliant", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this Normal Summoned/Set card is face-up on the field, all Cyberse monsters you control gain 500 ATK/DEF during your turn only.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Cyberse", kind = "monster", faceUp = false }, t, g) end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this card on the field would be destroyed by battle or card effect, you can destroy 1 Cyberse monster in your hand or face-up field instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Cyberse", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
