-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33508719, "Morphing Jar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Both players discard as many cards as possible from their hands, then each player draws 5 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "both", all = true, n = 99 })
      kit.op(g, { op = "draw", n = 5, who = "both" })
    end,
  }
end)
