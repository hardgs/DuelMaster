-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35346968, "Solemn Wishes", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Increase your Life Points by 500 points each time you draw a card (or cards).",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
