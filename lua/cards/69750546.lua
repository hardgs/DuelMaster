-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69750546, "Volcanic Scattershot", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard: Inflict 500 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard by the effect of a \"Blaze Accelerator\" card: You can send 2 \"Volcanic Scattershots\" from your hand and/or Deck to the Graveyard; destroy all monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
