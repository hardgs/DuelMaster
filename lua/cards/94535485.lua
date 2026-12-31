-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94535485, "Hand-Holding Genie", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls cannot target monsters for attacks, except this one. This card gains DEF equal to the combined original DEF of all other face-up Defense Position monsters you control.",
  }
end)
