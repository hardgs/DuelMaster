-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30155789, "Brutal Potion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when you inflict damage to your opponent with a card effect, the equipped monster gains 1000 ATK until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
