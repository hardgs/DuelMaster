-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38670435, "Black Tyranno", function(c)
  c:continuous{
    range = { "monster" },
    description = "If the only cards your opponent controls are Defense Position monsters, this card can attack directly.",
    props = { "direct_attack" },
  }
end)
