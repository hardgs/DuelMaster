-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3111207, "Lappis Dragon", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is added from the Deck to your hand: You can reveal this card; Special Summon it.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is added from your GY to your hand by a card effect: You can reveal this card; Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
