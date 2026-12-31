-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40384720, "Sonic Shooter", function(c)
  c:continuous{
    range = { "monster" },
    description = "If there are no cards in your opponent's Spell & Trap Zone, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
