-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99795159, "Ghostrick Mansion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters cannot attack face-down Defense Position monsters, but can attack directly if all monsters their opponent controls are face-down Defense Position. All effect damage, and battle damage inflicted by monsters other than \"Ghostrick\" monsters, is halved.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
