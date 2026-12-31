-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11460577, "Etoile Cyber", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card attacks your opponent directly, it gains 500 ATK during the Damage Step only.",
    stat = { atk = 500 },
  }
end)
