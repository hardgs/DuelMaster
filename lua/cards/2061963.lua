-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2061963, "Number 104: Masquerade", function(c)
  c:ignition{
    range = { "monster" },
    description = "During either player's Battle Phase, when an opponent's monster effect is activated: You can detach 1 Xyz Material from this card; negate the activation, and if you do, inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send the top card of your opponent's Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
