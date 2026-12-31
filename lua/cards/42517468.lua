-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42517468, "Ojama Pink", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the hand or field to the GY: You can activate this effect; each player draws 1 card, then each player discards 1 card, then, if you discarded an \"Ojama\" card, you can choose 1 opponent's unused Monster Zone, and it cannot be used until the end of your opponent's turn.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
