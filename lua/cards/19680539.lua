-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19680539, "Noble Knight Gawayn", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a LIGHT Normal Monster, you can Special Summon this card (from your hand) in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
