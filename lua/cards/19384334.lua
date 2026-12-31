-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19384334, "Molten Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Molten Destruction",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All FIRE monsters gain 500 ATK and lose 400 DEF.",
    stat = { atk = 500, def = -400 },
    appliesTo = function(g, t) return kit.matches({ attribute = "FIRE", kind = "monster" }, t, g) end,
  }
end)
