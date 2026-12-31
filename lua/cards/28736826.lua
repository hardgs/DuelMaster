-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28736826, "Ultimate Baseball Homerun King", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle: You can make this card gain 1000 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
