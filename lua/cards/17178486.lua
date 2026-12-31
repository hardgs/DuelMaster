-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17178486, "Life Equalizer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when the difference between both players' Life Points is 8000 or more. Both players' Life Points become 3000.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
