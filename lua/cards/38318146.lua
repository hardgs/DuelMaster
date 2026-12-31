-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38318146, "Tyrant's Tantrum", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by Tributing 2 monsters. Your opponent cannot activate a Spell Card unless they also send 1 Spell Card from the Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
