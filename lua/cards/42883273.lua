-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42883273, "Wodan the Resident of the Forest", function(c)
  c:continuous{
    range = { "monster" },
    description = "Increase this card's ATK by 100 points for every Plant-Type monster that is face-up on the field.",
  }
end)
