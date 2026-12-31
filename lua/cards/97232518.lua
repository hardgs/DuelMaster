-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97232518, "Abyss Stungray", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Abyss Stungray",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Special Summon this card as an Effect Monster (Thunder-Type/LIGHT/Level 5/ATK 1900/DEF 0). (This card is also still a Trap Card.) If Summoned this way, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
