-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73136204, "Sylvan Lotuswain", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can excavate a number of cards from the top of your Deck, equal to the number of cards your opponent controls, send any excavated Plant-Type monsters to the Graveyard, also place the other cards on the bottom of your Deck in any order.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card is excavated from the Deck and sent to the Graveyard by a card effect: You can target up to 5 \"Sylvan\" cards in your Graveyard, except \"Sylvan Lotuswain\"; place them on the bottom of your Deck in any order.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 5 }, where = "grave", who = "me", filter = { names = { "sylvan", "sylvan lotuswain" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
