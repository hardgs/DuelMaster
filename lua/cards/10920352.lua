-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10920352, "Masked HERO Vapor", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
end)
