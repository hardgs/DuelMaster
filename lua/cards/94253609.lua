-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94253609, "Elemental Absorber", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove from play 1 Monster Card in your hand to activate this card. Your opponent's monsters that have the same Attribute as the monster removed by this effect cannot declare an attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
