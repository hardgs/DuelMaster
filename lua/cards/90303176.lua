-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90303176, "Silent Angler", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a WATER monster, you can Special Summon this card (from your hand), but you cannot Special Summon monsters from your hand for the rest of this turn.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
