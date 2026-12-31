-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(295517, "A Legendary Ocean", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "A Legendary Ocean",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All WATER monsters on the field gain 200 ATK/DEF. Reduce the Level of all WATER monsters in both players' hands and on the field by 1.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return kit.matches({ attribute = "WATER", kind = "monster" }, t, g) end,
  }
end)
