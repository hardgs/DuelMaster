-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33911264, "Solar Wind Jammer", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control no monsters, you can Special Summon this card (from your hand), but its original ATK and DEF become halved.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases: Increase the Level of this card by 1.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
