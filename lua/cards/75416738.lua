-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75416738, "Traptrix Arachnocampa", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by the effects of \"Hole\" Normal Traps.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if you control a \"Traptrix\" monster (Quick Effect): You can Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Insect or Plant monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
