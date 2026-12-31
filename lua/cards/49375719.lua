-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49375719, "Cyber Tutu", function(c)
  c:continuous{
    range = { "monster" },
    description = "If the ATK of each monster your opponent controls is higher than the ATK of this card, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
