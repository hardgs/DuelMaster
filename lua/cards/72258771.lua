-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72258771, "Koa'ki Meiru Valafar", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases, destroy this card unless you send 1 \"Iron Core of Koa'ki Meiru\" from your hand to the Graveyard.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this monster by Tributing 1 \"Koa'ki Meiru\" monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "koa'ki meiru" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
