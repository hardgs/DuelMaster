-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83266092, "Grave of the Super Ancient Organism", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All Level 6 or higher Special Summoned monsters on the field cannot declare attacks or activate their effects.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
