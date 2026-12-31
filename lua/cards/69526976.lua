-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69526976, "Cupid Dunk", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster, unless that monster has a higher Level.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: You can increase this card's Level by 1.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
