-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90311614, "Dewdark of the Ice Barrier", function(c)
  c:continuous{
    range = { "monster" },
    description = "If the only face-up monsters you control are Level 2 or lower, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
