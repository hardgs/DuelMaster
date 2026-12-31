-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88494899, "Medium of the Ice Barrier", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls 4 or more cards than you do, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
