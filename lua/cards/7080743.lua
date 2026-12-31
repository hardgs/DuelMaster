-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7080743, "Express Train Trolley Olley", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "An Xyz Monster that was Summoned using this card on the field as Xyz Material gains this effect.\n\u{25cf} If it is Xyz Summoned: It gains 800 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
end)
