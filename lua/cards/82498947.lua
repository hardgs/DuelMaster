-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82498947, "Defender of the Ice Barrier", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control another face-up \"Ice Barrier\" monster, monsters your opponent controls cannot declare an attack if their ATK is greater than or equal to this card's DEF.",
  }
end)
