-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5780210, "Creation Resonator", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a Level 8 or higher Synchro Monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
