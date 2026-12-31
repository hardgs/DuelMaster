-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78845026, "Lightwave Tuning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 Level 4 LIGHT monster you control. It is treated as a Tuner monster while it is face-up on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
