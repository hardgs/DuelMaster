-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29975188, "Cyber Dragon Vier", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you Normal or Special Summon \"Cyber Dragon\", except during the Damage Step: You can Special Summon this card from your hand in Defense Position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
