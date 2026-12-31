-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6544078, "Izanagi", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card from your hand by removing from play 1 Spirit monster from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
