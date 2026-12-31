-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92481084, "Temple of the Mind's Eye", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Any battle damage a player takes becomes 1000.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
