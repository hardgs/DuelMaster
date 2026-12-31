-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37812118, "Cup of Ace", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Toss a coin: \u{25cf} Heads: Draw 2 cards.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tails: Your opponent draws 2 cards." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 2, who = "opponent" })
      end
    end,
  }
end)
