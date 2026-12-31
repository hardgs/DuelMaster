-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27632240, "Altitude Knight", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = { "returned_to_hand", "returned_to_deck" },
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if another monster on the field returns to the hand or Main Deck: Send 1 WIND monster from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "WIND", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
