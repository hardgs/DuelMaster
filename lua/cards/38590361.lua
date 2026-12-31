-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38590361, "Spiral Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Spiral Fusion",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Fusion Summon 1 Dragon Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Material. If you Special Summoned \"Gaia the Dragon Champion\" by this effect, it gains 2600 ATK, also it can make up to 2 attacks on monsters during each Battle Phase.",
    stat = { atk = 2600 },
  }
end)
