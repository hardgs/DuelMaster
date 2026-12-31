-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43426903, "Reptilianne Gorgon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks a monster, after damage calculation: The ATK of that monster becomes 0, also it cannot change its battle position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
