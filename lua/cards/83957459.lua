-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83957459, "Rhinotaurus", function(c)
  c:continuous{
    range = { "monster" },
    description = "If 2 or more of your opponent's monsters are destroyed by battle with your monsters during the same Battle Phase, this card can make a second attack during that Battle Phase.",
    props = { "attack_twice" },
  }
end)
