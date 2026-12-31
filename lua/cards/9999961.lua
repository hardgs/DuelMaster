-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9999961, "Beast Rage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Beast Rage",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All monsters you control gain 200 ATK for each of your removed from play Beast-Type and Winged Beast-Type monsters.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Winged Beast", kind = "monster" }, t, g) end,
  }
end)
