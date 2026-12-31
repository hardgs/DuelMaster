-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5291803, "Chronomaly Tula Guardian", function(c)
  c:ignition{
    range = { "hand" },
    description = "If there is a face-up Field Spell Card on the field, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
