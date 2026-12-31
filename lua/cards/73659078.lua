-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73659078, "Snowdust Giant", function(c)
  c:continuous{
    range = { "monster" },
    description = "Non-WATER monsters on the field lose 200 ATK for each Ice Counter on the field.",
    stat = { atk = -200 },
    appliesTo = function(g, t) return kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
end)
