-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58147549, "Masked HERO Goka", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Must be Special Summoned with \"Mask Change\". Gains 100 ATK for each \"HERO\" monster in your GY.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
end)
