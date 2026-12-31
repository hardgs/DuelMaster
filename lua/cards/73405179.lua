-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73405179, "Iron Knight", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field is destroyed by battle or sent to the GY by a card effect: You can add 1 \"Iron Hans\" from your Deck to your hand, or, if \"Golden Castle of Stromberg\" is in a Field Zone, you can add 1 Warrior monster from your Deck to your hand, instead.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "iron hans" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
