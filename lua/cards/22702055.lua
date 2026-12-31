-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22702055, "Umi", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Umi",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Fish, Sea Serpent, Thunder, and Aqua monsters on the field gain 200 ATK/DEF, also all Machine and Pyro monsters on the field lose 200 ATK/DEF.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return kit.matches({ race = "Sea Serpent", kind = "monster" }, t, g) end,
  }
end)
