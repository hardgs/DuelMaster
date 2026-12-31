-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64145892, "Photon Circle", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any Battle Damage you take from battles involving this card is halved.",
  }
end)
