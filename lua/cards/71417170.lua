-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71417170, "Defenders Intersect", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during the Battle Phase. Defense Position monsters your opponent controls are changed to face-up Attack Position, and their effects are negated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
