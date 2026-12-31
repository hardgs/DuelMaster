-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23649496, "Number 18: Heraldry Patriarch", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, during either player's turn, if 2 or more monsters with the same name are on the field: You can detach 1 Xyz Material from this card; choose 1 monster among those with the same name, and destroy all other monsters with that name.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard: You can send 2 \"Heraldic Beast\" monsters from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
