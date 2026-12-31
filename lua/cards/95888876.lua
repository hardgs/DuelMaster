-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95888876, "Chthonian Emperor Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is face-up on the field, you can Normal Summon it to have it be treated as an Effect Monster with this effect: \u{25cf} This card can attack twice during the same Battle Phase.",
    props = { "attack_twice" },
  }
end)
