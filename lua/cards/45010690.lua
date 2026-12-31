-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45010690, "Flowerbot", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard: Draw 1 card, then place 1 card from your hand on the top of the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
