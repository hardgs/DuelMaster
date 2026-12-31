-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2130625, "Numinous Healer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Increase your Life Points by 1000 points. Also, increase your Life Points by 500 points for each \"Numinous Healer\" card in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
