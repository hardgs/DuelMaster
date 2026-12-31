-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59019082, "Garoth, Lightsworn Warrior", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a card(s) is sent from your Deck to the GY by the effect of a \"Lightsworn\" monster you control, except \"Garoth, Lightsworn Warrior\": Send the top 2 cards of your Deck to the GY, then draw 1 card for each \"Lightsworn\" monster sent to the GY by this effect.",
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 2 })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
