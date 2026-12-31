-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16008155, "Reptilianne Servant", function(c)
  c:ignition{
    range = { "monster" },
    description = "Destroy this card if there are face-up monsters on the field other than this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Destroy this card when it is targeted by the effect of a Spell or Trap Card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
