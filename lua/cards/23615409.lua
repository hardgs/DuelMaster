-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23615409, "Insect Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Insect-Type monsters your opponent controls cannot declare an attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
