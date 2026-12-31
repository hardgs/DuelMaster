-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81777047, "Luminous Spark", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Luminous Spark",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All LIGHT monsters gain 500 ATK and lose 400 DEF.",
    stat = { atk = 500, def = -400 },
    appliesTo = function(g, t) return kit.matches({ attribute = "LIGHT", kind = "monster" }, t, g) end,
  }
end)
