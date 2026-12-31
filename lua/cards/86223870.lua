-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86223870, "Level Retuner", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Reduce the Level of 1 face-up monster you control by up to 2.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
