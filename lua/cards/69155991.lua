-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69155991, "Scrap Shark", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an Effect Monster's effect or a Spell/Trap Card is activated, destroy this face-up card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed by the effect of a \"Scrap\" card and sent to the Graveyard, you can send 1 \"Scrap\" monster from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "scrap" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
