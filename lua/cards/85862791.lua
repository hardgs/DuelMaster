-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85862791, "Fighting Dirty", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) you control and a card(s) your opponent controls are destroyed by battle or card effect at the same time: Each player draws 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "both" })
    end,
  }
end)
