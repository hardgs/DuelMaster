-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13821299, "Trap Eater", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned by sending 1 face-up Trap Card your opponent controls to the Graveyard, and cannot be Special Summoned by other ways.",
  }
end)
