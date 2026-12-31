-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42542842, "Dakki, the Graceful Mayakashi", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a \"Mayakashi\" monster(s) is Special Summoned to your field from the Extra Deck, while this card is in the GY (except during the Damage Step): You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
