-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97623219, "Element Valkyrie", function(c)
  c:continuous{
    range = { "monster" },
    description = "(This card is not treated as a \"Valkyrie\" card.)\nThis monster gets the following effect(s) while there is a monster(s) with the following Attribute(s) on the field: \u{25cf} FIRE: This card gains 500 ATK.",
    stat = { atk = 500 },
  }
end)
