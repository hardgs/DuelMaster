-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87170768, "Contact \"C\"", function(c)
  c:ignition{
    range = { "hand" },
    description = "When your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can Special Summon this card from your hand to the opponent's field in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
