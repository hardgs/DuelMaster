-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72142276, "Molten Conduction Field", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 2 \"Laval\" monsters from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "laval" }, kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
