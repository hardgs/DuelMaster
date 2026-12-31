-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83831356, "Runaway Karakuri", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Runaway Karakuri",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Select 1 face-up \"Karakuri\" monster on the field. Until the End Phase, it gains 1000 ATK but its effect(s) is negated.",
    stat = { atk = 1000 },
  }
end)
