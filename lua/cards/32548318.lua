-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32548318, "Rahu Dracotail", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fusion Summon 1 \"Dracotail\" monster from your Extra Deck, using monsters from your hand, Deck, or field, also for the rest of this turn after this card resolves, you cannot Special Summon from the Extra Deck, except Fusion Monsters. You can only activate 1 \"Rahu Dracotail\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
