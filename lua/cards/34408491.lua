-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34408491, "Beelze of the Diabolic Dragons", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle" },
  }
end)
