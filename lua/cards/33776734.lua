-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33776734, "Winged Kuriboh LV9", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "Activate only as Chain Link 3 or higher (Quick Effect): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
