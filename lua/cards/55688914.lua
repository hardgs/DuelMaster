-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55688914, "Vanquish Soul Pluton HG", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's turn, if you control no monsters, or only \"Vanquish Soul\" monsters, in your Main Monster Zone (Quick Effect): You can Special Summon this card from your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 and (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); \u{25cf} FIRE: This card gains 3000 DEF until the end of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "DARK & EARTH: This card gains 3000 ATK until the end of this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 3000, dur = "end_turn" })
      end
    end,
  }
end)
