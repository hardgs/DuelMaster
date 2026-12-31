-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44472639, "Solar Ray", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 600 points of damage to your opponent's Life Points for each face-up LIGHT monster on your side of the field.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
end)
