-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27182739, "Mathmech Sigma", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters in the Extra Monster Zone, while this card is in your hand or GY: You can Special Summon this card, but banish it when it leaves the field, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Cyberse monsters.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
