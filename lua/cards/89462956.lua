-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89462956, "Dealer's Choice", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player shuffles their Deck, then each player draws 1 card, then each player discards 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
