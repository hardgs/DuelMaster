-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32015116, "Blind Destruction", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: Roll a six-sided die. If the result is 1-5, destroy all monsters on the field with the same Level as the number rolled. If it is 6, destroy all Level 6 and higher monsters on the field.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 6 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
