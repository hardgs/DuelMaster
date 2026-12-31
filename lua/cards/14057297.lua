-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14057297, "Multiple Destruction", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If both players have 3 or more cards in their hand: Each player places their entire hand on the bottom of the Deck in any order, also you lose LP equal to the total number of cards returned to the Deck by this effect x 300 (min. 1), then each player draws 5 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 5, who = "both" })
    end,
  }
end)
