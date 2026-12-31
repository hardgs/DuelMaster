-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5556668, "Exchange", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Both players reveal their hands and add 1 card from each other's hand to their hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
