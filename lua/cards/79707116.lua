-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79707116, "Paralyzing Chain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a card(s) is sent from your opponent's Deck to the Graveyard by a card effect, inflict 300 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
