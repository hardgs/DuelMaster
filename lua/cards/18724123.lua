-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18724123, "Infernity Archer", function(c)
  c:continuous{
    range = { "monster" },
    description = "If you have no cards in your hand, this card can attack your opponent directly.",
    props = { "direct_attack" },
  }
end)
