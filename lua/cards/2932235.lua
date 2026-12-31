-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2932235, "Thousand Umbral Horror", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Xyz Monster(s) is Special Summoned, while this card is in your GY (except during the Damage Step): You can Special Summon this card, also you take no effect damage from your card effects this turn.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
