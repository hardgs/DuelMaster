-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16191953, "Master Gig", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can pay 1000 Life Points to destroy monsters your opponent controls equal to the number of face-up Psychic-Type monsters you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { race = "Psychic", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
