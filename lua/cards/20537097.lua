-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20537097, "Mekk-Knight Blue Sky", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If 2 or more cards are in the same column, you can Special Summon this card (from your hand) in that column.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned from the hand: You can add \"Mekk-Knight\" monsters with different names, except \"Mekk-Knight Blue Sky\", from your Deck to your hand, equal to the number of your opponent's cards in this card's column.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mekk-knight", "mekk-knight blue sky" }, kind = "monster", exclude = "mekk-knight blue sky" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
