-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8822710, "Ally of Justice Cosmic Gateway", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent controls 2 or more monsters, including a LIGHT monster, you can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
