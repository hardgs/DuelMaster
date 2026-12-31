-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35537251, "Battlin' Boxer Shadow", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can detach 1 Xyz Material from a \"Battlin' Boxer\" Xyz Monster you control, and if you do, Special Summon this card from your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
