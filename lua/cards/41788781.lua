-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41788781, "Guldfaxe of the Nordic Beasts", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls a Synchro Monster and you control no monsters, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
