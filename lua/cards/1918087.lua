-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1918087, "Minor Goblin Official", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 500 points of damage to your opponent's Life Points during each of his/her Standby Phases.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
