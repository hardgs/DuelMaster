-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9718968, "Photon Slasher", function(c)
  c:ignition{
    range = { "hand" },
    description = "If a face-up Xyz Monster is on the field, you can Special Summon this card (from your hand) in face-up Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
