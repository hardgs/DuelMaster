-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99050989, "Drillago", function(c)
  c:continuous{
    range = { "monster" },
    description = "If the only cards your opponent controls are face-up monsters with 1600 or more ATK, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
