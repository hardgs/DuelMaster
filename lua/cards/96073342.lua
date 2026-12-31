-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96073342, "Zefra War", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 other \"Zefra\" card you control and 1 card your opponent controls; destroy them. If you have 2 \"Zefra\" cards in your Pendulum Zones, you can activate this card from your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { names = { "zefra" }, excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
