-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87430304, "Chronomaly Moai", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a face-up \"Chronomaly\" monster, you can Special Summon this card (from your hand) in face-up Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
