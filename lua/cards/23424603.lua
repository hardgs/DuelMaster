-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23424603, "Wasteland", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Wasteland",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Dinosaur, Zombie, and Rock monsters on the field gain 200 ATK/DEF.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return kit.matches({ race = "Zombie", kind = "monster" }, t, g) end,
  }
end)
