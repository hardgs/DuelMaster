-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79850798, "Rocket Arrow Express", function(c)
  c:ignition{
    range = { "monster" },
    description = "You cannot conduct your Battle Phase the turn you Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, destroy this card unless you send your entire hand to the Graveyard (min.1).",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
