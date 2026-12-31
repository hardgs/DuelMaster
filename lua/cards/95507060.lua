-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95507060, "Raging Mad Plants", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Plant-Type monsters you currently control gain 300 ATK for each Plant-Type monster currently in your Graveyard, until the end of this turn.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the End Phase, destroy all Plant-Type monsters you control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Plant", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
