-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39880350, "Sunavalon Dryades", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted for attacks, but does not prevent your opponent from attacking you directly.",
    props = { "cannot_be_targeted" },
  }
end)
