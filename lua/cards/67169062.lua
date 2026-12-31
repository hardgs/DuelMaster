-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67169062, "Pot of Avarice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 5 monsters in your GY; shuffle all 5 into the Deck, then draw 2 cards.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
