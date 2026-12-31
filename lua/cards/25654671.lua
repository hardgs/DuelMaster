-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25654671, "Naturia Spiderfang", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot declare an attack unless your opponent activated a Spell, Trap, Spell/Trap effect, or Monster effect this turn.",
  }
end)
