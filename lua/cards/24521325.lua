-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24521325, "Template Skipper", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon this card (from your hand) to your zone a Cyberse Link Monster points to.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can banish 1 Cyberse monster from your hand or GY, and if you do, this card's name can be treated as the banished monster's, if used as Link Material this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
