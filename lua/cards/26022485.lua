-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26022485, "Enervating Mist", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent's hand size limit becomes 5.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
