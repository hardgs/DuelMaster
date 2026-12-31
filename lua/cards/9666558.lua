-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9666558, "Golem Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target face-up Dragon-Type monsters for attacks, except this one.",
  }
end)
