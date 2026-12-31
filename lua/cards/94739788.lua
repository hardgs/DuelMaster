-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94739788, "Remove Brainwashing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "The control of all monsters on the field returns to the owners.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
