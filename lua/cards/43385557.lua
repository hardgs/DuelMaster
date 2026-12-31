-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43385557, "Magical Android", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases: Gain 600 LP for each Psychic-Type monster you currently control.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
