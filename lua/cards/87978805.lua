-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87978805, "Parasitic Ticky", function(c)
  c:continuous{
    range = { "monster" },
    description = "The ATK and DEF of this card are each equal to the number of tokens on the field x 500.",
  }
end)
