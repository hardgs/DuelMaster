-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82734805, "Infernoid Tierra", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "When this card is Fusion Summoned, you can: Apply these effects, in sequence, depending on the number of Fusion Materials with different names used for this card's Summon; \u{25cf} 3 or more: Each player sends 3 cards from their Extra Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
