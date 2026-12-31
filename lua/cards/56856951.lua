-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56856951, "Meteor Flare", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate by sending 2 cards from your hand to the Graveyard while your opponent has more than 3000 Life Points. Inflict 2000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card is in the Graveyard, you can add it to your hand instead of conducting your normal draw during your Draw Phase.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
