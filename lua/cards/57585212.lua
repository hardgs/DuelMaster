-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57585212, "Self-Destruct Button", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card while your Life Points are lower than your opponent's Life Points and the difference is 7000 points or more. Both players' Life Points become 0.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
