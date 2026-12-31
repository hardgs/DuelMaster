-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7304544, "Naturia Pineapple", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase, if you do not control a face-up \"Naturia Pineapple\", and have no monsters in your Graveyard except Plant or Beast-Type: You can Special Summon this card from your Graveyard.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
