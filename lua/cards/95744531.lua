-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95744531, "Griggle", function(c)
  c:ignition{
    range = { "monster" },
    description = "When the control of this face-up card on the field shifts to your opponent, increase your Life Points by 3000 points.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
