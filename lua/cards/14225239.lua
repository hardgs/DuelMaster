-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14225239, "Elemental HERO Mariner", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have any face-down card(s) in your Spell & Trap Card Zones, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
