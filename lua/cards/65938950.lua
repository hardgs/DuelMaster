-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65938950, "Don't Slip, the Dogs of War", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When either player draws a Tuner(s) for their normal draw in their Draw Phase: They can reveal that card(s); they draw 2 cards. If your opponent draws by this effect: You lose 2000 LP, and if you do, send this card to the GY.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
