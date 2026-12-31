-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87624166, "Ancient Forest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When you activate this card, change any Defense Position monster(s) to face-up Attack Position. Flip Effects are not activated at this time. If a monster attacks, destroy it at the end of that turn's Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
