-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24068492, "Just Desserts", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 500 damage to your opponent for each monster they control.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
