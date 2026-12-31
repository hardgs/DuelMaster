-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45986603, "Snatch Steal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a monster your opponent controls. Take control of the equipped monster. During each of your opponent's Standby Phases: They gain 1000 Life Points.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "heal", n = 1000, who = "me" })
    end,
  }
end)
