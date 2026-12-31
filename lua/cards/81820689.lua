-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81820689, "The Inexperienced Spy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select and see 1 card in your opponent's hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
