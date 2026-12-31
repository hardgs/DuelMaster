-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72657739, "Malice Doll of Demise", function(c)
  c:ignition{
    range = { "monster" },
    description = "During your next Standby Phase after this card was sent from the field to the Graveyard by the effect of a Continuous Spell Card: Special Summon this card from the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
