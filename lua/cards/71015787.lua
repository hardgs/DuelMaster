-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71015787, "Silent Wobby", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon this card from your hand to your opponent's side of the field.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When Summoned this way: Draw 1 card, and if you do, your opponent gains 2000 Life Points.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "heal", n = 2000, who = "me" })
    end,
  }
end)
