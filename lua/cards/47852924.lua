-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47852924, "Soul of the Pure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase your Life Points by 800 points.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
