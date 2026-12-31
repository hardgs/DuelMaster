-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34815282, "Miniaturize", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Miniaturize",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate this card by targeting 1 face-up monster on the field with more than 1000 original ATK that has a Level; its Level is reduced by 1, also it loses 1000 ATK. When that monster leaves the field, destroy this card.",
    stat = { atk = -1000 },
  }
end)
