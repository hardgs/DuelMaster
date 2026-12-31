-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67045745, "F.A. Sonic Meister", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with an opponent's monster whose original Level/Rank is lower than this card's Level.",
    props = { "indestructible_battle" },
  }
end)
