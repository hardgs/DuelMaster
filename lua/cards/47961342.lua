-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47961342, "Switch Point", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Choose 1 monster your opponent controls, and your opponent sends either of the following to the GY.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
