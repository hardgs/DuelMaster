-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75372290, "Total Defense Shogun", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is changed to Defense Position when it is Normal Summoned or Flip Summoned successfully. This card can attack while it is in Defense Position. If this card attacks while in Defense Position, apply the ATK of this card for damage calculation.",
  }
end)
