-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5592689, "Samsara Lotus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your End Phase, if you control no Spell or Trap Cards, you can Special Summon this card from your Graveyard in face-up Attack Position.",
    condition = function(g) return g.phase == "end" and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
