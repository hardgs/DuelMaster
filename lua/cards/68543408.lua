-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68543408, "Stardust Xiaolong", function(c)
  c:ignition{
    range = { "grave" },
    description = "When you Synchro Summon \"Stardust Dragon\", you can Special Summon this card from your Graveyard in face-up Attack Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
