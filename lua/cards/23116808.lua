-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23116808, "Goka, the Pyre of Malice", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a FIRE monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When you do: Target 1 FIRE monster you control; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { attribute = "FIRE", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases: Special Summon 1 \"Fireball Token\" (Pyro-Type/FIRE/Level 1/ATK 100/DEF 100) in Defense Position.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Fireball", atk = 0, def = 0, level = 1, attribute = "FIRE", pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 other FIRE monster; this card gains 500 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "FIRE", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
