-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12215894, "Deskbot Base", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Deskbot Base",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Deskbot\" monsters on the field gain 500 ATK and DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return kit.matches({ names = { "deskbot" }, kind = "monster" }, t, g) end,
  }
end)
