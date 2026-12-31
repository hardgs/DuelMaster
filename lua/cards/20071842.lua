-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20071842, "Heavy Interlock", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Heavy Interlock",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "This card is used to Ritual Summon \"Borreload Riot Dragon\". You must also Tribute monsters from your hand or field, and/or destroy \"Rokket\" monsters from your hand or face-up field, whose total Levels equal 8 or more. The monster Special Summoned by this effect cannot be destroyed by battle with a m",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
