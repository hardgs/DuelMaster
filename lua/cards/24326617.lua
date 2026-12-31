-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24326617, "Escher the Frost Vassal", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls 2 or more cards in their Spell & Trap Zones, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
