-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94693857, "Deskbot 001", function(c)
  c:ignition{
    range = { "grave" },
    description = "If 2 or more Machine monsters are Special Summoned at the same time, while this card is in your GY (except during the Damage Step): You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
