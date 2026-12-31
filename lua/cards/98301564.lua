-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98301564, "Guiding Ariadne", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Apply these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect: You can reveal 3 Counter Traps from your Deck, your opponent chooses 1 for you to add to your hand, and you shuffle the rest back into your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
