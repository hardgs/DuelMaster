-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24221739, "Protector of the Sanctuary", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot draw cards except during Draw Phases.",
  }
end)
