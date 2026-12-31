-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10928224, "Amazoness Baby Tiger", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an \"Amazoness\" monster is Normal or Special Summoned to your field while this card is in your hand or GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
