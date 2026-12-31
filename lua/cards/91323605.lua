-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91323605, "How Did Dai Get Here?", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster you control is destroyed by your opponent's attack or card effect: Place face-up in your Field Zone, 1 Field Spell from your Deck with a different name than the cards in the Field Zones, then reveal 5 monsters from your Deck that can be Special Summoned, with different names from each o",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
