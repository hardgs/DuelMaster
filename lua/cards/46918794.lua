-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46918794, "Tremendous Fire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Inflict 1000 points of damage to your opponent's Life Points and 500 points of damage to your Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
