-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94853057, "Banisher of the Radiance", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any card sent to the Graveyard is banished instead.",
  }
end)
