-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6178850, "Fighting Spirit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster gains 300 ATK for each monster your opponent controls. If it would be destroyed by battle, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
