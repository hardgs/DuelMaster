-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54757758, "Mudragon of the Swamp", function(c)
  c:continuous{
    range = { "monster" },
    description = "2 monsters with the same Attribute but different Types\nYour opponent cannot target this card, or monsters on the field with the same Attribute as this card, with card effects.",
    props = { "cannot_be_targeted" },
  }
end)
