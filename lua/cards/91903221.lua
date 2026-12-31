-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91903221, "Evoltile Elginero", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card on the field is Tributed and sent to the Graveyard: Draw 1 card, then, you can shuffle 1 Dinosaur-Type monster from your hand into the Deck, then add 1 \"Evoltile\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evoltile" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
