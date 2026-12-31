-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65872270, "Igknight Burst", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can destroy up to 3 other \"Igknight\" cards you control, then return an equal number of cards your opponent controls to the hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "igknight" }, excludeSelf = true }, n = { min = 1, max = 3 } } })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard: You can add 1 face-up \"Igknight\" Pendulum Monster from your Extra Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "igknight" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
