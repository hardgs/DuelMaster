-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55773067, "Drop Off", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent draws for their normal draw in their Draw Phase: Your opponent discards 1 card they just drew.",
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "opponent", n = 1 })
    end,
  }
end)
