-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36361633, "Threatening Roar", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent cannot declare an attack this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
