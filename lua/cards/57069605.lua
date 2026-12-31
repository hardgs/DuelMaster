-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57069605, "Frozen Soul", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card when your Life Points are at least 2000 lower than your opponent's. Skip your opponent's next Battle Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
