-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35956022, "Acidic Downpour", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Acidic Downpour",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All EARTH monsters lose 500 ATK and gain 400 DEF.",
    stat = { atk = -500, def = 400 },
    appliesTo = function(g, t) return kit.matches({ attribute = "EARTH", kind = "monster" }, t, g) end,
  }
end)
