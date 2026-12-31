-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53890795, "Rocket Jumper", function(c)
  c:continuous{
    range = { "monster" },
    description = "If the only cards on your opponent's side of the field are Defense Position monsters, this card can attack your opponent's Life Points directly.",
    props = { "direct_attack" },
  }
end)
