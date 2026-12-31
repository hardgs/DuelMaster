-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14550855, "Infernity Inferno", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard up to 2 cards, and send the same number of \"Infernity\" cards from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "infernity" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
