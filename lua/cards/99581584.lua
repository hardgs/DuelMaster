-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99581584, "Guard Penguin", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you take damage from a card effect (except during the Damage Step): You can Special Summon this card from your hand, and if you do, gain LP equal to the damage you took.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
