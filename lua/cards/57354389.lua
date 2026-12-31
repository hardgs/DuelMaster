-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57354389, "Sentry Soldier of Stone", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If all monsters you control are Rock-Type monsters (min. 1) while this card is in your Graveyard: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
