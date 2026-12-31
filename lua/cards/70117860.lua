-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70117860, "Windwitch - Snow Bell", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control 2 or more WIND monsters, and no non-WIND monsters: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
