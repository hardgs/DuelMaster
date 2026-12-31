-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66690411, "Mind on Air", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent must play with their hand revealed.",
  }
end)
