-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55875323, "Electric Lizard", function(c)
  c:continuous{
    range = { "monster" },
    description = "A non Zombie-Type monster attacking \"Electric Lizard\" cannot attack on its following turn.",
  }
end)
