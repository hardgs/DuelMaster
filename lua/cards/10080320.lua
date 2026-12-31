-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10080320, "Jurassic World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Jurassic World",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Dinosaur-Type monsters gain 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Dinosaur", kind = "monster" }, t, g) end,
  }
end)
