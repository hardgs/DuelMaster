-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87473172, "Firebird", function(c)
  c:continuous{
    range = { "monster" },
    description = "Each time a Winged Beast-Type monster(s) on your side of the field is destroyed, this card gains 500 ATK.",
    stat = { atk = 500 },
  }
end)
