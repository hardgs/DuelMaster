-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27868563, "Goblin Biker Boom Mach", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "Once per Chain, during the Main Phase, if this card is in your hand or GY (Quick Effect): You can detach 1 Xyz Material from a monster on either field, and if you do, Special Summon this card, also you cannot Special Summon \"Goblin Biker Boom Mach\" until the end of the next turn.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
