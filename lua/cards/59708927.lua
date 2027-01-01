-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59708927, "Umbral Horror Ghost", function(c)
  c:ignition{
    range = { "monster", "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon this card and 1 Level 4 or lower Fiend-Type monster from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
