-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93220472, "Cave Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be Normal Summoned while you control a monster. This card cannot declare an attack unless you control another Dragon-Type monster.",
  }
end)
