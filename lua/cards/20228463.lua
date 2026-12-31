-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20228463, "Ceremonial Bell", function(c)
  c:continuous{
    range = { "monster" },
    description = "Both players must keep their hands revealed.",
  }
end)
