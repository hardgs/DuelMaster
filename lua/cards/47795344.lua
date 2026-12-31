-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47795344, "Naturia Hydrangea", function(c)
  c:ignition{
    range = { "hand" },
    description = "If the effect of a \"Naturia\" monster you control was activated during this turn, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
