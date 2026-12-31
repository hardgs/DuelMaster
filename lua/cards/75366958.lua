-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75366958, "Dinowrestler Coelasilat", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
