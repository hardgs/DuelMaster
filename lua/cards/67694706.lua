-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67694706, "Magicolloidal Sol", function(c)
  c:trigger{
    range = { "monster", "spell", "field", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Special Summoned by your Trap effect (except during the Damage Step): You can Special Summon this card from your hand or GY, but if you Summon it from the GY, banish it when it leaves the field.",
    condition = function(g) return true and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Battle Phase (Quick Effect): You can activate 1 of these effects; \u{25cf} Immediately after this effect resolves, Synchro Summon using this card you control.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
