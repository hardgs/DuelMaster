-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99177923, "Infernity Archfiend", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you draw this card, if you have no other cards in your hand: You can reveal this card; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned: You can add 1 \"Infernity\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "infernity" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
