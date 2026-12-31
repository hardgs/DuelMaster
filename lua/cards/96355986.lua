-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96355986, "Enchanted Javelin", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 attacking monster. Gain Life Points equal to its ATK.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
