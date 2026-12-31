-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25725326, "Prank-Kids Meow-Meow-Mu", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Prank-Kids\" monster you control would Tribute itself to activate its effect during your opponent's turn, you can banish this card you control or from your GY instead.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
