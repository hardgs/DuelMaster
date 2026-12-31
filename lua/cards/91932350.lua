-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91932350, "Harpie Lady 1", function(c)
  c:continuous{
    range = { "monster" },
    description = "All WIND monsters gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return kit.matches({ attribute = "WIND", kind = "monster" }, t, g) end,
  }
end)
