-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37542782, "Cyberdark End Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's activated effects.",
    props = { "indestructible_effect" },
  }
end)
