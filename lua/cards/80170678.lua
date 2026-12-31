-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80170678, "EN - Engage Neo Space", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "EN - Engage Neo Space",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Send 1 \"Neo-Spacian\" monster and 1 \"Elemental HERO\" monster (1 from your hand and 1 from your Deck) to the GY; Special Summon 1 \"Neo-Spacian\" monster or 1 Level 5 or higher \"Elemental HERO\" monster from your Deck, and if you do, add 1 \"Polymerization\" from your Deck or GY to your hand. If you Specia",
    stat = { atk = 1000 },
  }
end)
