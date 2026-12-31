-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7019529, "Insect Soldiers of the Sky", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a WIND monster, it gains 1000 ATK during the Damage Step only.",
    stat = { atk = 1000 },
  }
end)
