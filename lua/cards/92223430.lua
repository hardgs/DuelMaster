-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92223430, "Elborz, the Sacred Lands of Simorgh", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Elborz, the Sacred Lands of Simorgh",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All WIND Winged Beast monsters on the field gain 300 ATK/DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Winged Beast", attribute = "WIND", kind = "monster" }, t, g) end,
  }
end)
