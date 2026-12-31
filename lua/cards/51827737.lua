-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51827737, "Genex Recycled", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can select 1 \"Genex\" monster in your Graveyard. Until the End Phase, this card's name is treated as the selected monster's name.",
  }
end)
