-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21488686, "Psychic Rejuvenation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Gain 1000 Life Points for each face-up Psychic-Type monster you control.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 1000, who = "me" })
    end,
  }
end)
