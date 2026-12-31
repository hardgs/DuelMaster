-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50263751, "Greed Quasar", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card's original ATK and DEF are each equal to its Level x 300. This monster's Level is increased by the Level of monsters it destroys by battle.",
  }
end)
