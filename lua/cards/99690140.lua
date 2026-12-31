-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99690140, "Gravekeeper's Vassal", function(c)
  c:continuous{
    range = { "monster" },
    description = "Any battle damage this card inflicts to your opponent is treated as effect damage instead.",
  }
end)
