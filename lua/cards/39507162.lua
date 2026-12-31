-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39507162, "Blade Knight", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 400 ATK while you have 1 or less cards in your hand. If you control no other monsters, the effects of Flip monsters destroyed by battle with this card are negated.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
