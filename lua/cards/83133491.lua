-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83133491, "Zero Gravity", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change the battle positions of all face-up monsters on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
