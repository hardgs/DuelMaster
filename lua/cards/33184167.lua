-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33184167, "Tribe-Infecting Virus", function(c)
  c:ignition{
    range = { "monster" },
    description = "Destroy all face-up monsters of the declared Type on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
