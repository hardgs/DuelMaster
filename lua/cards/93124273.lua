-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93124273, "Samurai Cavalry of Reptier", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card attacks an opponent's face-up monster that is not a Pendulum Monster: You can destroy that monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
