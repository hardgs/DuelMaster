-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21770260, "Jam Breeding Machine", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "During each of your Standby Phases: Special Summon 1 \"Slime Token\" (Aqua-Type/WATER/LEVEL 1/ATK 500/DEF 500) in Attack Position. You cannot Summon any monsters, except \"Slime Tokens\" (but you can Set).",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Slime", atk = 0, def = 0, level = 1, attribute = "WATER" })
    end,
  }
end)
