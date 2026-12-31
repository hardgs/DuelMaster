-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22123627, "Moray of Greed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle 2 WATER monsters from your hand into the Deck, then draw 3 cards.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "WATER", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
