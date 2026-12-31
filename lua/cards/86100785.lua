-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86100785, "Zone Eater", function(c)
  c:continuous{
    range = { "monster" },
    description = "A monster attacked by this card will be destroyed during the End Phase of the 5th turn after the attack.",
  }
end)
