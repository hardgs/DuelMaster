-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83235263, "Tyranno Infinity", function(c)
  c:continuous{
    range = { "monster" },
    description = "The original ATK of this card is the number of your banished Dinosaur-Type monsters x 1000.",
  }
end)
