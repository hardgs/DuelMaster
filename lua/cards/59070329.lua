-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59070329, "Utopian Aura", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Utopian Aura",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Detach 1 Xyz Material from a monster you control; the face-up Xyz Monsters you currently control cannot be destroyed by card effects until the End Phase.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isXyz = true, faceUp = true }, t, g) end,
  }
end)
