-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79178930, "Karakuri Klock", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a face-up Defense Position \"Karakuri\" monster is selected as an attack target. Destroy all face-up monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
