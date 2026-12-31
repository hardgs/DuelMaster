-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96677818, "Spellbook Organization", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Look at the top 3 cards of your Deck, then return them to the top of the Deck in any order.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
