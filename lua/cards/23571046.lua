-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23571046, "Quillbolt Hedgehog", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in your Graveyard: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
