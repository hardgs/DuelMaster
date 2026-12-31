-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84814897, "Kiryu", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if you control this card on the field, you can equip it to your \"Dark Blade\" as an Equip Spell Card, OR unequip the Union equipment and Special Summon this card in face-up Attack Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "While equipped to a monster by this card's effect, increase the ATK/DEF of the equipped monster by 900 points, and you can Tribute this card to allow the equipped monster to attack your opponent's Life Points directly this turn.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
