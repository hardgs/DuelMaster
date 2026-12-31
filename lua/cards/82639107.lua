-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82639107, "Convert Contact", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters: Send 2 \"Neo-Spacian\" monsters (1 from your hand and 1 from your Deck) to the GY, then draw 2 cards.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "neo-spacian" }, kind = "monster" }, n = { min = 2, max = 2 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
