-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17189532, "Phantom Bounzer", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card on the field is destroyed and sent to the Graveyard: You can add 2 \"Bounzer\" cards from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "bounzer" } }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
