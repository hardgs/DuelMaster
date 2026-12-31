-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23950192, "Cryomancer of the Ice Barrier", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control another \"Ice Barrier\" monster, Level 4 or higher monsters cannot declare an attack.",
  }
end)
