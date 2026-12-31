-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88358139, "Performapal Helpprincess", function(c)
  c:ignition{
    range = { "hand" },
    description = "When you Normal or Special Summon a \"Performapal\" monster(s), except \"Performapal Helpprincess\" (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
