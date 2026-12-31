-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34143852, "Heroic Challenger - Extra Sword", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "An Xyz Monster that was Summoned using this card as Xyz Material gains this effect.\n\u{25cf} When it is Xyz Summoned: It gains 1000 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
