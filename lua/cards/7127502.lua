-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7127502, "Lector Pendulum, the Dracoverlord", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the start of the Damage Step, if this card battles a Pendulum Monster: Destroy both that monster and this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
