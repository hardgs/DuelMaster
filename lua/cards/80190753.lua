-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80190753, "Talaya, Princess of Cherry Blossoms", function(c)
  c:continuous{
    range = { "monster" },
    description = "Other Plant monsters on the field cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
end)
