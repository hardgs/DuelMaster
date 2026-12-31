-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80304126, "Magician's Valkyria", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls cannot target face-up Spellcaster-Type monsters for attacks, except this one.",
  }
end)
