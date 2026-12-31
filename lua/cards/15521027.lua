-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15521027, "Morphtronic Smartfon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by banishing 1 \"Morphtronic\" monster from your Graveyard.\n\u{25cf} While in Attack Position: Once per turn: You can roll a six-sided die, excavate that many cards from the top of your Deck, add 1 excavated \"Morphtronic\" card to ",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
