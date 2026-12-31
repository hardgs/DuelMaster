-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43528009, "Gold Moon Coin", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 2 cards from your hand to your opponent's hand, then draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
