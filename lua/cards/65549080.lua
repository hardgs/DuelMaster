-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65549080, "Mist Condor", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card from your hand by returning 1 face-up \"Mist Valley\" monster you control to the hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
