-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69120785, "The Bystial Alba Los", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this face-up card in its owner's control leaves the field because of an opponent's card effect: You can banish all face-down cards in the Extra Decks, face-up, until your opponent's End Phase.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "extra", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
end)
