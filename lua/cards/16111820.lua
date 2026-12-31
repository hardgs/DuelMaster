-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16111820, "Jurrac Herra", function(c)
  c:ignition{
    range = { "hand" },
    description = "When a Defense Position \"Jurrac\" monster you control, except \"Jurrac Herra\", is destroyed by battle and sent to the GY: You can Special Summon this card from your hand or GY.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
