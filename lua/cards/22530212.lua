-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22530212, "Magic Hand", function(c)
  c:ignition{
    range = { "monster" },
    description = "When your opponent adds a card(s) from their Deck to their hand, except by drawing them (except during the Damage Step): You can send that card(s) to the Graveyard, and if you do, inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
