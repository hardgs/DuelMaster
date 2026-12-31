-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67987302, "Earthbound Linewalker", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Earthbound Immortal\" monsters cannot be destroyed by their own effects.",
  }
end)
