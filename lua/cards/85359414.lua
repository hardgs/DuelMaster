-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85359414, "Freezing Beast", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, if you control this monster on the field, you can equip it to your \"Burning Beast\" as an Equip Spell Card, OR unequip the Union equipment and Special Summon this card in face-up Attack Position.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "While equipped to a monster by this card's effect, each time the equipped monster inflicts Battle Damage to your opponent, destroy 1 face-down Spell or Trap Card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
