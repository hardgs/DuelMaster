-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64342551, "Amphibious Bugroth MK-3", function(c)
  c:continuous{
    range = { "monster" },
    description = "While \"Umi\" is face-up on the field, this card can attack your opponent's Life Points directly.",
    props = { "direct_attack" },
  }
end)
