-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67629977, "Hoshiningen", function(c)
  c:continuous{
    range = { "monster" },
    description = "All LIGHT monsters on the field gain 500 ATK, also all DARK monsters on the field lose 400 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ attribute = "LIGHT", kind = "monster" }, t, g) end,
  }
end)
