-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59156966, "Golden Gearbox", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Golden Gearbox",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Select 1 face-up \"Karakuri\" monster on the field. It gains 500 ATK and 1500 DEF, until the End Phase.",
    stat = { atk = 500, def = 1500 },
  }
end)
