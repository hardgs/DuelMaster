-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82003859, "Toll", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each player must pay 500 Life Points to declare an attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
