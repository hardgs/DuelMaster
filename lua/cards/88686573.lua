-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88686573, "Nimble Angler", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card is sent from the hand or Deck to the Graveyard: You can Special Summon up to 2 Level 3 or lower \"Nimble\" monsters from your Deck, except \"Nimble Angler\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nimble" }, kind = "monster", levelMax = 3 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
