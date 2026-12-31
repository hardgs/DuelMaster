-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82556058, "Fiendish Engine Omega", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase: Special Summon 1 \"Engine Token\" (Machine-Type/EARTH/Level 1/ATK 200/DEF 200) in Attack Position.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Engine", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can have this card gain 1000 ATK until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if this effect of this card was used: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
