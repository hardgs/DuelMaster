-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50152549, "Paralyzing Potion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Paralyzing Potion",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "A non Machine-Type monster equipped with this card cannot attack.",
    props = { "cannot_attack" },
  }
end)
