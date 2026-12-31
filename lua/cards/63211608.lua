-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63211608, "Genex Ally Reliever", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you negate the activation of a Spell Card, Trap Card, or Effect Monster's effect activated by your opponent, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
