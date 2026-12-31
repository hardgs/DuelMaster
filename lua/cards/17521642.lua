-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17521642, "Zero Force", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a face-up monster you control is removed from play. The ATK of all face-up monsters on the field becomes 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
