-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57753602, "Gem Flash Energy", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, inflict damage to your opponent equal to the number of face-up Continuous Spell Cards on the field x 300.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 300 })
    end,
  }
end)
