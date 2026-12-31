-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2084239, "Wetlands", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Wetlands",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Aqua-Type/WATER/Level 2 or lower monsters gain 1200 ATK.",
    stat = { atk = 1200 },
    appliesTo = function(g, t) return kit.matches({ race = "Aqua", attribute = "WATER", kind = "monster", levelMax = 2 }, t, g) end,
  }
end)
