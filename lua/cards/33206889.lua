-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33206889, "Performage Trapeze Witch", function(c)
  c:ignition{
    range = { "monster" },
    description = "When an attack is declared involving your \"Performage\" monster and an opponent's monster: You can make that opponent's monster lose 600 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -600, dur = "end_turn" })
    end,
  }
end)
