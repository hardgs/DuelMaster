-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3204467, "Worm Solid", function(c)
  c:ignition{
    range = { "monster" },
    description = "If your opponent takes Battle Damage from attacking this card, at the end of the Damage Step select 1 Spell or Trap Card your opponent controls, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
