-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93449450, "F.A. Hang On Mach", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by activated effects from an opponent's monster whose original Level/Rank is lower than this card's Level.",
    props = { "indestructible_effect" },
  }
end)
