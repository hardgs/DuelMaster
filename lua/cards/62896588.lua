-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62896588, "Natural Tune", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 face-up Level 4 or lower Normal Monster you control. It is treated as a Tuner monster while it is face-up on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
