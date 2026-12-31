-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27699122, "Toon Page-Flip", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "activated",
    description = "If you control \"Toon World\": Reveal 3 Toon monsters with different names from your Deck, your opponent randomly picks 1 for you to Special Summon, ignoring its Summoning conditions, also shuffle the rest into your Deck. You can only activate 1 \"Toon Page-Flip\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
