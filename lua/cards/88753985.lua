-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88753985, "Fox Fire", function(c)
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if this card was destroyed by battle and sent to the Graveyard this turn and was face-up at the start of the Damage Step: Special Summon this card from the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
