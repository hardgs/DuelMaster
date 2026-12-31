-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64612053, "Rescue-ACE Fire Attacker", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Rescue-ACE\" monster(s) is Normal or Special Summoned to your field, except \"Rescue-ACE Fire Attacker\" (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) is added to your opponent's hand, except by drawing it (except during the Damage Step): You can draw 2 cards, then discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
