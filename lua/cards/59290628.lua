-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59290628, "Nightmare Horse", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent's Life Points directly even if there is a monster on your opponent's side of the field.",
    props = { "direct_attack" },
  }
end)
