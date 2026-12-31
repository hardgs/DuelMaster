-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26257572, "Corridor of Agony", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Monsters that were Special Summoned from the Main Deck cannot activate their effects, their effects are negated, and they cannot declare an attack, as long as they remain face-up on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
