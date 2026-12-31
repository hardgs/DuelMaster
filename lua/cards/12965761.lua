-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12965761, "Des Dendle", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if you control this monster on the field, you can equip it to your \"Vampiric Orchis\" as an Equip Spell Card, OR unequip the Union equipment and Special Summon this card in face-up Attack Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
