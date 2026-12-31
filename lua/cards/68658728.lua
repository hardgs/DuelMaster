-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68658728, "Little Chimera", function(c)
  c:continuous{
    range = { "monster" },
    description = "All FIRE monsters on the field gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return kit.matches({ attribute = "FIRE", kind = "monster" }, t, g) end,
  }
  c:continuous{
    range = { "monster" },
    description = "All WATER monsters on the field lose 400 ATK.",
    stat = { atk = -400 },
    appliesTo = function(g, t) return kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
end)
