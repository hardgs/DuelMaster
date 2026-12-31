-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86742443, "Royal Writ of Taxation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during your opponent's Standby Phase. Select 1 random card from your opponent's hand and look at it. Unless the selected card or a card with the same name is Normal Summoned or activated by the end of your next turn, inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
