-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81843628, "Needle Worm", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Send the top 5 cards of your opponent's Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
