-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22959079, "Dimensionhole", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 monster on your side of the field and remove it from play until your next Standby Phase. While the monster is removed from play, the Monster Card Zone of the selected monster cannot be used.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
