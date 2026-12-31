-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85166216, "Elephant Statue of Blessing", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is sent from your hand to your Graveyard by an opponent's card effect: You gain 2000 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 2000, who = "me" })
    end,
  }
end)
