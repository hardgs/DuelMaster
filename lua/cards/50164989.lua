-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50164989, "Dark Verger", function(c)
  c:ignition{
    range = { "grave" },
    description = "When a Plant-Type Tuner monster is Normal Summoned to your side of the field: You can Special Summon this card from your Graveyard in Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
