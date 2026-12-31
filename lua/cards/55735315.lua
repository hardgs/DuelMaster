-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55735315, "Soul Drain Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot attack your opponent directly.",
    props = { "cannot_attack" },
  }
end)
