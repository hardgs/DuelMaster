-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12503902, "Rare Metalmorph", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Rare Metalmorph",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate this card by targeting 1 Machine-Type monster on the field; it gains 500 ATK. Once, negate a Spell effect that targets that monster. When that monster leaves the field, destroy this card.",
    stat = { atk = 500 },
  }
end)
