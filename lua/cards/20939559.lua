-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20939559, "Shadowslayer", function(c)
  c:continuous{
    range = { "monster" },
    description = "If all monsters your opponent controls are in Defense Position, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
