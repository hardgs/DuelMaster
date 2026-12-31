-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40230018, "Spellbook Library of the Crescent", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If you have no \"Spellbook\" Spell Cards in your Graveyard: Reveal 3 \"Spellbook\" Spell Cards with different names from your Deck, your opponent randomly adds 1 of them to your hand, and shuffle the rest back into your Deck. You can only activate 1 \"Spellbook Library of the Crescent\" per turn. You cann",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
