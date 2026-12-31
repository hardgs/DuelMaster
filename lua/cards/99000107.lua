-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99000107, "Gendo the Ascetic Monk", function(c)
  c:continuous{
    range = { "monster" },
    description = "Face-up Attack Position monsters on the field cannot activate their effects. This Defense Position card cannot be targeted, or destroyed, by card effects.",
  }
end)
