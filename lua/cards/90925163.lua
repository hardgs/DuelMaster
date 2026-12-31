-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90925163, "Dancing Fairy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "As long as this card remains in face-up Defense Position on your side of the field, increase your Life Points by 1000 points during each of your Standby Phases.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
